import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

/// Persistent tracker recording which public information topics a user has
/// viewed and completed.
class ProgressStore extends ChangeNotifier {
  ProgressStore._internal();

  static final ProgressStore instance = ProgressStore._internal();

  final Set<String> _viewedIds = {};
  final Set<String> _completedIds = {};
  bool _loaded = false;

  Set<String> get viewedIds => Set<String>.unmodifiable(_viewedIds);
  Set<String> get completedIds => Set<String>.unmodifiable(_completedIds);

  bool isViewed(String id) => _viewedIds.contains(id);
  bool isCompleted(String id) => _completedIds.contains(id);

  File? _storageFile() {
    if (kIsWeb) return null;
    try {
      return File(
        '${Directory.systemTemp.path}${Platform.pathSeparator}infovia_progress.json',
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> load() async {
    if (_loaded) return;
    _loaded = true;
    final file = _storageFile();
    if (file == null) return;
    try {
      if (await file.exists()) {
        final raw = await file.readAsString();
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) {
          final viewed = decoded['viewed'];
          final completed = decoded['completed'];
          if (viewed is List) {
            _viewedIds
              ..clear()
              ..addAll(viewed.whereType<String>());
          }
          if (completed is List) {
            _completedIds
              ..clear()
              ..addAll(completed.whereType<String>());
          }
          notifyListeners();
        }
      }
    } catch (_) {
      // Keep default empty progress if storage cannot be read.
    }
  }

  Future<void> markViewed(String id) async {
    if (!_viewedIds.add(id)) return;
    notifyListeners();
    await _persist();
  }

  Future<void> toggleCompleted(String id) async {
    _viewedIds.add(id);
    if (_completedIds.contains(id)) {
      _completedIds.remove(id);
    } else {
      _completedIds.add(id);
    }
    notifyListeners();
    await _persist();
  }

  Future<void> _persist() async {
    final file = _storageFile();
    if (file == null) return;
    try {
      await file.writeAsString(
        jsonEncode({
          'viewed': _viewedIds.toList(),
          'completed': _completedIds.toList(),
        }),
      );
    } catch (_) {
      // Ignore write failures in restricted environments.
    }
  }
}
