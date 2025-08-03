import 'dart:developer';

import 'package:fixit_partner/core/services/route_names.dart';
import 'package:fixit_partner/src/help/views/chat_screen.dart';
import 'package:fixit_partner/src/help/views/help_screen.dart';
import 'package:fixit_partner/src/home/presentation/views/home_screen.dart';
import 'package:fixit_partner/src/onboarding/presentation/views/address_adding_screen.dart';
import 'package:fixit_partner/src/profile/presentation/views/profile_editscreen.dart';
import 'package:fixit_partner/src/profile/presentation/views/profile_screen.dart';
import 'package:fixit_partner/src/onboarding/presentation/views/service_selection.dart';

import 'screen_exports.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// navigation key for route and shell route
final GlobalKey<NavigatorState> rootNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'root');
final shellNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  AppRouter._();

  //---- Static instance of AppRouter -----
  static final AppRouter _instance = AppRouter._();

  //---- Static method to access the router ----
  static GoRouter get router => _instance._router;

  final GoRouter _router = GoRouter(
    navigatorKey: rootNavigatorKey,
    routes: [
      ShellRoute(
        navigatorKey: shellNavigatorKey,
        builder: (context, state, child) => MainScreen(
          body: child,
        ),
        routes: [
          GoRoute(
            path: RouteNames.homeScreen,
            name: RouteNames.homeScreen,
            parentNavigatorKey: shellNavigatorKey,
            builder: (context, state) {
            
              return HomeScreen();
            },
          ),
          GoRoute(
            parentNavigatorKey: shellNavigatorKey,
            path: RouteNames.helpScreen,
            name: RouteNames.helpScreen,
            builder: (context, state) => const HelpScreen(),
          ),
          GoRoute(
            parentNavigatorKey: shellNavigatorKey,
            path: RouteNames.orderScreen,
            name: RouteNames.orderScreen,
            builder: (context, state) => const OrderScreen(),
          ),
          GoRoute(
            path: RouteNames.profileScreen,
            name: RouteNames.profileScreen,
            parentNavigatorKey: shellNavigatorKey,
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
      GoRoute(
        name: RouteNames.initialRoute,
        path: RouteNames.initialRoute,
        builder: (context, state) => SplashScreen(),
      ),
      GoRoute(
        name: RouteNames.serviceSelcetionScreen,
        path: RouteNames.serviceSelcetionScreen,
        builder: (context, state) => const ServiceSelection(),
      ),
      GoRoute(
        name: RouteNames.authScreen,
        path: RouteNames.authScreen,
        builder: (context, state) => AuthScreen(),
      ),
      // GoRoute(
      //   name: RouteNames.homeScreen,
      //   path: RouteNames.homeScreen,
      //   builder: (context, state) => HomeScreen(),
      // ),
      // GoRoute(
      //   name: RouteNames.orderScreen,
      //   path: RouteNames.orderScreen,
      //   builder: (context, state) => const OrderScreen(),
      // ),
      GoRoute(
        name: RouteNames.otpScreen,
        path: RouteNames.otpScreen,
        builder: (context, state) => const OtpScreen(),
      ),
      GoRoute(
        name: RouteNames.documentAddingScreen,
        path: RouteNames.documentAddingScreen,
        builder: (context, state) => const DocumentAddingScreen(),
      ),
      GoRoute(
        name: RouteNames.detailsAddingScreen,
        path: RouteNames.detailsAddingScreen,
        builder: (context, state) =>  DetailsAddingScreen(),
      ),
      GoRoute(
        name: RouteNames.addressAddingScreen,
        path: RouteNames.addressAddingScreen,
        builder: (context, state) =>  AddressAddingScreen(),
      ),
      GoRoute(
        name: RouteNames.bankAddingScreen,
        path: RouteNames.bankAddingScreen,
        builder: (context, state) =>  BankAddingScreen(),
      ),

      GoRoute(
        name: RouteNames.profileEditScreen,
        path: RouteNames.profileEditScreen,
        builder: (context, state) => const ProfileEditScreen(),
      ),
      GoRoute(
        name: RouteNames.chatScreen,
        path: RouteNames.chatScreen,
        builder: (context, state) => const ChatScreen(),
      ),
    ],
  );
}
