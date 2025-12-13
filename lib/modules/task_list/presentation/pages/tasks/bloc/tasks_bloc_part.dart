part of 'tasks_bloc.dart';

abstract class TasksBlocEvent extends Equatable {}

class OnSaveTask extends TasksBlocEvent {
  final Task newTask;

  OnSaveTask(this.newTask);

  @override
  List<Object?> get props => [newTask];
}

class OnRemoveTasks extends TasksBlocEvent {
  final List<Task> tasksToRemove;

  OnRemoveTasks(this.tasksToRemove);

  @override
  List<Object?> get props => [tasksToRemove];
}

class OnLoadTasks extends TasksBlocEvent {
  @override
  List<Object?> get props => [];
}

enum TasksBlocStatus { initial, loaded, failed }

class TasksBlocState extends Equatable {
  final TasksBlocStatus status;
  final List<Task> taskList;

  const TasksBlocState(this.status, {this.taskList = const []});

  @override
  List<Object?> get props => [status, taskList];

  TasksBlocState copyWith({TasksBlocStatus? status, List<Task>? taskList}) {
    return TasksBlocState(
      status ?? this.status,
      taskList: taskList ?? this.taskList,
    );
  }
}
