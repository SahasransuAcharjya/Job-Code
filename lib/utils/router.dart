import 'package:flutter/material.dart';
import '../constants.dart';
import '../features/authentication/views/login_screen.dart';
import '../features/authentication/views/onboarding_screen.dart';
import '../features/student/views/student_dashboard.dart';
import '../features/student/views/profile_creation.dart';
import '../features/university/views/analytics_dashboard.dart';
import '../features/employer/views/employer_dashboard.dart';
import '../features/resume_builder/views/resume_editor.dart';
import '../features/resume_builder/views/template_selector.dart';
import '../features/jobs/views/job_listing.dart';
import '../features/jobs/views/application_tracker.dart';
import '../features/chat/views/chat_list.dart';
import '../features/chat/views/chat_screen.dart';
import '../features/settings/views/settings_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.onboarding:
        return _buildRoute(settings, const OnboardingScreen());
      
      case AppRoutes.login:
        return _buildRoute(settings, LoginScreen());
      
      case AppRoutes.studentDashboard:
        return _buildRoute(settings, StudentDashboard());
      
      case AppRoutes.universityDashboard:
        return _buildRoute(settings, AnalyticsDashboard());
      
      case AppRoutes.employerDashboard:
        return _buildRoute(settings, EmployerDashboard());
      
      case AppRoutes.resumeBuilder:
        return _buildRoute(settings, const ResumeEditor());
      
      case AppRoutes.jobSearch:
        return _buildRoute(settings, JobListing());
      
      case AppRoutes.jobApplications:
        return _buildRoute(settings, ApplicationTracker());
      
      case AppRoutes.chatList:
        return _buildRoute(settings, ChatList());
      
      case AppRoutes.chatScreen:
        final args = settings.arguments as Map<String, dynamic>?;
        return _buildRoute(
          settings, 
          ChatScreen(
            conversationId: args?['conversationId'] ?? '',
            receiverId: args?['receiverId'] ?? '',
            receiverName: args?['receiverName'] ?? '',
          ),
        );
      
      case AppRoutes.settings:
        return _buildRoute(settings, SettingsScreen());
      
      case AppRoutes.profileCreation:
        return _buildRoute(settings, ProfileCreation());
        
      default:
        return _buildRoute(
          settings,
          Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }

  static PageRouteBuilder _buildRoute(RouteSettings settings, Widget page) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 0.1);
        const end = Offset.zero;
        const curve = Curves.easeInOut;
        
        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        var offsetAnimation = animation.drive(tween);
        
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: offsetAnimation,
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}
