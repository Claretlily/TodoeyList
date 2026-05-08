import 'package:flutter/material.dart';

class TaskTile extends StatelessWidget {

  final bool isChecked;
  final String taskTitle;
  final ValueChanged checkBoxCallBack;

  TaskTile({required this.taskTitle, required this.isChecked, required this.checkBoxCallBack});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        taskTitle,
        style: TextStyle(
            color: Colors.white,
            decoration: isChecked ? TextDecoration.lineThrough : null),
      ),
      trailing: Checkbox(
        side: BorderSide(color: Colors.white),
        activeColor: Colors.white,
        checkColor: Colors.teal,
        value: isChecked,
        onChanged: checkBoxCallBack,
      ),
    );
  }
}