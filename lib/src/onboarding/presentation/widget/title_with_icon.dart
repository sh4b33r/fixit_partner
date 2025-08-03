import 'package:flutter/material.dart';

class TitleWithIcon extends StatelessWidget {
  TitleWithIcon({super.key, required this.title, required this.icon});

  final String title;
  Icon icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        icon,
        const SizedBox(width: 5),
        Text(
          title,
          style: const TextStyle(color: Color(0xFF2660EA), fontSize: 14),
        ),
      ],
    );
  }
}
