import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_todo_app/core/theme/colors/app_colors.dart';
import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/bloc/tasks_bloc.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/widgets/task_action_button.dart';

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
      height: 300,
      padding: EdgeInsets.only(bottom: 30, left: 15, right: 15, top: 15),
      decoration: BoxDecoration(
        color: AppColors.secundaryColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Nova tarefa',
              style: TextStyle(
                color: AppColors.primaryDarkColor,
                fontSize: 23,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: AppColors.backgroundColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: TextField(
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    width: 2,
                    color: AppColors.primaryLightColor,
                  ),
                ),
                hintText: 'Digite o nome da tarefa',
                hintStyle: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryLightColor,
                ),
                border: InputBorder.none,
              ),
              controller: _taskNameController,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextButton(
                    style: ButtonStyle(
                      side: WidgetStatePropertyAll(
                        BorderSide(color: AppColors.primaryBaseColor),
                      ),
                    ),
                    child: Text(
                      'Cancelar',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    onPressed: () {
                      widget.bloc.add(
                        OnSaveTasks([Task(_taskNameController.text)]),
                      );
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: FilledButton(
                    child: Text(
                      'Salvar',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    onPressed: () {
                      widget.bloc.add(
                        OnSaveTasks([Task(_taskNameController.text)]),
                      );
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
