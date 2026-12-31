import 'package:flutter/material.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_store.dart';
import 'features/auth/data/auth_service.dart';
import 'features/splash/presentation/splash_screen.dart';

/// Root widget for the Infovia application with auth and persistent theme state.
class InfoviaApp extends StatefulWidget {
  const InfoviaApp({super.key});

  @override
  State<InfoviaApp> createState() => _InfoviaAppState();
}

class _InfoviaAppState extends State<InfoviaApp> {
  final AuthService _authService = AuthService();
  final ThemeStore _themeStore = ThemeStore.instance;

  @override
  void initState() {
    super.initState();
    _themeStore.load();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _themeStore,
      builder: (context, _) {
        final mode = _themeStore.themeMode;
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: mode,
          home: SplashScreen(
            authService: _authService,
            themeMode: mode,
            onThemeModeChanged: _themeStore.setThemeMode,
          ),
        );
      },
    );
  }
}
