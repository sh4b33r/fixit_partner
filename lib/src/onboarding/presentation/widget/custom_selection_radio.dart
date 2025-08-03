import 'package:flutter/material.dart';

class CustomSelectionRow extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const CustomSelectionRow({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7,top: 7),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
          decoration: BoxDecoration(
            border: Border.all(color: const Color.fromARGB(255, 206, 205, 205), width: 1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                text,
                style: const TextStyle(fontSize: 16, color: Colors.black),
              ),
             isSelected?
                const Icon(
                  Icons.check_circle,
                  color: Color.fromARGB(255, 0, 180, 50),
                  size: 24,
                ):const SizedBox()
            ],
          ),
        ),
      ),
    );
  }
}
