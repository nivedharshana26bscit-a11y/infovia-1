import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

/// Persistent local store for bookmarked Infovia information cards.
///
/// Uses pure Dart (`dart:io` + `dart:convert`) with zero external packages.
class BookmarkStore extends ChangeNotifier {
  BookmarkStore._internal();

  static final BookmarkStore instance = BookmarkStore._internal();

  final Set<String> _savedIds = {'identity-document', 'health-scheme'};
  bool _loaded = false;

  Set<String> get savedIds => Set<String>.unmodifiable(_savedIds);

  bool isSaved(String id) => _savedIds.contains(id);

  File? _storageFile() {
    if (kIsWeb) return null;
    try {
      return File('${Directory.systemTemp.path}${Platform.pathSeparator}infovia_bookmarks.json');
    } catch (_) {
      return null;
    }
  }

  /// Loads previously saved bookmarks from local storage.
  Future<void> load() async {
    if (_loaded) return;
    _loaded = true;
    final file = _storageFile();
    if (file == null) return;
    try {
      if (await file.exists()) {
        final raw = await file.readAsString();
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          _savedIds
            ..clear()
            ..addAll(decoded.whereType<String>());
          notifyListeners();
        }
      }
    } catch (_) {
      // Keep default bookmarks if storage cannot be read.
    }
  }

  /// Toggles bookmark state for a card ID and persists the change.
  Future<void> toggle(String id) async {
    if (_savedIds.contains(id)) {
      _savedIds.remove(id);
    } else {
      _savedIds.add(id);
    }
    notifyListeners();
    await _persist();
  }

  /// Removes a single bookmarked card ID and persists the change.
  Future<void> remove(String id) async {
    if (!_savedIds.remove(id)) return;
    notifyListeners();
    await _persist();
  }

  /// Clears all saved bookmarks and persists the change.
  Future<void> clearAll() async {
    if (_savedIds.isEmpty) return;
    _savedIds.clear();
    notifyListeners();
    await _persist();
  }

  Future<void> _persist() async {
    final file = _storageFile();
    if (file == null) return;
    try {
      await file.writeAsString(jsonEncode(_savedIds.toList()));
    } catch (_) {
      // Ignore write failures in restricted environments.
    }
  }
}
