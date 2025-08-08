import 'package:flutter/material.dart';

/// A service for handling navigation throughout the app.
/// 
/// This service provides methods for navigating to different screens,
/// replacing the current screen, and going back to the previous screen.
class NavigationService {
  static final NavigationService _instance = NavigationService._internal();
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  factory NavigationService() {
    return _instance;
  }

  NavigationService._internal();

  /// Returns the current navigation context.
  BuildContext? get currentContext => navigatorKey.currentContext;

  /// Returns the current navigation state.
  NavigatorState? get currentState => navigatorKey.currentState;

  /// Navigates to a new screen.
  /// 
  /// The [routeName] parameter is the name of the route to navigate to.
  /// The [arguments] parameter is optional data to pass to the new screen.
  Future<dynamic> navigateTo(String routeName, {Object? arguments}) {
    return navigatorKey.currentState!.pushNamed(routeName, arguments: arguments);
  }

  /// Replaces the current screen with a new one.
  /// 
  /// The [routeName] parameter is the name of the route to navigate to.
  /// The [arguments] parameter is optional data to pass to the new screen.
  Future<dynamic> replaceTo(String routeName, {Object? arguments}) {
    return navigatorKey.currentState!.pushReplacementNamed(routeName, arguments: arguments);
  }

  /// Navigates to a new screen and removes all previous screens from the stack.
  /// 
  /// The [routeName] parameter is the name of the route to navigate to.
  /// The [arguments] parameter is optional data to pass to the new screen.
  Future<dynamic> navigateToAndRemoveUntil(String routeName, {Object? arguments}) {
    return navigatorKey.currentState!.pushNamedAndRemoveUntil(
      routeName,
      (Route<dynamic> route) => false,
      arguments: arguments,
    );
  }

  /// Navigates to a new screen and removes all previous screens until a specific route.
  /// 
  /// The [routeName] parameter is the name of the route to navigate to.
  /// The [untilRouteName] parameter is the name of the route to stop removing at.
  /// The [arguments] parameter is optional data to pass to the new screen.
  Future<dynamic> navigateToAndRemoveUntilRoute(String routeName, String untilRouteName, {Object? arguments}) {
    return navigatorKey.currentState!.pushNamedAndRemoveUntil(
      routeName,
      ModalRoute.withName(untilRouteName),
      arguments: arguments,
    );
  }

  /// Goes back to the previous screen.
  /// 
  /// The [result] parameter is optional data to pass back to the previous screen.
  void goBack({dynamic result}) {
    return navigatorKey.currentState!.pop(result);
  }

  /// Checks if the navigator can go back.
  bool canGoBack() {
    return navigatorKey.currentState!.canPop();
  }

  /// Goes back to the previous screen if possible.
  /// 
  /// The [result] parameter is optional data to pass back to the previous screen.
  /// Returns true if the navigator went back, false otherwise.
  /* bool maybePop({dynamic result}) {
    return navigatorKey.currentState!.canPop() ? navigatorKey.currentState!.pop(result) == null : false;
  } */

  /// Navigates to a new screen using a custom route.
  /// 
  /// The [route] parameter is the route to navigate to.
  Future<dynamic> navigateWithRoute(Route<dynamic> route) {
    return navigatorKey.currentState!.push(route);
  }

  /// Replaces the current screen with a new one using a custom route.
  /// 
  /// The [route] parameter is the route to navigate to.
  Future<dynamic> replaceWithRoute(Route<dynamic> route) {
    return navigatorKey.currentState!.pushReplacement(route);
  }
}