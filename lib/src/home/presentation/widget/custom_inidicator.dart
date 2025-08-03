// import 'package:fixit_partner/src/home/presentation/widget/cards.dart';
// import 'package:flutter/material.dart';

// class CustomStepIndicator extends StatelessWidget {
//   final int currentStep; 
//   final int totalSteps; 

//   const CustomStepIndicator({
//     Key? key,
//     required this.currentStep,
//     required this.totalSteps,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final List<String> indications = ["Document", "Profile", "Training"];
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: List.generate(totalSteps * 2 - 1, (index) {
//         if (index.isEven) {
//           final stepIndex = index ~/ 2 + 1;

//           return Column(
//             children: [
//               Container(
//                 width: 20,
//                 height: 20,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: Colors.blue,
//                   border: Border.all(color: Colors.blue, width: 2),
//                 ),
//                 child: Center(
//                   child: Text(
//                     stepIndex.toString(),
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 12,
//                     ),
//                   ),
//                 ),
//               ),
//               Text("${indications[stepIndex - 1]}")
//             ],
//           );
//         } else {
//           final isLineActive = (index ~/ 2 + 1) < currentStep;
//           return Expanded(
//             child: Container(height: 2, color: Colors.blue),
//           );
//         }
//       }),
//     );
//   }
// }
