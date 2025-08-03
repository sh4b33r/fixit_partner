import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Cards extends StatelessWidget {
  final String tagline;
  const Cards({super.key,required this.tagline});

  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
      //  Icon(Icons.document_scanner, color: Colors.blue),
       Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color:  Colors.blue , // Active/Inactive color
              border: Border.all(color: Colors.blue, width: 2),
            ),),
            SizedBox(height: 4),
        Text(tagline)
      ],
    );
                    
  }
}