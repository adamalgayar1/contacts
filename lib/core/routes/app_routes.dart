import 'package:contact/splash_screen.dart';
import 'package:flutter/cupertino.dart';

import '../../home_screen.dart';

abstract class AppRoutes {
  static Map <String, WidgetBuilder> routes = {
    SplashScreen.routeName: (context) => const SplashScreen(),
    HomeScreen.routeName: (context) => const HomeScreen(),
  };
}