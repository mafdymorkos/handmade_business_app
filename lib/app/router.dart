import 'package:flutter/material.dart';

import '../features/home/screens/home_shell_screen.dart';
import '../features/pricing/screens/pricing_screen.dart';
import '../features/pricing_setup/screens/pricing_setup_screen.dart';

class AppRouter {
  static const String home = '/';
  static const String pricingSetup = '/pricing-setup';
  static const String pricing = '/pricing';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute<void>(
          builder: (_) => const HomeShellScreen(),
          settings: settings,
        );

      case pricingSetup:
        return MaterialPageRoute<void>(
          builder: (_) => const PricingSetupScreen(),
          settings: settings,
        );

      case pricing:
        final templateId = settings.arguments as String?;
        return MaterialPageRoute<void>(
          builder: (_) => PricingScreen(
            initialTemplateId: templateId,
          ),
          settings: settings,
        );

      default:
        return MaterialPageRoute<void>(
          builder: (_) => const HomeShellScreen(),
          settings: settings,
        );
    }
  }
}