import 'package:flutter/material.dart';
import 'package:finpi/theme/app_theme.dart';
import 'package:finpi/screens/dashboard_screen.dart';

import 'package:finpi/theme/theme_provider.dart';

void main() {
  runApp(const FinPiApp());
}

class FinPiApp extends StatefulWidget {
  const FinPiApp({super.key});

  @override
  State<FinPiApp> createState() => _FinPiAppState();
}

class _FinPiAppState extends State<FinPiApp> {
  final ThemeProvider _themeProvider = ThemeProvider();

  @override
  Widget build(BuildContext context) {
    return ThemeScope(
      notifier: _themeProvider,
      child: ListenableBuilder(
        listenable: _themeProvider,
        builder: (context, child) {
          return MaterialApp(
            title: 'FinPi',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: _themeProvider.themeMode,
            home: const DashboardScreen(),
          );
        },
      ),
    );
  }
}
