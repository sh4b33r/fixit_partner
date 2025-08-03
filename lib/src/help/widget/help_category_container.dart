import 'package:flutter/material.dart';

class HelpCategoryContainer extends StatelessWidget {
  HelpCategoryContainer(
      {super.key, this.icon, required this.text, this.imagepath,required this.onTap});
  final String text;
  GestureTapCallback onTap;
  Icon? icon;

  String? imagepath;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.symmetric(vertical: 5),
        height: 60,
        decoration: BoxDecoration(
            color: const Color.fromARGB(255, 230, 230, 228),
            borderRadius: BorderRadius.circular(5)),
        child: Row(
          children: [
            imagepath == null ? icon! : Image.asset(imagepath!),
            const SizedBox(width: 10),
            Text(
              text,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            )
          ],
        ),
      ),
    );
  }
}
