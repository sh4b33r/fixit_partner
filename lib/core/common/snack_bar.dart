import 'package:flutter/material.dart';

 appSnackBar({
  required String message,
  required bool error,
  required BuildContext context
}) {

  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(message),
    backgroundColor: error? Colors.red:Colors.green,
    
  ));
   
}
