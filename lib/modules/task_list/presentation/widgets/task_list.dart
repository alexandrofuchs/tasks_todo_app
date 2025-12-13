import 'package:flutter/material.dart';
import 'package:task_todo_app/core/theme/colors/app_colors.dart';
import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/bloc/tasks_bloc.dart';
import 'package:task_todo_app/modules/task_list/presentation/widgets/task_action_button.dart';
import 'package:task_todo_app/modules/task_list/presentation/widgets/task_item.dart';
import 'package:task_todo_app/modules/task_list/presentation/widgets/task_segmented_widget.dart';

class TaskListWidget extends StatefulWidget {
  final TasksBloc bloc;
  final List<Task> taskList;

  const TaskListWidget({super.key, required this.taskList, required this.bloc});

  @override
  State<StatefulWidget> createState() => _TaskListWidgetState();
}

class _TaskListWidgetState extends State<TaskListWidget> {
  Set<Task> selectedTasks = {};

  Future<bool?> showActionConfirmationDialog() async =>
      await showAdaptiveDialog<bool>(
        context: context,
        useSafeArea: true,
        animationStyle: AnimationStyle(),
        builder: (context) => Container(
          width: 300,
          height: 300,
          color: AppColors.secundaryColor,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Deseja mesmo excluir a(s) tarefa(s)?"),
              TextButton(
                onPressed: () {
                  Navigator.pop(context, true);
                },
                child: Center(child: Text("Ok")),
              ),
            ],
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TasksSegmentedWidget(),
        Expanded(
          child: ListView.builder(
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
        Padding(
          padding: EdgeInsetsGeometry.only(bottom: 25),
          child: selectedTasks.isNotEmpty
              ? Row(
                  children: [
                    TaskActionButtonWidget(
                      title: "Marcar como concluída",
                      action: () {},
                    ),
                    TaskActionButtonWidget(
                      title: "Excluir",
                      action: () async {
                        final isConfirmed =
                            await showActionConfirmationDialog();

                        if (isConfirmed == true) {
                          widget.bloc.add(
                            OnRemoveTasks(selectedTasks.toList()),
                          );
                          selectedTasks.clear();
                        }
                      },
                    ),
                  ],
                )
              : SizedBox(),
        ),
      ],
    );
  }
}
