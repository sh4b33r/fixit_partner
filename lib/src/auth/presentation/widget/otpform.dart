// import 'package:fixit_partner/core/res/colors.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// class OtpForm extends StatelessWidget {
//   const OtpForm({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Form(
//         child: Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Container(
//           decoration: BoxDecoration(
//               border: Border.all(color: AppColors.mainColor),
//               borderRadius: BorderRadius.circular(5)),
//           child: SizedBox(
//             width: 64,
//             height: 59,
//             child: TextFormField(
//               onSaved: (bx1) {},
//               onChanged: (value) {
//                 if (value.length == 1) {
//                   FocusScope.of(context).nextFocus();
//                 }
//               },
//               keyboardType: TextInputType.number,
//               textAlign: TextAlign.center,
//               inputFormatters: [
//                 LengthLimitingTextInputFormatter(1),
//                 FilteringTextInputFormatter.digitsOnly
//               ],
//               decoration:
//                   InputDecoration(hintText: "0", border: InputBorder.none),
//             ),
//           ),
//         ),
//         Container(
//           decoration: BoxDecoration(
//               border: Border.all(color: AppColors.mainColor),
//               borderRadius: BorderRadius.circular(5)),
//           child: SizedBox(
//             width: 64,
//             height: 59,
//             child: TextFormField(
//               onSaved: (bx2) {},
//               onChanged: (value) {
//                 if (value.length == 1) {
//                   FocusScope.of(context).nextFocus();
//                 }
//               },
//               keyboardType: TextInputType.number,
//               textAlign: TextAlign.center,
//               inputFormatters: [
//                 LengthLimitingTextInputFormatter(1),
//                 FilteringTextInputFormatter.digitsOnly
//               ],
//               decoration: InputDecoration(
//                 hintText: "0",
//                 border: InputBorder.none,
//               ),
//             ),
//           ),
//         ),
//         Container(
//           decoration: BoxDecoration(
//               border: Border.all(color: AppColors.mainColor),
//               borderRadius: BorderRadius.circular(5)),
//           child: SizedBox(
//             width: 64,
//             height: 59,
//             child: TextFormField(
//               onSaved: (bx3) {},
//               onChanged: (value) {
//                 if (value.length == 1) {
//                   FocusScope.of(context).nextFocus();
//                 }
//               },
//               decoration:
//                   InputDecoration(hintText: "0", border: InputBorder.none),
//               keyboardType: TextInputType.number,
//               textAlign: TextAlign.center,
//               inputFormatters: [
//                 LengthLimitingTextInputFormatter(1),
//                 FilteringTextInputFormatter.digitsOnly
//               ],
//             ),
//           ),
//         ),
//         Container(
//           decoration: BoxDecoration(
//               border: Border.all(color: AppColors.mainColor),
//               borderRadius: BorderRadius.circular(5)),
//           child: SizedBox(
//             width: 64,
//             height: 59,
//             child: TextFormField(
//               onSaved: (bx4) {},
//               onChanged: (value) {
//                 if (value.length == 1) {
//                   FocusScope.of(context).nextFocus();
//                 }
//               },
//               decoration:
//                   InputDecoration(hintText: "0", border: InputBorder.none),
//               keyboardType: TextInputType.number,
//               textAlign: TextAlign.center,
//               inputFormatters: [
//                 LengthLimitingTextInputFormatter(1),
//                 FilteringTextInputFormatter.digitsOnly
//               ],
//             ),
//           ),
//         ),
//         SizedBox(height: 30)
//       ],
//     ));
//   }
// }

import 'package:fixit_partner/core/res/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OtpForm extends StatelessWidget {
  const OtpForm({super.key, required this.controllers});
  final List<TextEditingController> controllers;

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (int i = 0; i < 6; i++) // Dynamically create 6 input fields
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.mainColor),
                borderRadius: BorderRadius.circular(5),
              ),
              child: SizedBox(
                width: 44,
                height: 48,
                child: TextFormField(
                  controller: controllers[i],
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center, // Center the input text
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(1),
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  style: TextStyle(
                      fontSize:
                          22, // Adjust the font size for better visibility
                      fontWeight: FontWeight.bold,
                      color: AppColors.mainColor),
                  onChanged: (value) {
                    if (value.length == 1) {
                      if (i != 5) {
                        FocusScope.of(context).nextFocus();
                      } else {
                        FocusScope.of(context).unfocus();
                      }
                    } 
                  },
                  decoration: const InputDecoration(
                    hintText: "0",
                    hintStyle: TextStyle(color: Colors.grey), // Hint style
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero, // Remove extra padding
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
