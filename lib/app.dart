// lib/app.dart

import 'package:flutter/material.dart';
import 'core/constants/route_constants.dart';
import 'core/router/app_router.dart';
import 'core/theme/theme_notifier.dart';
import 'core/theme/app_theme.dart';

class DelcomHeadsetsApp extends StatefulWidget {
  const DelcomHeadsetsApp({super.key});

  @override
  State<DelcomHeadsetsApp> createState() => _DelcomHeadsetsAppState();
}

class _DelcomHeadsetsAppState extends State<DelcomHeadsetsApp> {
  final ThemeNotifier _themeNotifier = ThemeNotifier(initial: ThemeMode.light);

  @override
  void dispose() {
    _themeNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _themeNotifier,
      builder: (context, _) {
        return MaterialApp(
          title: 'Delcom Headsets',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: _themeNotifier.value,
          initialRoute: RouteConstants.home,
          onGenerateRoute: AppRouter.generateRoute,
        );
      },
    );
  }
}