import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';

abstract class ITasksRepository {
  Future<void> saveTask(Task task);

  Future<List<Task>> loadTasks();
}
