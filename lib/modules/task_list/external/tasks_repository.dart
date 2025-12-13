import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';
import 'package:task_todo_app/modules/task_list/domain/i_repositories/i_tasks_repository.dart';

part 'tasks_adapter.dart';

class TasksRepository implements ITasksRepository {
  final SharedPreferences _sharedPreferences;

  final _storeTasksKey = "stored_tasks";

  TasksRepository(this._sharedPreferences);

  @override
  Future<List<Task>> loadTasks() async {
    final res = _sharedPreferences.getStringList(_storeTasksKey) ?? [];
    return TaskAdapter.fromList(res);
  }

  @override
  Future<void> saveTask(Task task) async {
    final list = await loadTasks();
    list.add(task);
    await _sharedPreferences.setStringList(
      _storeTasksKey,
      TaskAdapter.toStringList(list),
    );
  }
}
