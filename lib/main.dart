import 'package:flutter/material.dart';
import 'package:finpi/theme/app_theme.dart';
import 'package:finpi/screens/dashboard_screen.dart';

void main() {
  runApp(const FinPiApp());
}

class FinPiApp extends StatelessWidget {
  const FinPiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FinPi',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system, // Starts with system preference
      home: const DashboardScreen(),
    );
  }
}
