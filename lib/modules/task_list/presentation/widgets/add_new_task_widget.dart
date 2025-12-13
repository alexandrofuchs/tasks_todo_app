import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_todo_app/core/theme/colors/app_colors.dart';
import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/bloc/tasks_bloc.dart';
import 'package:task_todo_app/modules/task_list/presentation/widgets/task_action_button.dart';

class SetTaskWidget extends StatefulWidget {
  final Bloc bloc;

  final Task? task;

  const SetTaskWidget({super.key, this.task, required this.bloc});

  @override
  State<StatefulWidget> createState() => _SetTaskWidgetState();
}

class _SetTaskWidgetState extends State<SetTaskWidget> {
  late TextEditingController _taskNameController;

  @override
  void initState() {
    _taskNameController = TextEditingController.fromValue(
      TextEditingValue(text: widget.task?.title ?? ""),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            TextField(controller: _taskNameController),
            TaskActionButtonWidget(
              title: 'Salvar',
              action: () {
                widget.bloc.add(OnSaveTask(Task(_taskNameController.text)));
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
