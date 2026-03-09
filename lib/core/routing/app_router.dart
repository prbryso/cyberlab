import 'package:flutter/material.dart';
import 'package:cyber_lab/ui/screens/home_screen.dart';
import 'package:cyber_lab/modules/password_cracking/ui/password_screen.dart';
import 'package:cyber_lab/modules/password_cracking/ui/password_simulation_screen.dart';
import 'package:cyber_lab/modules/encryption_explorer/ui/encryption_screen.dart';
import 'package:cyber_lab/modules/phishing_detective/ui/phishing_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {

      case '/':
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        );

      case '/password':
        return MaterialPageRoute(
          builder: (_) => const PasswordScreen(),
        );

      case '/password/sim':
        return MaterialPageRoute(
          builder: (_) => const PasswordSimulationScreen(),
        );

      case '/encryption':
        return MaterialPageRoute(
          builder: (_) => const EncryptionScreen(),
        );

      case '/phishing':
        return MaterialPageRoute(
          builder: (_) => const PhishingScreen(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text("404 — Page Not Found")),
          ),
        );
    }
  }
}