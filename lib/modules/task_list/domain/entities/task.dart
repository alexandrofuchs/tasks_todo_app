import 'package:equatable/equatable.dart';

class Task extends Equatable {
  final String title;
  final bool isDone;

  const Task(this.title, {this.isDone = false});

  @override
  List<Object> get props => [title, isDone];

  Task copyWith({String? title, bool? isDone}) {
    return Task(title ?? this.title, isDone: isDone ?? this.isDone);
  }
}
