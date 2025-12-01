import 'package:app/auth/view/login_view.dart';
import 'package:app/auth/view/signup_view.dart';
import 'package:app/features/onboarding/view/onboarding_view.dart';
import 'package:app/screens/home/view/home_page.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const OnBoardingView());

      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginView());

      case '/signup':
        return MaterialPageRoute(builder: (_) => const SignUpView());

      case '/home':
        return MaterialPageRoute(
          builder: (_) => const MyHomePage(title: "Vendorsa"),
        );

      default:
        return MaterialPageRoute(builder: (_) => const OnBoardingView());
    }
  }
}
