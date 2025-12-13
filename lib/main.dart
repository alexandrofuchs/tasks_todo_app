import 'package:flutter/material.dart';
import 'package:task_todo_app/core/theme/app_theme.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/tasks_page.dart';
import 'package:task_todo_app/modules/task_list/task_module.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Future.wait([TasksModule.init()]);

  runApp(const AppEntry());
}

class AppEntry extends StatelessWidget {
  const AppEntry({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tasks ToDo App',
      theme: AppTheme.light(),
      home: TasksPage(),
    );
  }
}
