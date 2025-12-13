import 'package:flutter/material.dart';
import 'package:task_todo_app/modules/task_list/presentation/tasks_page.dart';
import 'package:task_todo_app/modules/task_list/task_module.dart';

void main() {
  Future.wait([TasksModule.init()]);

  runApp(const AppEntry());
}

class AppEntry extends StatelessWidget {
  const AppEntry({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tasks ToDo App',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: TasksPage(),
    );
  }
}
