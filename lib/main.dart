import 'dart:developer';
import 'dart:isolate';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:fixit_partner/core/services/injection_container.dart';
import 'package:fixit_partner/core/services/router.dart';
import 'package:fixit_partner/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:fixit_partner/src/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  await initGetIt();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  runApp(const MyApp());
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  log(message.notification!.title.toString());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthBloc(
              findPartnerUsecase: sl(),
              sendOtpUsecase: sl(),
              verifyOtpUsecase: sl(),
              setPreferenceUsecase: sl()),
        ),
        BlocProvider(
            create: (context) =>
                OnboardingBloc(onboardingDataSubmitUsecase: sl())),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Fixit Partner App',
        routerConfig: AppRouter.router,
      ),
    ));
  }
}
