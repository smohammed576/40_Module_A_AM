import 'package:flutter/material.dart';
import 'package:skiing/constants/colors.dart';
import 'package:skiing/helpers/invalid_helper.dart';
import 'package:skiing/screens/game.dart';
import 'package:skiing/screens/rankings.dart';
import 'package:skiing/screens/settings.dart';
import 'package:skiing/widgets/bluebutton.dart';

class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/images/bg.jpg', color: AppColors.white.withAlpha(100), colorBlendMode: BlendMode.hardLight, fit: BoxFit.cover),
          ),
          Container(
            width: MediaQuery.sizeOf(context).width,
            padding: EdgeInsets.all(40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text('Go Skiing', style: TextStyle(
                  color: AppColors.black,
                  fontWeight: FontWeight.w800,
                  fontSize: 35
                ),),
                SizedBox(height: 10,),
                SizedBox(
                  width: MediaQuery.sizeOf(context).width,
                  child: TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderSide: BorderSide(width: 2)),
                      focusedBorder: OutlineInputBorder(borderSide: BorderSide(width: 2)),
                      hintText: 'Player name',
                      hintStyle: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 18
                      )
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                BlueButton(
                  text: 'Start Game', 
                  onTap: (){
                    if(nameController.text.isEmpty){
                      buildInvalidBox(context);
                    }
                    else{
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => GameScreen(name: nameController.text,))
                      );
                    }
                  }
                ),
                SizedBox(height: 10,),
                BlueButton(
                  text: 'Rankings', 
                  onTap: (){
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => RankingsScreen())
                      );
                  }
                ),
                SizedBox(height: 10,),
                BlueButton(
                  text: 'Setting', 
                  onTap: (){
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SettingsScreen())
                      );
                  }
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}