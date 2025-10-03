import 'package:flutter/material.dart';
import 'package:skiing/constants/colors.dart';
import 'package:skiing/widgets/bluebutton.dart';

Future buildInvalidBox(BuildContext context) async {
  return AlertDialog(
    title: Text('Invalid', style: TextStyle(
      color: AppColors.black,
      fontWeight: FontWeight.bold,
      fontSize: 18
    ),),
    actions: [
      BlueButton(
        text: 'OK', 
        onTap: () => Navigator.of(context).pop()
      )
    ],
  );
}