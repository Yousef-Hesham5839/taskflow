import 'package:flutter/material.dart';

import '../models/task.dart';
import '../services/task_storage.dart';

class TaskController extends ChangeNotifier {
  final List<Task> tasks = [];

  Future<void> loadTasks() async {
    tasks
      ..clear()
      ..addAll(await TaskStorage.load());

    notifyListeners();
  }

  Future<void> addTask(String title) async {
    tasks.add(Task(title: title));
    await TaskStorage.save(tasks);
    notifyListeners();
  }

  Future<void> toggleTask(int index) async {
    tasks[index].isDone = !tasks[index].isDone;
    await TaskStorage.save(tasks);
    notifyListeners();
  }

  Future<void> deleteTask(int index) async {
    tasks.removeAt(index);
    await TaskStorage.save(tasks);
    notifyListeners();
  }


  Future<void> saveTasks() async {
    await TaskStorage.save(tasks);
  }
}
