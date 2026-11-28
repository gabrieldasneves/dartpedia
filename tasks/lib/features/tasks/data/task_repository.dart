import 'package:flutter/material.dart';
import 'package:tasks/features/tasks/tasks.dart';

class TaskRepository extends ChangeNotifier {
  final List<Task> _tasks = [
    const Task(id: '1', title: 'Buy milk'),
    const Task(id: '2', title: 'Walk the dog', isDone: true),
  ];

  List<Task> get tasks => List.unmodifiable(_tasks);

  void add(String title) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;
    _tasks.add(
      Task(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: trimmed,
      ),
    );
    notifyListeners();
  }

  void toggle(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index == -1) return;
    final task = _tasks[index];
    _tasks[index] = task.copyWith(isDone: !task.isDone);
    notifyListeners();
  }

  void delete(String id) {
    _tasks.removeWhere((task) => task.id == id);
    notifyListeners();
  }
}
