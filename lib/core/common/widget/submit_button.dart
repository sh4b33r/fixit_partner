import 'package:flutter/material.dart';

class SubmitButton extends StatelessWidget {
  SubmitButton(
      {super.key,
      required this.text,
      this.icon,
      this.onPressed,
      this.height,
      this.width,
      this.elips = 24});

  final String text;
  Icon? icon;
  final VoidCallback? onPressed;
  double elips;
  double? height;
  double? width;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed ?? () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF2660EA),
        minimumSize: Size(width ?? double.infinity, height ?? 40),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(elips),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: const TextStyle(color: Colors.white),
          ),
          icon != null
              ? const SizedBox(
                  width: 5,
                )
              : const SizedBox(),
          icon != null ? icon! : const SizedBox()
        ],
      ),
    );
  }
}
