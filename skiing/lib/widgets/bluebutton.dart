import 'package:flutter/material.dart';
import 'package:skiing/constants/colors.dart';

class BlueButton extends StatelessWidget{
  final String text;
  final VoidCallback onTap;
  const BlueButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      height: 60,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.lightblue,
          shape: RoundedRectangleBorder(),
          padding: EdgeInsets.zero,
          elevation: 0
        ),
        onPressed: onTap,
        child: Text(text, style: TextStyle(
            color: AppColors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18
          ),),
      ),
    );
  }
}