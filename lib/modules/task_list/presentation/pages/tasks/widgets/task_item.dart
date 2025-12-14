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
            color: AppColors.primaryDarkColor,
            blurRadius: 3,
            spreadRadius: 0,

            offset: Offset(0, 0),
          ),
        ],
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(1),
          topRight: Radius.circular(5),
          bottomLeft: Radius.circular(5),
          bottomRight: Radius.circular(1),
        ),
        color: AppColors.backgroundColor,
      ),
      child: Row(
        children: [
          Checkbox(value: isSelected, onChanged: onToggleSelection),
          Text(
            task.title,
            style: TextStyle(
              color: AppColors.primaryDarkColor,
              fontWeight: FontWeight.w500,
              decoration: task.taskStatus.isPending
                  ? TextDecoration.none
                  : TextDecoration.lineThrough,
              decorationThickness: 2,
            ),
          ),
        ],
      ),
    );
  }
}
