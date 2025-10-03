import 'package:flutter/material.dart';
import 'package:skiing/constants/colors.dart';

Future buildGameoverDialog(BuildContext context, String name, int coins, int duration) async {
  return showDialog(
    barrierDismissible: true,
    context: context, 
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(),
        backgroundColor: AppColors.white,
        title: Text('Game Over', style: TextStyle(
          color: AppColors.black,
          fontWeight: FontWeight.bold,
          fontSize: 18
        ),),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Player name: $name', style: TextStyle(
              color: AppColors.black,
              fontWeight: FontWeight.bold,
              fontSize: 16
            ),),
            SizedBox(height: 10,),
            Row(
              children: [
                Image.asset('assets/images/coin.png', width: 25,),
                SizedBox(width: 10,),
                Text('$coins', style: TextStyle(
                  color: AppColors.gold,
                  fontWeight: FontWeight.bold,
                  fontSize: 16
                ),),
              ],
            ),
            SizedBox(height: 10,),
            Text('time: $duration s', style: TextStyle(
              color: AppColors.black,
              fontWeight: FontWeight.bold,
              fontSize: 16
            ),),
          ],
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero
            ),
            onPressed: (){},
            child: Text('Restart', style: TextStyle(
              color: AppColors.black,
              fontWeight: FontWeight.bold,
              fontSize: 16
            ),),
          ),
          TextButton(
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero
            ),
            onPressed: (){},
            child: Text('Go To Rankings', style: TextStyle(
              color: AppColors.black,
              fontWeight: FontWeight.bold,
              fontSize: 16
            ),),
          )
        ],
      );
    },
  );
}