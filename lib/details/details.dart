import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:habits/models/habit.model.dart';
import 'package:habits/repo/repository.dart';
import 'package:provider/provider.dart';

class DetailsScreen extends StatefulWidget {
  final int index;

  const DetailsScreen({Key? key, required this.index}) : super(key: key);

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  void _ensureDaysLength(Habit habit) async {
    if (habit.days.length < 21) {
      final newDays = List<bool>.from(habit.days);
      newDays.addAll(List<bool>.filled(21 - newDays.length, false));
      final migrated = Habit(
        id: habit.id,
        name: habit.name,
        time: habit.time,
        reason: habit.reason,
        days: newDays,
      );

      final repo = Provider.of<Repository<Habit>>(context, listen: false);
      await repo.updateAt(widget.index, migrated);
    }
  }

  Future<void> _toggleDay(int dayIndex, Habit habit) async {
    final newDays = List<bool>.from(habit.days);
    if (dayIndex < 0 || dayIndex >= newDays.length) return;
    newDays[dayIndex] = !newDays[dayIndex];

    final updated = Habit(
      id: habit.id,
      name: habit.name,
      time: habit.time,
      reason: habit.reason,
      days: newDays,
    );

    final repo = Provider.of<Repository<Habit>>(context, listen: false);
    await repo.updateAt(widget.index, updated);
  }

  Future<void> _restartHabitConfirm() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text("title.details.1".tr()),
        content: Text("title.details.2".tr()),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, true), child: Text("title.details.3".tr())),
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text("title.details.4".tr())),
        ],
      ),
    );
    if (ok == true) {
      final repo = Provider.of<Repository<Habit>>(context, listen: false);
      final habit = await repo.getById(widget.index);
      if (habit != null) {
        final resetDays = List<bool>.filled(21, false);
        final updated = Habit(
          id: habit.id,
          name: habit.name,
          time: habit.time,
          reason: habit.reason,
          days: resetDays,
        );
        await repo.updateAt(widget.index, updated);
      }
    }
  }

  Future<void> _deleteHabitConfirm() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text("title.details.5".tr()),
        content: Text("title.details.6".tr()),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text("title.details.4".tr())),
          TextButton(onPressed: () => Navigator.pop(c, true), child: Text("title.details.7".tr())),
        ],
      ),
    );
    if (ok == true) {
      final repo = Provider.of<Repository<Habit>>(context, listen: false);
      await repo.deleteByIndex(widget.index);
      Navigator.pop(context);
    }
  }

  void _showCompletionResult(Habit habit) {
    final completed = habit.days.where((e) => e).length;
    String title;
    String message;
    Color medalColor;
    IconData medalIcon = Icons.emoji_events;

    if (completed == 21) {
      title = "title.detail.8".tr();
      message = "title.details.9".tr();
      medalColor = Colors.amber;
    } else if (completed >= 15) {
      title = "title.detail.10".tr();
      message = "title.details.11".tr();
      medalColor = Colors.grey;
    } else {
      title = "title.details.12".tr();
      message = "title.details.13".tr();
      medalColor = Colors.brown;
    }
    showDialog(
      context: context,
      builder: (c) => AlertDialog(
        title: Row(
          children: [
            Icon(medalIcon, color: medalColor),
            const SizedBox(width: 8),
            Text(title),
          ],
        ),
        content: Text(
          tr("title.detail.14", namedArgs: {"completed": completed.toString()}),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: Text("title.details.15".tr())),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Repository<Habit>>(
      builder: (context, repo, child) {
        return FutureBuilder<Habit?>(
          future: repo.getById(widget.index),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Scaffold(body: Center(child: CircularProgressIndicator()));
            }
            if (!snapshot.hasData || snapshot.data == null) {
              return Scaffold(
                appBar: AppBar(title: Text("title.details.16".tr())),
                body: Center(child: Text("title.details.17".tr())),
              );
            }

            final habit = snapshot.data!;
            if (habit.days.length < 21) {
              Future.microtask(() => _ensureDaysLength(habit));
            }

            final completedCount = habit.days.where((e) => e).length;

            return Scaffold(
              appBar: AppBar(
                leading: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(CupertinoIcons.arrow_right, size: 40, color: Colors.purple.shade900),
                ),
                title: Text(habit.name),
                centerTitle: true,
              ),
              body: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${"title.details.18".tr()}: ${habit.time}', style: const TextStyle(fontSize: 18)),
                          const SizedBox(height: 8),
                          Text('${"title.details.19".tr()} ${habit.reason.isEmpty ? "title.details.20".tr() : habit.reason}'.tr(), style: const TextStyle(fontSize: 18)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    Text('${"title.details.21".tr()} $completedCount / 21'.tr(), style: const TextStyle(fontSize: 18)),
                    const SizedBox(height: 12),

                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 21,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 7,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                        childAspectRatio: 1,
                      ),
                      itemBuilder: (context, i) {
                        final checked = i < habit.days.length ? habit.days[i] : false;
                        return GestureDetector(
                          onTap: () => _toggleDay(i, habit),
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: checked ? Colors.green : Colors.transparent,
                              border: Border.all(color: checked ? Colors.green.shade700 : Colors.grey),
                            ),
                            alignment: Alignment.center,
                            child: checked
                                ? const Icon(Icons.check, color: Colors.white)
                                : Text('${i + 1}', style: const TextStyle(fontSize: 14)),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 24),
                    Text("title.details.22".tr(), style: const TextStyle(color: Colors.grey, fontSize: 15, fontWeight: FontWeight.w200)),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
              floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
              floatingActionButton: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    margin: const EdgeInsets.only(right: 8, bottom: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(36),
                      boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6)],
                    ),
                    child: PopupMenuButton<String>(
                      onSelected: (value) async {
                        if (value == 'restart') {
                          await _restartHabitConfirm();
                        } else if (value == 'delete') {
                          await _deleteHabitConfirm();
                        }
                      },
                      itemBuilder: (context) => [
                        PopupMenuItem(value: 'restart', child: Text("title.details.23".tr())),
                        PopupMenuItem(value: 'delete', child: Text("title.details.7".tr())),
                      ],
                      icon: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Icon(Icons.more_horiz, color: Colors.black),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: FloatingActionButton.extended(
                      backgroundColor: Colors.deepPurple,
                      onPressed: () async {
                        final current = await repo.getById(widget.index);
                        if (current != null) _showCompletionResult(current);
                      },
                      label: Text("title.details.24".tr(), style: const TextStyle(color: Colors.white, fontSize: 16)),
                      icon: const Icon(Icons.emoji_events),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}