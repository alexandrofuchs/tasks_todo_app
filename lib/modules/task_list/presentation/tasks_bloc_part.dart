part of 'tasks_bloc.dart';

abstract class TasksBlocEvent extends Equatable {}

class OnSaveTask extends TasksBlocEvent {
  final Task task;

  OnSaveTask(this.task);

  @override
  List<Object?> get props => [task];
}

class OnLoadTasks extends TasksBlocEvent {
  @override
  List<Object?> get props => [];
}
