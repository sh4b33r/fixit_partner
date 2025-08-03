import 'dart:async';
import 'dart:developer';
import 'package:fixit_partner/core/common/snack_bar.dart';
import 'package:fixit_partner/core/common/widget/loading_widget.dart';
import 'package:fixit_partner/core/common/widget/submit_button.dart';
import 'package:fixit_partner/core/res/colors.dart';
import 'package:fixit_partner/core/res/image_constant.dart';
import 'package:fixit_partner/core/res/text_strings.dart';
import 'package:fixit_partner/core/services/route_names.dart';
import 'package:fixit_partner/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:fixit_partner/src/auth/presentation/widget/otpform.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  List<TextEditingController> controllers =
      List.generate(6, (_) => TextEditingController());
  bool isTimerLoading = false;
  Timer? timer;
  int time = 60;

  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    timerStart();
    super.initState();
  }

  void timerStart() {
    isTimerLoading = true;
    setState(() {});
    time = 60;
    timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (time > 0) {
          time--;
        } else {
          isTimerLoading = false;
          timer.cancel();
        }
        setState(() {});
      },
    );
  }

  @override
  void dispose() {
    if (timer != null) {
      timer!.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is OptVerificationFailed) {
            // controllers.clear();
            // controllers = List.generate(6, (_) => TextEditingController());
            appSnackBar(
                message: 'Otp verifcation failed',
                error: true,
                context: context);
          } else if (state is OptVerificationSuccess) {
            appSnackBar(
                message: 'Otp verifcation success',
                error: false,
                context: context);
          } else if (state is ReSendotpFailure) {
            appSnackBar(
                message: 'resendOtp failed', error: true, context: context);
            if (timer != null) {
              timer!.cancel();
            }
          } else if (state is ReSendotpSuccess) {
            appSnackBar(
                message: 'resendOtp success', error: false, context: context);
          } else if (state is FindPartnerSuccess) {
            log('routing to Home FIndParnterSuccess state');
            context.go(RouteNames.homeScreen);
            // if (state.alredyPartner) {
            // } else {
            //   context.go(RouteNames.documentAddingScreen);
            // }
            if (state.alredyPartner) {
              log('TRUE USER PRESENT ');
              context.go(RouteNames.homeScreen);
            } else {
              log('false no user ');
              context.go(RouteNames.homeScreen);
              // context.go(RouteNames.documentAddingScreen);
            }
          }
        },
        builder: (context, state) {
          if (state is AuthScreenLoading) {
            return const Center(child: LoadingWidget());
          }
          return SingleChildScrollView(
            child: Column(
              children: [
                // image above in otp screen====================
                Padding(
                  padding: const EdgeInsets.only(
                      right: 20, left: 20, bottom: 20, top: 20),
                  child: Image.asset(ImageStrings.otpImage),
                ),

                const SizedBox(
                  height: 10,
                ),
                Text('OTP Verification',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.mainColor)),

                const SizedBox(
                  height: 5,
                ),

                const Text(
                  "Enter the 4-digit code sent to +919876543210",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(
                  height: 20,
                ),
                // ====================================
                Padding(
                  padding: const EdgeInsets.only(right: 50, left: 50),
                  child: OtpForm(
                    controllers: controllers,
                  ),
                ),

                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    if (state is AuthLoadingState) {
                      return const LoadingWidget();
                    }
                    return Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: SubmitButton(
                        text: FixTexts.verify,
                        onPressed: () {
                          String otpString = controllers
                              .map((controller) => controller.text)
                              .join();
                          if (otpString.length < 6) {
                            appSnackBar(
                                message: 'Please enter 6 digit OTP',
                                error: true,
                                context: context);
                          } else {
                            context
                                .read<AuthBloc>()
                                .add(VerifyOtpEvent(otp: int.parse(otpString)));
                          }
                        },
                      ),
                    );
                  },
                ),
                isTimerLoading
                    ? Text('You can resend OTP after $time')
                    : InkWell(
                        onTap: () {
                          timerStart();
                          context.read<AuthBloc>().add(ResendOtpEvent());
                        },
                        child: RichText(
                            textAlign: TextAlign.center,
                            text: const TextSpan(
                                text: "Didn't recieve any code ?",
                                style:
                                    TextStyle(color: Colors.grey, fontSize: 13),
                                children: [
                                  TextSpan(
                                      text: " RESEND CODE",
                                      style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 13, 78, 232),
                                          fontSize: 13)),
                                ])),
                      )
              ],
            ),
          );
        },
      ),
    );
  }
}
