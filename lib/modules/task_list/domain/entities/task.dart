import 'package:equatable/equatable.dart';

enum TaskStatus {
  pending,
  done;

  const TaskStatus();

  bool get isPending => this == TaskStatus.pending;
  bool get isDone => this == TaskStatus.done;
}

class Task extends Equatable {
  final String title;
  final TaskStatus taskStatus;

  const Task(this.title, {this.taskStatus = TaskStatus.pending});

  @override
  List<Object> get props => [title];

  Task copyWith({String? title, TaskStatus? taskStatus}) {
    return Task(title ?? this.title, taskStatus: taskStatus ?? this.taskStatus);
  }
}
