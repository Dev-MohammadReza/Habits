import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:habits/add_habit/add_habit.dart';
import 'package:habits/details/details.dart';
import 'package:habits/home/bloc/habit_bloc.dart';
import 'package:habits/models/habit.model.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';

import '../repo/repository.dart';

class HomeScreen extends StatelessWidget {
  final Box<Habit> box = Hive.box<Habit>('habitname');
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text("title.appBar.home".tr(), style: TextStyle(fontSize: 30)),
        ),
      ),
      body: BlocProvider<HabitBloc>(
        create: (context) => HabitBloc(context.read<Repository<Habit>>()),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            IconButton(
              color: Colors.purple.shade900,
              onPressed: () async {
              box.clear();
              },
              icon: Row(
                children: [
                  Text(
                    "title.iconbottom".tr(),
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(width: 5),
                  Icon(CupertinoIcons.delete, color: Colors.purple.shade900),
                ],
              ),
            ),
            Expanded(
              child: BlocBuilder<HabitBloc, HabitState>(
                builder: (context, state) {
                  context.read<HabitBloc>().add(HabitStarted());
                  if (state is HabitSuccess) {
                    return ListHabits(habits: state.items);
                  } else if (state is HabitEmpty) {
                    return Center(child: Text(state.emptyMessage,style: TextStyle(fontSize: 20),));
                  } else if (state is HabitLoading || state is HabitInitial) {
                    return Center(child: CircularProgressIndicator());
                  } else if (state is HabitError) {
                    return Center(child: Text(state.errorMessage));
                  }else{
                    return Center(child: Text('State no valid'),);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ListHabits extends StatelessWidget {
  final List<Habit> habits;

  const ListHabits({super.key, required this.habits});

  @override
  Widget build(BuildContext context) {
    if (habits.isEmpty) {
      return Center(
        child: Text("title.empty".tr(), style: TextStyle(fontSize: 20)),
      );
    }
    return ListView.builder(
      padding: EdgeInsets.only(bottom: 20),
      itemCount: habits.length,
      itemBuilder: (context, index) {
        final habit = habits[index];
        return Container(
          margin: EdgeInsets.only(right: 20, left: 20, bottom: 10, top: 10),
          height: 50,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.purple.shade900),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              PopupMenuButton<String>(
                icon: Icon(Icons.more_vert_outlined, color: Colors.black),
                onSelected: (value) {
                  if (value == 'Details') {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => DetailsScreen(index: index),
                      ),
                    );
                  } else if (value == 'Edit') {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => AddHabitsScreen(habit: habit),
                      ),
                    );
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 'Details',
                    child: Text(
                      "child.icon2".tr(),
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'Edit',
                    child: Text(
                      "child.icon".tr(),
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
              Text(
                habit.name,
                style: TextStyle(
                  fontSize: 21,
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
