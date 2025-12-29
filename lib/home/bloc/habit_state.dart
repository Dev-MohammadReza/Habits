part of 'habit_bloc.dart';

@immutable
sealed class HabitState {
  get items => null;
}

final class HabitInitial extends HabitState {}

class HabitLoading extends HabitState {}

class HabitSuccess extends HabitState {
  final List<Habit> items;

  HabitSuccess({required this.items});
}

class HabitEmpty extends HabitState {
  final String emptyMessage;

  HabitEmpty({required this.emptyMessage});
}

class HabitError extends HabitState {
  final String errorMessage;

  HabitError({required this.errorMessage});
}
