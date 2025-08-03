import 'package:chat_bubbles/bubbles/bubble_special_one.dart';
import 'package:flutter/material.dart';

class SingleChat extends StatelessWidget {
  const SingleChat({super.key, required this.isSender, required this.text});
  final String text;
  final bool isSender;

  @override
  Widget build(BuildContext context) {
    return BubbleSpecialOne(
      text: text,
      isSender: isSender,
      textStyle: const TextStyle(
        fontSize: 14
      ),
      color: const Color.fromARGB(255, 226, 226, 226),
    );
  }
}
