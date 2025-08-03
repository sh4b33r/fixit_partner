import 'dart:developer';
import 'package:dartz/dartz_unsafe.dart';
import 'package:fixit_partner/core/common/enums/service_selection_enums.dart';
import 'package:fixit_partner/core/common/snack_bar.dart';
import 'package:fixit_partner/core/common/widget/submit_button.dart';
import 'package:fixit_partner/core/res/colors.dart';
import 'package:fixit_partner/core/res/image_constant.dart';
import 'package:fixit_partner/core/services/route_names.dart';
import 'package:fixit_partner/main.dart';
import 'package:fixit_partner/src/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:fixit_partner/src/onboarding/presentation/widget/sevice_items.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ServiceSelection extends StatefulWidget {
  const ServiceSelection({super.key});

  @override
  State<ServiceSelection> createState() => _ServiceSelectionState();
}

class _ServiceSelectionState extends State<ServiceSelection> {
  final List<bool> selectedServices = [false, false, false, false];
  final List<String> services = [
    "Washing Services",
    "Home Cleaning",
    "Electrician",
    "Home Appliances"
  ];
  int? selectedIndex;
  // ServiceSelectionEnums serviceEnums;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Select your services',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          TextButton(
            onPressed: () {
              showSeeAllPopup(context);
            },
            child: const Text(
              'See all',
              style: TextStyle(color: Colors.blue),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                children: [
                  _buildServiceItem(
                    'Washing Services',
                    ImageStrings.washingServices,
                    0,
                  ),
                  _buildServiceItem(
                    'Home Cleaning',
                    ImageStrings.homeCleaning,
                    1,
                  ),
                  _buildServiceItem(
                    'Electrician',
                    ImageStrings.electrician,
                    2,
                  ),
                  _buildServiceItem(
                    'Home Appliances',
                    ImageStrings.homeAppliances,
                    3,
                  ),
                ],
              ),
            ),
            SizedBox(
                width: double.infinity,
                child: SubmitButton(
                    text: 'Next',
                    elips: 10,
                    icon: Icon(
                      Icons.arrow_right_alt_outlined,
                      color: AppColors.white,
                    ),
                    onPressed: () {
                      if (selectedIndex != null) {
                        context.read<OnboardingBloc>().service =
                            services[selectedIndex!];

                        context.push(RouteNames.documentAddingScreen);
                      } else {
                        appSnackBar(
                            message: "Please Select a Service",
                            error: true,
                            context: context);
                      }
                    })),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceItem(String title, String imagePath, int index) {
    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              Card(
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 2,
                left: 2,
                child: Checkbox(
                  fillColor: const WidgetStatePropertyAll(Colors.blue),
                  value: selectedServices[index],
                  onChanged: (bool? value) {
                    setState(() {
                      for (int i = 0; i < selectedServices.length; i++) {
                        if (i == index) {
                          selectedServices[i] = value ?? false;
                          value! ? selectedIndex = i : selectedIndex = null;
                        } else {
                          selectedServices[i] = false;
                        }
                      }
                      log(selectedServices.toString());
                    });
                  },
                  activeColor: Colors.blue,
                ),
              ),
            ],
          ),
        ),
        Text(
          title,
          style: const TextStyle(fontSize: 16),
        ),
      ],
    );
  }
}
