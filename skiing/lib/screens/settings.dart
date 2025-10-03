import 'package:flutter/material.dart';
import 'package:skiing/constants/colors.dart';
import 'package:skiing/screens/home.dart';
import 'package:skiing/widgets/bluebutton.dart';

double valueColor = 0;

class SettingsScreen extends StatefulWidget{
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ShaderMask(
              shaderCallback: (bounds) {
                return LinearGradient(
                  colors: [
                    AppColors.colors[valueColor.toInt()] ?? Colors.red,
                    AppColors.colors[valueColor.toInt()] ?? Colors.blue
                  ]
                ).createShader(bounds);
              },
              child: Image.asset('assets/images/skiing_person.png', height: 150,),
            ),
            SizedBox(height: 20,),
            SliderTheme(
              data: SliderThemeData(
                thumbColor: AppColors.white,
                activeTrackColor: AppColors.lightblue
              ), 
              child: Slider(
                value: valueColor, 
                min: 0,
                max: 6,
                onChanged: (value){
                  setState(() {
                    valueColor = value;
                  });
                }
              )
            ),
            SizedBox(height: 20,),
            BlueButton(
              text: 'Done', 
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen(),)
              )
            )
          ],
        ),
      ),
    );
  }
}