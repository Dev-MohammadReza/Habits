import 'package:flutter/cupertino.dart';
import 'package:habits/models/habit.model.dart';
import 'package:habits/source/data.source.dart';

class Repository<T> extends ChangeNotifier implements DataSource<T> {
  final DataSource<T> localDataSource;

  Repository({required this.localDataSource});

  @override
  Future<void> deleteHabit(T item) async {
    await localDataSource.deleteHabit(item);
    notifyListeners();
  }

  @override
  Future<void> deleteAll() async {
    await localDataSource.deleteAll();
    notifyListeners();
  }

  @override
  Future<List<Habit>> getAll() async {
    return localDataSource.getAll();
  }

  @override
  Future<T?> getById(int id) async {
    return localDataSource.getById(id);
  }

  @override
  Future<T> createUrUpdata(T item) async {
    final result = await localDataSource.createUrUpdata(item);
    notifyListeners();
    return result;
  }

  @override
  Future<void> deleteByIndex(int index) async {
    await localDataSource.deleteByIndex(index);
    notifyListeners();
  }

  @override
  Future<void> updateAt(int index, T item) async {
    await localDataSource.updateAt(index, item);
    notifyListeners();
  }
}
