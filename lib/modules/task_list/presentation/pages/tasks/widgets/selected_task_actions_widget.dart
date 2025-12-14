import 'package:flutter/material.dart';
import 'package:task_todo_app/core/theme/colors/app_colors.dart';
import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/bloc/tasks_bloc.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/widgets/task_action_button.dart';

class SelectedTaskActionsWidget extends StatelessWidget {
  final TasksBloc bloc;
  final Set<Task> selectedTasks;

  const SelectedTaskActionsWidget({
    super.key,
    required this.selectedTasks,
    required this.bloc,
  });

  @override
  Widget build(BuildContext context) {
    Future<bool?> showActionConfirmationDialog() async =>
        await showAdaptiveDialog<bool>(
          context: context,
          useSafeArea: true,
          animationStyle: AnimationStyle(),
          builder: (context) => Scaffold(
            appBar: AppBar(title: Text("Confirmação")),
            body: Container(
              color: AppColors.secundaryColor,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Deseja mesmo excluir a(s) tarefa(s) selecionada(s)?",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TaskActionButtonWidget(
                        action: () {
                          Navigator.pop(context, false);
                        },
                        title: "CANCELAR",
                      ),
                      TaskActionButtonWidget(
                        action: () {
                          Navigator.pop(context, true);
                        },
                        title: "CONFIRMAR",
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );

    return Container(
      decoration: BoxDecoration(color: AppColors.primaryDarkColor),
      padding: EdgeInsets.only(left: 5, right: 5),
      height: 100,
      margin: EdgeInsets.only(bottom: 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              '${selectedTasks.length} tarefas selecionadas',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.primaryLightColor,
              ),
            ),
          ),
          Row(
            children: [
              IconButton(
                tooltip: "Marcar como concluída(s)",
                icon: Icon(Icons.check),
                onPressed: () {
                  List<Task> modifiedTasks = [];

                  for (var element in selectedTasks) {
                    modifiedTasks.add(
                      element.copyWith(taskStatus: TaskStatus.done),
                    );
                  }

                  bloc.add(OnSetTasks(modifiedTasks));
                  selectedTasks.clear();
                },
              ),
              IconButton(
                tooltip: "Excluir",
                icon: Icon(Icons.delete),
                onPressed: () async {
                  final isConfirmed = await showActionConfirmationDialog();

                  if (isConfirmed == true) {
                    bloc.add(OnRemoveTasks(selectedTasks.toList()));
                    selectedTasks.clear();
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
