import 'package:flutter/material.dart';
import 'package:task_todo_app/core/theme/colors/app_colors.dart';

class TaskActionButtonWidget extends StatelessWidget {
  final String title;
  final void Function() action;
  final bool isSecundary;

  const TaskActionButtonWidget({
    super.key,
    required this.title,
    required this.action,
    this.isSecundary = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: action,
      child: Container(
        margin: EdgeInsets.all(3),
        constraints: BoxConstraints(minHeight: 40, minWidth: 60),
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.primaryMidDarkColor),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(5),
            bottomLeft: Radius.circular(5),
            bottomRight: Radius.circular(5),
            topRight: Radius.circular(5),
          ),
          color: isSecundary
              ? AppColors.secundaryColor
              : AppColors.primaryBaseColor,
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: TextStyle(
            color: isSecundary
                ? AppColors.primaryBaseColor
                : AppColors.secundaryColor,
            fontWeight: isSecundary ? FontWeight.w500 : FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
