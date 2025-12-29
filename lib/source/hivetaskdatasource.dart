import 'package:habits/source/data.source.dart';
import 'package:hive/hive.dart';
import '../models/habit.model.dart';

class HaivTaskDataSource implements DataSource<Habit> {
  final Box<Habit> box;

  HaivTaskDataSource({required this.box});

  @override
  Future<void> deleteHabit(Habit item) {
    return item.delete();
  }

  @override
  Future<void> deleteAll() {
    return box.clear();
  }

  @override
  Future<List<Habit>> getAll() async {
    return box.values.toList();
  }

  @override
  Future<Habit?> getById(int id) async {
    return box.getAt(id);
  }

  @override
  Future<Habit> createUrUpdata(Habit item) async {
    if (item.isInBox) {
      await item.save();
    } else {
      await box.add(item);
    }
    return item;
  }

  @override
  Future<void> deleteByIndex(int index) async {
    await box.deleteAt(index);
  }

  @override
  Future<void> updateAt(int index, Habit item) async {
    await box.putAt(index, item);
  }
}