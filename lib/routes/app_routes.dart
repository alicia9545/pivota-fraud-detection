import 'package:flutter/material.dart';
import '../presentation/statistics_screen/statistics_screen.dart';
import '../presentation/my_cards_screen/my_cards_screen.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/sign_in_screen/sign_in_screen.dart';
import '../presentation/home_screen/home_screen.dart';
import '../presentation/sign_up_screen/sign_up_screen.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String statistics = '/statistics-screen';
  static const String myCards = '/my-cards-screen';
  static const String splash = '/splash-screen';
  static const String signIn = '/sign-in-screen';
  static const String home = '/home-screen';
  static const String signUp = '/sign-up-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    statistics: (context) => const StatisticsScreen(),
    myCards: (context) => const MyCardsScreen(),
    splash: (context) => const SplashScreen(),
    signIn: (context) => const SignInScreen(),
    home: (context) => const HomeScreen(),
    signUp: (context) => const SignUpScreen(),
    // TODO: Add your other routes here
  };
}
