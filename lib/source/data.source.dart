import 'package:habits/models/habit.model.dart';

abstract class DataSource<T> {
  Future<T> createUrUpdata(T item);
  Future<List<Habit>> getAll();
  Future<T?> getById(int id);
  Future<void> deleteHabit(T item);
  Future<void> deleteAll();
  Future<void> deleteByIndex(int index);
  Future<void> updateAt(int index, T item);
}
