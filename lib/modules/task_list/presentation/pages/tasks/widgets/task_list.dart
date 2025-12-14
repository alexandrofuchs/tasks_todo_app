import 'package:flutter/material.dart';
import 'package:task_todo_app/core/theme/colors/app_colors.dart';
import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/bloc/tasks_bloc.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/widgets/selected_task_actions_widget.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/widgets/task_item.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/widgets/task_segmented_widget.dart';

class TaskListWidget extends StatefulWidget {
  final TasksBloc bloc;
  final List<Task> taskList;

  const TaskListWidget({super.key, required this.taskList, required this.bloc});

  @override
  State<StatefulWidget> createState() => _TaskListWidgetState();
}

class _TaskListWidgetState extends State<TaskListWidget> {
  Set<Task> selectedTasks = {};

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        selectedTasks.isNotEmpty
            ? SelectedTaskActionsWidget(
                bloc: widget.bloc,
                selectedTasks: selectedTasks,
              )
            : Container(
                alignment: Alignment.topLeft,
                height: 100,
                color: AppColors.primaryDarkColor,
                child: Row(
                  children: [
                    Container(
                      margin: EdgeInsets.only(left: 15, right: 15),
                      decoration: BoxDecoration(
                        // color: AppColors.backgroundColor,
                      ),
                      width: 20,
                      height: 20,
                      child: Icon(
                        Icons.list_alt,
                        color: AppColors.primaryLightColor,
                      ),
                    ),
                    Text(
                      "Suas Tarefas",
                      style: TextStyle(
                        color: AppColors.secundaryColor,
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
        TasksSegmentedWidget(bloc: widget.bloc),

        Padding(
          padding: const EdgeInsets.all(15),
          child: ListView.builder(
            shrinkWrap: true,
            physics: ClampingScrollPhysics(),
            itemBuilder: (context, index) => TaskItem(
              task: widget.taskList[index],
              isSelected: selectedTasks.contains(widget.taskList[index]),
              onToggleSelection: (value) {
                if (value == null) return;

                if (!value) {
                  setState(() {
                    selectedTasks.remove(widget.taskList[index]);
                  });

                  return;
                }

                setState(() {
                  selectedTasks.add(widget.taskList[index]);
                });
              },
            ),
            itemCount: widget.taskList.length,
          ),
        ),
      ],
    );
  }
}
