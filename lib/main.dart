import 'package:flutter/material.dart';
import 'package:job_app/app_theme.dart';
import 'package:job_app/utils/router.dart';
import 'package:job_app/features/authentication/views/onboarding_screen.dart';

@pragma('vm:entry-point')
void main() {
  runApp(const HiredUpApp());
}

class HiredUpApp extends StatefulWidget {
  const HiredUpApp({super.key});

  @override
  _HiredUpAppState createState() => _HiredUpAppState();
}

class _HiredUpAppState extends State<HiredUpApp> {
  bool _isDarkMode = false;

  void toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HiredUp',
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      onGenerateRoute: AppRouter.generateRoute,
      home: OnboardingScreen(toggleTheme: toggleTheme),
      debugShowCheckedModeBanner: false,
    );
  }
}
