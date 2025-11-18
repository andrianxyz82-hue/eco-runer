import 'package:flutter/material.dart';
import 'package:eco_route_planner/screens/splash_screen.dart';
import 'package:eco_route_planner/screens/onboarding_screen.dart';
import 'package:eco_route_planner/screens/auth/login_screen.dart';
import 'package:eco_route_planner/screens/auth/register_screen.dart';
import 'package:eco_route_planner/screens/home/home_screen_v2.dart';
import 'package:eco_route_planner/screens/routes/route_results_screen_v2.dart';
import 'package:eco_route_planner/screens/routes/route_detail_screen.dart';
import 'package:eco_route_planner/screens/profile/profile_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String routeResults = '/route-results';
  static const String routeDetail = '/route-detail';
  static const String profile = '/profile';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      splash: (context) => const SplashScreen(),
      onboarding: (context) => const OnboardingScreen(),
      login: (context) => const LoginScreen(),
      register: (context) => const RegisterScreen(),
      home: (context) => const HomeScreen(),
      routeResults: (context) => const RouteResultsScreen(),
      routeDetail: (context) => const RouteDetailScreen(),
      profile: (context) => const ProfileScreen(),
    };
  }
}
