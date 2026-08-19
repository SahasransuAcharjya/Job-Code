import 'package:flutter/material.dart';

class AppColors {
  static const Color softMint = Color(0xFFA8E6CF);
  static const Color tealBlue = Color(0xFF00BFA6);
  static const Color coral = Color(0xFFFF6F61);
  static const Color offWhite = Color(0xFFFAFAFA);
  static const Color deepGray = Color(0xFF424242);
}

class AppRoutes {
  static const String onboarding = '/';
  static const String login = '/login';
  static const String studentDashboard = '/student-dashboard';
  static const String universityDashboard = '/university-dashboard';
  static const String employerDashboard = '/employer-dashboard';
  static const String resumeBuilder = '/resume-builder';
  static const String jobSearch = '/job-search';
  static const String jobApplications = '/job-applications';
  static const String chatList = '/chat-list';
  static const String chatScreen = '/chat-screen';
  static const String settings = '/settings';
  static const String profileCreation = '/profile-creation';
  static const String mockTest = '/mock-test';
}

enum UserType {
  student,
  university,
  employer,
}
