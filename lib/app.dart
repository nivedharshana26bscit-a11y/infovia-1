import 'package:flutter/material.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/data/auth_service.dart';
import 'features/splash/presentation/splash_screen.dart';

/// Root widget for the Infovia application with auth and theme state.
class InfoviaApp extends StatefulWidget {
  const InfoviaApp({super.key});

  @override
  State<InfoviaApp> createState() => _InfoviaAppState();
}

class _InfoviaAppState extends State<InfoviaApp> {
  final AuthService _authService = AuthService();
  ThemeMode _themeMode = ThemeMode.system;

  void _updateThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    setState(() => _themeMode = mode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      home: SplashScreen(
        authService: _authService,
        themeMode: _themeMode,
        onThemeModeChanged: _updateThemeMode,
      ),
    );
  }
}
