import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';
import 'package:task_todo_app/modules/task_list/presentation/tasks_bloc.dart';
import 'package:task_todo_app/modules/task_list/presentation/widgets/task_list.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<StatefulWidget> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  final bloc = TasksBloc(
    saveTaskUsecase: GetIt.instance(),
    loadTasksUsecase: GetIt.instance(),
  );

  final TextEditingController _editingController = TextEditingController();

  @override
  void initState() {
    bloc.add(OnLoadTasks());
    super.initState();
  }

  @override
  void dispose() {
    bloc.close();
    _editingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlocBuilder<TasksBloc, TasksBlocState>(
          bloc: bloc,
          builder: (context, state) => switch (state.status) {
            TasksBlocStatus.initial => SizedBox(),
            TasksBlocStatus.loaded => TaskList(),
            TasksBlocStatus.failed => SizedBox(),
          },
        ),
        Row(
          children: [
            TextField(decoration: InputDecoration(label: Text("nova task"))),
            TextButton(
              child: (Text('add')),
              onPressed: () {
                bloc.add(OnSaveTask(Task(_editingController.text)));
              },
            ),
          ],
        ),
      ],
    );
  }
}
