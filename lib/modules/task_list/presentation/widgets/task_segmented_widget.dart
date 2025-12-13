import 'package:flutter/material.dart';

enum TaskStatus { all, pending, done }

class TasksSegmentedWidget extends StatefulWidget {
  const TasksSegmentedWidget({super.key});

  @override
  State<StatefulWidget> createState() => _TasksSegmentedButtonState();
}

class _TasksSegmentedButtonState extends State<TasksSegmentedWidget> {
  TaskStatus taskView = TaskStatus.all;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: SegmentedButton<TaskStatus>(
        segments: const <ButtonSegment<TaskStatus>>[
          ButtonSegment<TaskStatus>(value: TaskStatus.all, label: Text('All')),
          ButtonSegment<TaskStatus>(
            value: TaskStatus.pending,
            label: Text('Pending'),
          ),
          ButtonSegment<TaskStatus>(
            value: TaskStatus.done,
            label: Text('Done'),
          ),
        ],
        selected: <TaskStatus>{taskView},
        onSelectionChanged: (Set<TaskStatus> newSelection) {
          setState(() {
            taskView = newSelection.first;
          });
        },
      ),
    );
  }
}
