import 'package:fixit_partner/core/common/widget/submit_button.dart';
import 'package:fixit_partner/core/res/colors.dart';
import 'package:fixit_partner/core/services/route_names.dart';
import 'package:fixit_partner/src/onboarding/presentation/widget/input_text_form.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AddressAddingScreen extends StatefulWidget {
  const AddressAddingScreen({super.key});

  @override
  State<AddressAddingScreen> createState() => _AddressAddingScreenState();
}

class _AddressAddingScreenState extends State<AddressAddingScreen> {
  TextEditingController addressController1 = TextEditingController();

  TextEditingController addressController2 = TextEditingController();

  TextEditingController addressController3 = TextEditingController();

  TextEditingController addressController4 = TextEditingController();

  TextEditingController addressController11 = TextEditingController();

  TextEditingController addressController22 = TextEditingController();

  TextEditingController addressController33 = TextEditingController();

  TextEditingController addressController44 = TextEditingController();

  bool isCurrentAndPermanentAddressSame = false;

  void updateAddressAccoringtoCheck() {
    if (isCurrentAndPermanentAddressSame) {
      addressController11.text = addressController1.text;
      addressController22.text = addressController2.text;
      addressController33.text = addressController3.text;
      addressController44.text = addressController4.text;
    } else {
      addressController11.clear();
      addressController22.clear();
      addressController33.clear();
      addressController44.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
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
                    'Enter your Current Address',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  InputTextForm(
                    controller: addressController1,
                    text: 'Name',
                  ),
                  const SizedBox(height: 10),
                  InputTextForm(
                    controller: addressController2,
                    text: 'House no , Flat, Building ',
                  ),
                  const SizedBox(height: 10),
                  InputTextForm(
                    controller: addressController3,
                    text: 'Road no , Area /sector/Mohalla , Village, Colony ',
                  ),
                  const SizedBox(height: 10),
                  InputTextForm(
                    controller: addressController4,
                    text: 'Landmark(Optional)',
                  ),
                  const SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Transform.scale(
                        scale: 1.2,
                        child: Checkbox(
                          side: BorderSide(color: AppColors.black, width: 1),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5)),
                          value: isCurrentAndPermanentAddressSame,
                          onChanged: (value) {
                            setState(() {
                              isCurrentAndPermanentAddressSame = value!;
                              updateAddressAccoringtoCheck();
                            });
                          },
                        ),
                      ),
                      const Text(
                        'Current address is same as permanent address',
                        style: TextStyle(fontSize: 14),
                      )
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Enter your Permanent Address',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  InputTextForm(
                    controller: addressController11,
                    text: 'Name',
                  ),
                  const SizedBox(height: 10),
                  InputTextForm(
                    controller: addressController22,
                    text: 'House no , Flat, Building ',
                  ),
                  const SizedBox(height: 10),
                  InputTextForm(
                    controller: addressController33,
                    text: 'Road no , Area /sector/Mohalla , Village, Colony ',
                  ),
                  const SizedBox(height: 10),
                  InputTextForm(
                    controller: addressController44,
                    text: 'Landmark(Optional)',
                  ),
                ],
              ),
            ),
            SubmitButton(
              onPressed: () {
                context.push(RouteNames.bankAddingScreen);
              },
              text: 'Next',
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
