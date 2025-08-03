import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

class DocumentImageContainer extends StatelessWidget {
  const DocumentImageContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DottedBorder(
          borderType: BorderType.RRect,
          color: Colors.black,
          radius: const Radius.circular(10),
          strokeWidth: 1.5,
          dashPattern: const [3, 3],
          child: Container(
            height: 140,
            width: 165,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: const Color.fromARGB(33, 255, 191, 0)),
            child: const Center(
              child: Icon(
                Icons.camera_alt_rounded,
                size: 30,
                color: Color.fromARGB(255, 57, 10, 152),
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        const Text(
          textAlign: TextAlign.center,
          'Aadhar/PAN \n Front Side',
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
