import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/bloc/tasks_bloc.dart';

enum TaskStatus { all, pending, done }

class TasksSegmentedWidget extends StatelessWidget {
  final TasksBloc bloc;
  const TasksSegmentedWidget({super.key, required this.bloc});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: BlocBuilder<TasksBloc, TasksBlocState>(
        bloc: bloc,
        builder: (context, state) => SegmentedButton<TaskFilter>(
          segments: const <ButtonSegment<TaskFilter>>[
            ButtonSegment<TaskFilter>(
              value: TaskFilter.all,
              label: Text('All'),
            ),
            ButtonSegment<TaskFilter>(
              value: TaskFilter.pending,
              label: Text('Pending'),
            ),
            ButtonSegment<TaskFilter>(
              value: TaskFilter.done,
              label: Text('Done'),
            ),
          ],
          selected: <TaskFilter>{state.taskFilter},
          onSelectionChanged: (Set<TaskFilter> newSelection) {
            bloc.add(OnFilterTasks(filter: newSelection.first));
          },
        ),
      ),
    );
  }
}
