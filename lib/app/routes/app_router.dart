import 'package:flutter/material.dart';
import 'package:super_fit/app/routes/route_names.dart';
import 'package:super_fit/features/auth/presentation/pages/sign_in_page.dart';
import 'package:super_fit/features/auth/presentation/pages/sign_up_page.dart';
import 'package:super_fit/features/home/presentation/pages/home_page.dart';
import 'package:super_fit/features/onboarding/presentation/pages/onboarding_page.dart';

class AppRouter {
  static const String initialRoute = RouteNames.onboarding;

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingPage());

      case RouteNames.signIn:
        return MaterialPageRoute(builder: (_) => const SignInPage());

      case RouteNames.signUp:
        return MaterialPageRoute(builder: (_) => const SignUpPage());

      case RouteNames.home:
        return MaterialPageRoute(builder: (_) => const HomePage());

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Ruta no encontrada'),
            ),
          ),
        );
    }
  }
}