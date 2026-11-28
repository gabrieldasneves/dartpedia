import 'package:flutter/material.dart';
import 'package:tasks/features/settings/presentation/settings_page.dart';
import 'package:tasks/features/tasks/data/task_repository.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  final _repository = TaskRepository();
  final _titleController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _repository.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
            },
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: _repository,
        builder: (context, _) {
          return Column(
            children: [
              Row(
                children: [
                  Expanded(child: TextField(controller: _titleController)),
                  IconButton(
                    onPressed: () {
                      _repository.add(_titleController.text);
                      _titleController.clear();
                    },
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
              Expanded(
                child: ListView(
                  children: [
                    for (final task in _repository.tasks)
                      ListTile(
                        leading: Checkbox(
                          value: task.isDone,
                          onChanged: (_) => _repository.toggle(task.id),
                        ),
                        title: Text(task.title),
                        trailing: IconButton(
                          onPressed: () => _repository.delete(task.id),
                          icon: const Icon(Icons.delete),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
