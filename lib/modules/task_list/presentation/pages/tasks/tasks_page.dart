import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:task_todo_app/core/theme/colors/app_colors.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/bloc/tasks_bloc.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/widgets/add_new_task_widget.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/widgets/task_list.dart';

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
      appBar: AppBar(toolbarHeight: 30),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<TasksBloc, TasksBlocState>(
              bloc: bloc,
              builder: (context, state) => switch (state.status) {
                TasksBlocStatus.initial => SizedBox(),

                TasksBlocStatus.loaded => TaskListWidget(
                  taskList: state.filteredTaskList,
                  bloc: bloc,
                ),
                TasksBlocStatus.failed => SizedBox(),
              },
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton.extended(
        label: Text("Nova tarefa"),
        isExtended: true,
        icon: Icon(Icons.add),
        backgroundColor: AppColors.primaryDarkColor,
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
