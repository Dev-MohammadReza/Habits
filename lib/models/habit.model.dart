
import 'package:hive/hive.dart';
part 'habit.model.g.dart';

@HiveType(typeId: 0)
class Habit extends HiveObject{
  @HiveField(0)
  int? id;
  @HiveField(1)
  String name;
  @HiveField(2)
  String time;
  @HiveField(3)
  String reason;
  @HiveField(4)
  List<bool> days;

  Habit({
     this.id,
    required this.name,
    required this.time,
    required this.reason,
    required this.days,

});
}
