import 'package:flutter/material.dart';

class UploadImageButton extends StatelessWidget {
  const UploadImageButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      child: Text('Upload'),
      style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
              side: BorderSide(color: Color(0xFF2660EA)),
              borderRadius: BorderRadius.circular(10))),
    );
  }
}
