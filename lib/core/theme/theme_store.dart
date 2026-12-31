import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Persistent theme mode controller for Infovia.
///
/// Stores the user's chosen ThemeMode (`system`, `light`, or `dark`)
/// locally using pure Dart (`dart:io`).
class ThemeStore extends ChangeNotifier {
  ThemeStore._internal();

  static final ThemeStore instance = ThemeStore._internal();

  ThemeMode _themeMode = ThemeMode.system;
  bool _loaded = false;

  ThemeMode get themeMode => _themeMode;

  File? _storageFile() {
    if (kIsWeb) return null;
    try {
      return File(
        '${Directory.systemTemp.path}${Platform.pathSeparator}infovia_theme_mode.txt',
      );
    } catch (_) {
      return null;
    }
  }

  /// Loads the saved theme preference from local storage.
  Future<void> load() async {
    if (_loaded) return;
    _loaded = true;
    final file = _storageFile();
    if (file == null) return;
    try {
      if (await file.exists()) {
        final raw = (await file.readAsString()).trim();
        final parsed = ThemeMode.values.where((m) => m.name == raw).firstOrNull;
        if (parsed != null && parsed != _themeMode) {
          _themeMode = parsed;
          notifyListeners();
        }
      }
    } catch (_) {
      // Keep default ThemeMode.system if storage cannot be read.
    }
  }

  /// Updates the active theme mode and persists the choice.
  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    final file = _storageFile();
    if (file == null) return;
    try {
      await file.writeAsString(mode.name);
    } catch (_) {
      // Ignore write failures in restricted environments.
    }
  }
}
