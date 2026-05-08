import 'package:flutter/material.dart';

class AddTaskScreen extends StatefulWidget {
  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
  final Function(String) addTaskCallBack;

  AddTaskScreen({required this.addTaskCallBack});
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  String newTaskTitle = '';
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(40),
          topLeft: Radius.circular(40),
        ),
      ),
      child: Column(
        children: [
          Text(
            'Add Task',
            style: TextStyle(
                fontSize: 30, fontWeight: FontWeight.w700, color: Colors.teal),
          ),
          TextField(
            autofocus: true,
            onChanged: (value){
              newTaskTitle = value;
            },
            decoration: InputDecoration(
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.teal, width: 2),
              ),
              constraints: BoxConstraints(
                maxWidth: 300,
              ),
            ),
          ),
          SizedBox(
            height: 40,
          ),
          TextButton(
            onPressed: () {
              widget.addTaskCallBack(newTaskTitle);
              Navigator.pop(context);
            },
            style: ButtonStyle(
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              minimumSize: WidgetStatePropertyAll(Size(300, 50)),
              backgroundColor: WidgetStatePropertyAll(Colors.teal),
            ),
            child: Text(
              'Add',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }
}
