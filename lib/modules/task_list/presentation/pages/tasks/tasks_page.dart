import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/bloc/tasks_bloc.dart';
import 'package:task_todo_app/modules/task_list/presentation/widgets/add_new_task_widget.dart';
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
    return Scaffold(
      appBar: AppBar(title: Text("Suas Tarefas")),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Expanded(
              child: BlocBuilder<TasksBloc, TasksBlocState>(
                bloc: bloc,
                builder: (context, state) => switch (state.status) {
                  TasksBlocStatus.initial => SizedBox(),

                  TasksBlocStatus.loaded => TaskListWidget(
                    taskList: state.taskList,
                    bloc: bloc,
                  ),
                  TasksBlocStatus.failed => SizedBox(),
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        isExtended: true,
        child: Icon(Icons.add),
        onPressed: () {
          showModalBottomSheet<void>(
            context: context,
            builder: (BuildContext context) {
              return SetTaskWidget(bloc: bloc);
            },
          );
        },
      ),
    );
  }
}
