import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:skiing/models/score/score.dart';
import 'package:skiing/screens/home.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ScoreAdapter());
  await Hive.openBox<Score>('scores');
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    )
  );
}