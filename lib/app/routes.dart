import 'package:flutter/material.dart';
import 'package:forinterview/features/auth/presentation/screens/login_screen.dart';
import 'package:forinterview/features/auth/presentation/screens/register_screen.dart';
import 'package:forinterview/features/home/presentation/screens/home_screen.dart';
import 'package:forinterview/features/profile/presentation/screens/profile_screen.dart';
import 'package:forinterview/features/settings/presentation/screens/settings_screen.dart';

class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const register = '/register';
  static const home = '/home';
  static const profile = '/profile';
  static const settings = '/settings';

  static Map<String, WidgetBuilder> get routes => {
        login: (_) => const LoginScreen(),
        register: (_) => const RegisterScreen(),
        home: (_) => const HomeScreen(),
        profile: (_) => const ProfileScreen(),
        settings: (_) => const SettingsScreen(),
      };
}
