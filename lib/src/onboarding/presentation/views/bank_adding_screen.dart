import 'package:fixit_partner/core/common/widget/submit_button.dart';
import 'package:fixit_partner/src/onboarding/presentation/widget/input_text_form.dart';
import 'package:fixit_partner/src/onboarding/presentation/widget/title_with_icon.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/services/route_names.dart';

class BankAddingScreen extends StatelessWidget {
  BankAddingScreen({super.key});

  TextEditingController bankNameController = TextEditingController();
  TextEditingController bankAccountController = TextEditingController();
  TextEditingController bankAccountConfirmController = TextEditingController();
  TextEditingController bankMobileController = TextEditingController();
  TextEditingController bankIFSCController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  const Text(
                    'Add your bank details',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  TitleWithIcon(
                    title: 'Choose a Bank',
                    icon: const Icon(
                      Icons.home_outlined,
                      color: Color(0xFF2660EA),
                    ),
                  ),
                  const SizedBox(height: 10),
                  InputTextForm(
                      controller: bankNameController,
                      text: 'Please enter your Name '),
                  const SizedBox(
                    height: 15,
                  ),
                  TitleWithIcon(
                    title: 'Full name as per your bank ',
                    icon: const Icon(
                      Icons.person_2_outlined,
                      color: Color(0xFF2660EA),
                    ),
                  ),
                  const SizedBox(height: 10),
                  InputTextForm(
                      controller: bankNameController,
                      text: 'Please enter your bank name'),
                  const SizedBox(
                    height: 15,
                  ),
                  TitleWithIcon(
                    title: 'Enter account number',
                    icon: const Icon(
                      Icons.wallet,
                      color: Color(0xFF2660EA),
                    ),
                  ),
                  const SizedBox(height: 10),
                  InputTextForm(
                      controller: bankAccountController,
                      text: 'Please enter your bank account number'),
                  const SizedBox(
                    height: 15,
                  ),
                  TitleWithIcon(
                    title: 'Confirm account number',
                    icon: const Icon(
                      Icons.wallet,
                      color: Color(0xFF2660EA),
                    ),
                  ),
                  const SizedBox(height: 10),
                  InputTextForm(
                      controller: bankAccountConfirmController,
                      text: 'Please confirm your bank account number'),
                  const SizedBox(
                    height: 15,
                  ),
                  TitleWithIcon(
                    title: 'Enter mobile number',
                    icon: const Icon(
                      Icons.wifi_calling_3_sharp,
                      color: Color(0xFF2660EA),
                    ),
                  ),
                  const SizedBox(height: 10),
                  InputTextForm(
                      controller: bankMobileController,
                      text: 'Please enter your mobile number'),
                  const SizedBox(
                    height: 15,
                  ),
                  TitleWithIcon(
                    title: 'IFSC Code',
                    icon: const Icon(
                      Icons.vpn_key,
                      color: Color(0xFF2660EA),
                    ),
                  ),
                  const SizedBox(height: 10),
                  InputTextForm(
                      controller: bankIFSCController,
                      text: 'Please enter IFSC code'),
                  const SizedBox(
                    height: 20,
                  )
                ],
              ),
            ),
            SubmitButton(
              text: 'Confirm',
              onPressed: () {
                context.go(RouteNames.homeScreen);
              },
            )
          ],
        ),
      ),
    ));
  }
}
