import 'package:flutter/material.dart';
import 'package:skiing/constants/colors.dart';
import 'package:skiing/helpers/gameover_helper.dart';
import 'package:skiing/screens/settings.dart';

class GameScreen extends StatefulWidget{
  final String name;
  const GameScreen({super.key, required this.name});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin{
  late AnimationController animationController;
  double skiPosition = 90;
  int coins = 10;
  int seconds = 0;
  bool isPaused = false;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      value: 100,
      duration: Duration(milliseconds: 200),
      reverseDuration: Duration(milliseconds: 200),
      vsync: this
    )..addListener((){
      setState(() {
        skiPosition = 90 + animationController.value;
      });
    });
  }

  void jumpAnimation(){
    setState(() {
      skiPosition = 400;
    });
    Future.delayed(Duration(milliseconds: 200), (){
      setState(() {
        skiPosition = 90;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        toolbarHeight: 150,
        flexibleSpace: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: (){
                  setState(() {
                    isPaused = !isPaused;
                  });
                },
                icon: Image.asset('assets/icons/${isPaused ? 'play' : 'pause'}.png', width: 30,),
              ),
              Column(
                children: [
                  Text(widget.name, style: TextStyle(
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
                      ),)
                    ],
                  )
                ],
              )
            ],
          ),
        ),
        actions: [
          
        ],
      ),
      body: GestureDetector(
        onTap: () {
          if(!isPaused){
            jumpAnimation();
          }
          else{
            buildGameoverDialog(context, widget.name, coins, seconds);
          }
        },
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset('assets/images/bg.jpg', fit: BoxFit.cover,),
            ),
            Positioned(
              left: -50,
              bottom: 60,
              child: Image.asset('assets/images/trees.png', width: MediaQuery.sizeOf(context).width + 100, height: 300, fit: BoxFit.cover,),
            ),
            Positioned(
              left: -20,
              bottom: -30,
              child: Transform.rotate(
                angle: 0.12,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                  ),
                  width: MediaQuery.sizeOf(context).width + 100,
                  height: 120,
                ),
              ),
            ),
            Positioned(
              bottom: 90,
              left: 0,
              right: 0,
              child: AnimatedContainer(
                duration: Duration(milliseconds: 200),
                curve: Curves.bounceInOut,
                height: skiPosition,
                child: Center(
                  child: Transform.rotate(
                    angle: 0.12,
                    child: ShaderMask(
                      shaderCallback: (bounds) {
                        return LinearGradient(
                          colors: [
                            AppColors.colors[valueColor.toInt()] ?? Colors.red,
                            AppColors.colors[valueColor.toInt()] ?? Colors.blue
                          ]
                        ).createShader(bounds);
                      },
                      child: Image.asset('assets/images/skiing_person.png', width: 120,)
                    )
                  )
                ),
              ),
            ),
            if(isPaused)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.black.withAlpha(100)
                ),
                child: Center(
                  child: Text('Game suspended...', style: TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20
                  ),),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}