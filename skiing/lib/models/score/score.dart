import 'package:hive/hive.dart';

part 'score.g.dart';

@HiveType(typeId: 0)

class Score extends HiveObject{
  @HiveField(0)
  String id;
  @HiveField(1)
  String name;
  @HiveField(2)
  int coins;
  @HiveField(3)
  int duration;

  Score({
    required this.id,
    required this.name,
    required this.coins,
    required this.duration
  });
}