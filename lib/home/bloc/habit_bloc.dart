import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:habits/models/habit.model.dart';
import 'package:habits/repo/repository.dart';
import 'package:meta/meta.dart';

part 'habit_event.dart';
part 'habit_state.dart';

class HabitBloc extends Bloc<HabitEvent, HabitState> {
  final Repository repository;
  HabitBloc(this.repository) : super(HabitInitial()) {
    on<HabitEvent>((event, emit) async {
      emit(HabitInitial());
      if (event is HabitStarted) {
        emit(HabitLoading());
        final List<Habit> items = await repository.getAll();
        if (items.isEmpty) {
          emit(HabitEmpty(emptyMessage: "title.empty".tr()));
        } else if (items.isNotEmpty) {
          emit(HabitSuccess(items: items));
        } else {
          emit(HabitError(errorMessage: "title.bloc error".tr()));
        }
      }else if(event is HabitDeleteAll){
       await repository.deleteAll();
       emit(HabitEmpty(emptyMessage: "title.empty".tr()));
      }
    });
  }
}
