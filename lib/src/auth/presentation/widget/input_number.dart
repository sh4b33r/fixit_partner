import 'package:flutter/material.dart';
import 'package:intl_phone_number_input_v2/intl_phone_number_input.dart';

class InputPhoneNumber extends StatelessWidget {
  InputPhoneNumber({super.key, required this.phoneController});

  final TextEditingController phoneController;
  PhoneNumber _phoneNumber = PhoneNumber(isoCode: 'IN', dialCode: '+91');

  @override
  Widget build(BuildContext context) {
    return InternationalPhoneNumberInput(
      onInputChanged: (PhoneNumber number) {
        _phoneNumber = number;
      },
      onInputValidated: (bool value) {},
      validator: (String? value) {
        // if (value != null ? value.length < 10 : false) {
        //   return 'enter 10 digit number';
        // } else {
        //   return null;
        // }
      },

      selectorConfig: const SelectorConfig(
        selectorType: PhoneInputSelectorType.DIALOG,
        showFlags: true,
        useEmoji: true,
      ),
      maxLength: 10,
      countries: const ['IN'],
      hintText: "Enter your mobile number",
      initialValue: PhoneNumber(isoCode: 'IN', dialCode: '+91'),

      spaceBetweenSelectorAndTextField: 0.1,
      cursorColor: Colors.transparent,
      textFieldController: phoneController,
      formatInput: false,
      errorMessage: "Invalid phone number",
      inputBorder: InputBorder.none,
      // inputBorder: OutlineInputBorder(),
    );
  }
}
