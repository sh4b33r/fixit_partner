import 'dart:developer';

import 'package:fixit_partner/core/common/widget/submit_button.dart';
import 'package:fixit_partner/core/services/route_names.dart';
import 'package:fixit_partner/main.dart';
import 'package:fixit_partner/src/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:fixit_partner/src/onboarding/presentation/widget/input_text_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../widget/custom_selection_radio.dart';

class DetailsAddingScreen extends StatelessWidget {
  DetailsAddingScreen({super.key});

  final ValueNotifier<String> _selectedNotificationMethod =
      ValueNotifier<String>('');
  TextEditingController experienceControllrer = TextEditingController();
  TextEditingController serviceControllrer = TextEditingController();
  @override
  Widget build(BuildContext context) {
    serviceControllrer.text =
        context.watch<OnboardingBloc>().service.toString();
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  const SizedBox(height: 10),
                  const Text(
                    'Enter your Details',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  InputTextForm(
                    text: 'Enter Your Experience',
                    controller: experienceControllrer,
                  ),
                  const SizedBox(height: 10),
                  InputTextForm(
                    enabled: false,
                    text: 'Enter Your Skills',
                    controller: serviceControllrer,
                  ),
                  const SizedBox(height: 25),
                  // Text(
                  //   'Enter working hour',
                  //   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  // ),
                  // SizedBox(height: 20),
                  // Text(
                  //   'From',
                  //   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  // ),
                  // SizedBox(height: 10),
                  // InputTextForm(
                  //   text: 'HH : MM',
                  // ),
                  // SizedBox(height: 10),
                  // Text(
                  //   'To',
                  //   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  // ),
                  // SizedBox(height: 10),
                  // InputTextForm(
                  //   text: 'HH : MM',
                  // ),
                  // SizedBox(height: 25),
                  const Text(
                    'How do you want to receive order',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ValueListenableBuilder<String>(
                    valueListenable: _selectedNotificationMethod,
                    
                    builder: (context, selectedValue, child) {
                      return Column(
                        children: [
                          CustomSelectionRow(
                            text: 'Notify by Call',
                            isSelected: selectedValue == 'Call',
                            onTap: () {
                              _selectedNotificationMethod.value = 'Call';
                            },
                          ),
                          CustomSelectionRow(
                            text: 'Notify by Text',
                            isSelected: selectedValue == 'Text',
                            onTap: () {
                              _selectedNotificationMethod.value = 'Text';
                            },
                          ),
                          CustomSelectionRow(
                            text: 'Notify by WhatsApp',
                            isSelected: selectedValue == 'whatsapp',
                            onTap: () {
                              _selectedNotificationMethod.value = 'whatsapp';
                            },
                          ),
                        ],
                      );
                    },

                    // }
                  ),
                  // InputTextForm(
                  //   text: 'Notify by call',
                  // ),
                  // SizedBox(height: 10),
                  // InputTextForm(
                  //   text: 'Notify by text',
                  // ),
                  // SizedBox(height: 10),
                  // InputTextForm(
                  //   text: 'Notify by whatsapp',
                  // ),
                ],
              ),
            ),
            SubmitButton(
              text: 'Next',
              onPressed: () {
                final selectedMethod = _selectedNotificationMethod.value;
                log('Selected Notification Method: $selectedMethod');
                context.push(RouteNames.addressAddingScreen);
              },
              icon: const Icon(
                Icons.arrow_right_alt,
                color: Colors.white,
              ),
            )
          ],
        ),
      ),
    );
  }
}
