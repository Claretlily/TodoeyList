import 'package:flutter/material.dart';
import 'tasks.dart';
import 'dart:collection';

class TaskData extends ChangeNotifier{
  List<Tasks> _tasks = [
    Tasks(name: 'Finish the course'),
    Tasks(name: 'Go Shower'),
    Tasks(name: 'Sleep Time'),
  ];
  int get taskCount {
    return _tasks.length;
  }
  UnmodifiableListView <Tasks> get tasks{
    return UnmodifiableListView(_tasks);
  }
  void addTask(String taskTitle){
    _tasks.add(Tasks(name: taskTitle));
    notifyListeners();
  }
  void toggleTask(int index){
    _tasks[index].toggleDone();
    notifyListeners();
  }
  void deleteTask(int index){
    _tasks.removeAt(index);
    notifyListeners();
  }
}