part of 'tasks_bloc.dart';

enum TasksBlocStatus { initial, loaded, failed }

enum TaskFilter { pending, done, all }

class TasksBlocState extends Equatable {
  final TasksBlocStatus status;
  final List<Task> sourceTaskList;
  final List<Task> filteredTaskList;

  final TaskFilter taskFilter;

  final DateTime? updatedAt;

  const TasksBlocState(
    this.status, {
    this.sourceTaskList = const [],
    this.filteredTaskList = const [],
    this.updatedAt,
    this.taskFilter = TaskFilter.all,
  });

  @override
  List<Object?> get props => [
    status,
    sourceTaskList,
    filteredTaskList,
    updatedAt,
  ];

  TasksBlocState copyWith({
    TasksBlocStatus? status,
    List<Task>? sourceTaskList,
    List<Task>? filteredTaskList,
    TaskFilter? taskFilter,
  }) {
    return TasksBlocState(
      status ?? this.status,
      sourceTaskList: sourceTaskList ?? this.sourceTaskList,
      filteredTaskList: filteredTaskList ?? this.filteredTaskList,
      taskFilter: taskFilter ?? this.taskFilter,
      updatedAt: DateTime.now(),
    );
  }
}
