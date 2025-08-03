import 'package:fixit_partner/core/common/snack_bar.dart';
import 'package:fixit_partner/core/common/widget/loading_widget.dart';
import 'package:fixit_partner/core/common/widget/submit_button.dart';
import 'package:fixit_partner/core/res/colors.dart';
import 'package:fixit_partner/core/res/image_constant.dart';
import 'package:fixit_partner/core/res/text_strings.dart';
import 'package:fixit_partner/core/services/route_names.dart';
import 'package:fixit_partner/src/auth/presentation/bloc/auth_bloc.dart';

import 'package:fixit_partner/src/auth/presentation/widget/input_number.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

// ignore: must_be_immutable
class AuthScreen extends StatelessWidget {
  TextEditingController phoneController = TextEditingController();

  AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is SendotpSuccess) {
              appSnackBar(message: 'Success', error: false, context: context);

              context.push(RouteNames.otpScreen);
            }

            if (state is SendotpFailure) {
              appSnackBar(
                  message: 'Failed to Send Otp', error: true, context: context);
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Image ===========================================
                  Image.asset(
                    ImageStrings.loginImage,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "Welcome to Fixit",
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.mainColor),
                  ),
                  const SizedBox(height: 30),

                  Container(
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.black),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10))),
                    child: Padding(
                        padding: const EdgeInsets.all(10.0),

                        // Mobile number input widget  ===========================================
                        child: InputPhoneNumber(
                          phoneController: phoneController,
                        )),
                  ),
                  const SizedBox(height: 20),

                  // button  to send otp in login screen or to navigate to otp screen ===========================================
                  BlocBuilder<AuthBloc, AuthState>(
                    builder: (context, state) {
                      if (state is AuthLoadingState) {
                        return const LoadingWidget();
                      }
                      return SubmitButton(
                        text: FixTexts.sendOTP,
                        onPressed: () {
                          if (phoneController.text.isNotEmpty) {
                            context.read<AuthBloc>().add(SendOtpEvent(
                                phoneNumber: phoneController.text));
                          } else {
                            appSnackBar(
                                message: 'Please enter Valid phone number',
                                error: true,
                                context: context);
                          }
                          // context.push(RouteNames.otpScreen);
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                          text: 'By Signing in, I accept the \n',
                          style: TextStyle(color: AppColors.black),
                          children: [
                            TextSpan(
                                text: 'Terms & Conditions',
                                style: TextStyle(color: AppColors.mainColor)),
                            TextSpan(
                                text: ' and ',
                                style: TextStyle(color: AppColors.black)),
                            TextSpan(
                                text: 'Privacy Policy',
                                style: TextStyle(color: AppColors.mainColor))
                          ])),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
