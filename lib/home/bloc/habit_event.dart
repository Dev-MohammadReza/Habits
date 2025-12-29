part of 'habit_bloc.dart';

@immutable
sealed class HabitEvent {}

class HabitStarted extends HabitEvent {}

class HabitDeleteAll extends HabitEvent {}
