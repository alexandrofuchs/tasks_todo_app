import 'package:flutter/material.dart';
import 'package:task_todo_app/core/theme/colors/app_colors.dart';
import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';

class TaskItem extends StatelessWidget {
  final Task task;
  final bool isSelected;
  final void Function(bool? value) onToggleSelection;

  const TaskItem({
    super.key,
    required this.task,
    required this.onToggleSelection,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5),
      margin: EdgeInsets.all(5),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBaseColor,
            blurRadius: 1,
            spreadRadius: 1,

            offset: Offset(0, 1),
          ),
        ],
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          bottomRight: Radius.circular(15),
        ),
        gradient: LinearGradient(
          begin: AlignmentGeometry.topLeft,
          stops: [.4, .7],
          colors: [AppColors.secundaryColor, AppColors.secundaryColor],
        ),
      ),
      child: Row(
        children: [
          Checkbox(value: isSelected, onChanged: onToggleSelection),
          Text(
            task.title,
            style: TextStyle(
              color: AppColors.primaryDarkColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
