import 'dart:developer';

import 'package:fixit_partner/core/res/image_constant.dart';
import 'package:fixit_partner/core/services/injection_container.dart';
import 'package:fixit_partner/core/services/notifications/notification_services.dart';
import 'package:fixit_partner/core/services/route_names.dart';
import 'package:fixit_partner/src/notification/presentation/notification_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/splash_bloc.dart';

class SplashScreen extends StatefulWidget {
  
  
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  NotificationServices notificationServices = NotificationServices();

  @override
  void initState() {
 
    super.initState();
    notificationServices.requestNotificationPermission();
    notificationServices.firebaseInit(context);
    // notificationServices.isTokenRefresh();66 
    notificationServices.getDeviceToken().then(
      (value) {

        log("Device Token ::  $value");
      } ,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocProvider(
        create: (context) =>
            SplashBloc(getPreferenceUsecase: sl())..add(OnLoadingEvent()),
        child: BlocListener<SplashBloc, SplashState>(
          listener: (context, state) {
            if (state is NavigateToHome) {
              // context.go('/document_adding_screen');
              context.go(RouteNames.homeScreen);
            } else if (state is NavigateToLogin) {
              //  context.go('/document_adding_screen');
              context.go(RouteNames.authScreen);
              // context.go('/login');
            }
          },
          child: Center(
            child: Container(
              color: Colors.white,
              padding: EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    ImageStrings.fixitLogo,
                    width: 300,
                    height: 300,
                  ),
                  Text('Partner App')
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
