import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:skiing/constants/colors.dart';
import 'package:skiing/models/score/score.dart';

class RankingsScreen extends StatefulWidget{
  const RankingsScreen({super.key});

  @override
  State<RankingsScreen> createState() => _RankingsScreenState();
}

class _RankingsScreenState extends State<RankingsScreen> {
  List? scores;

  @override
  void initState() {
    super.initState();
    getScores();
  }

  void getScores(){
    final findscores = Hive.box<Score>('scores');
    final List data = findscores.values.toList();
    setState(() {
      scores = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: TextButton(
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero
          ),
          onPressed: () => Navigator.of(context).pop(),
          child: Text('back', style: TextStyle(
            color: AppColors.black
          ),),
        ),
        title: Text('Rankings', style: TextStyle(
          color: AppColors.black,
          fontWeight: FontWeight.bold,
          fontSize: 25
        ),),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('ranking', style: TextStyle(
                  color: AppColors.black,
                  fontWeight: FontWeight.bold
                ),),
                Text('player name', style: TextStyle(
                  color: AppColors.black,
                  fontWeight: FontWeight.bold
                ),),
                Text('coin', style: TextStyle(
                  color: AppColors.black,
                  fontWeight: FontWeight.bold
                ),),
                Text('duration', style: TextStyle(
                  color: AppColors.black,
                  fontWeight: FontWeight.bold
                ),)
              ],
            ),
            Column(
              children: scores != null && scores!.isNotEmpty ? List.generate(scores!.length, (index) {
                final item = scores![index];
                return Row(
                  children: [
                    Text('1', style: TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.bold
                    ),),
                    Text('player name', style: TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.bold
                    ),),
                    Text('1', style: TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.bold
                    ),),
                    Text('10s', style: TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.bold
                    ),)
                  ],
                );
              },) : [
                SizedBox(
                  height: MediaQuery.sizeOf(context).height - 200,
                  child: Center(
                    child: Text('No Rankings', style: TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 20
                    ),),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}