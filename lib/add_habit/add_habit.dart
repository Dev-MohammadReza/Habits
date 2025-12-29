import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:habits/models/habit.model.dart';
import 'package:habits/repo/repository.dart';
import 'package:provider/provider.dart';

class AddHabitsScreen extends StatefulWidget {
  final Habit? habit;

  AddHabitsScreen({super.key, this.habit});

  @override
  State<AddHabitsScreen> createState() => _AddHabitsScreenState();
}

class _AddHabitsScreenState extends State<AddHabitsScreen> {
  final TextEditingController _habitcontroller = TextEditingController();
  final TextEditingController _timecontroller = TextEditingController();
  final TextEditingController _reasoncontroller = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.habit != null) {
      _habitcontroller.text = widget.habit!.name;
      _timecontroller.text = widget.habit!.time;
      _reasoncontroller.text = widget.habit!.reason;
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      final formattedTime =
          "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}";
      setState(() {
        _timecontroller.text = formattedTime;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Padding(
        padding: widget.habit == null
            ? EdgeInsets.only()
            : EdgeInsets.only(bottom: 20),
        child: FloatingActionButton.extended(
          backgroundColor: Colors.purple.shade900,
          onPressed: () async {
            if (_habitcontroller.text.isEmpty ||
                _timecontroller.text.isEmpty ||
                _reasoncontroller.text.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: Colors.purple.shade900,
                  content: Text(
                    "scafoldmasenger".tr(),
                    style: TextStyle(fontSize: 22, color: Colors.white),
                  ),
                  duration: Duration(seconds: 3),
                ),
              );
            } else {
              if (widget.habit != null) {
                widget.habit!.name = _habitcontroller.text;
                widget.habit!.time = _timecontroller.text;
                widget.habit!.reason = _reasoncontroller.text;
                final repository = Provider.of<Repository<Habit>>(
                  context,
                  listen: false,
                );
                await repository.createUrUpdata(widget.habit!);
              } else {
                final newhabit = Habit(
                  id: DateTime.now().millisecondsSinceEpoch,
                  name: _habitcontroller.text,
                  time: _timecontroller.text,
                  reason: _reasoncontroller.text,
                  days: <bool>[],
                );
                final repository = Provider.of<Repository<Habit>>(
                  context,
                  listen: false,
                );
                await repository.createUrUpdata(newhabit);
              }
              Navigator.pop(context);
            }
          },
          label: Text(
            "label.floating".tr(),
            style: TextStyle(fontSize: 19, color: Colors.white),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            CupertinoIcons.arrow_right,
            size: 40,
            color: Colors.purple.shade900,
          ),
        ),
        title: Center(
          child: Text(
            "title.appbar.addhabit".tr(),
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(right: 20, left: 20, top: 100),
        child: Column(
          children: [
            TextField(
              controller: _habitcontroller,
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              decoration: InputDecoration(
                label: Text(
                  "label.textfild.1".tr(),
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                ),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _timecontroller,
              readOnly: true,
              onTap: () => _selectTime(context),
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              decoration: InputDecoration(
                label: Text(
                  "label.textfild.2".tr(),
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w500),
                ),
                suffixIcon: Icon(
                  Icons.access_time,
                  color: Colors.purple.shade900,
                ),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _reasoncontroller,
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              decoration: InputDecoration(
                label: Text(
                  "label.textfild.3".tr(),
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
