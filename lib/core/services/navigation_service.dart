import 'package:flutter/material.dart';

class NavigationService {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  void pushReplacement(String routeName) {
    navigatorKey.currentState?.pushReplacementNamed(routeName);
  }

  void pop() {
    navigatorKey.currentState?.pop();
  }

  void push(String routeName, {Object? arguments}) {
    navigatorKey.currentState?.pushNamed(routeName, arguments: arguments);
  }


  void pushAndRemoveAll(String routeName, {Object? arguments}) {
    navigatorKey.currentState?.pushNamedAndRemoveUntil(
      routeName,
      (route) => false,  
      arguments: arguments,
    );
  }
}