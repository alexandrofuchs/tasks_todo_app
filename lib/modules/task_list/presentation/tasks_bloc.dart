import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';
import 'package:task_todo_app/modules/task_list/domain/usecases/load_tasks_usecase.dart';
import 'package:task_todo_app/modules/task_list/domain/usecases/save_task_usecase.dart';

part 'tasks_bloc_part.dart';

enum TasksBlocStatus { initial, loaded, failed }

class TasksBlocState extends Equatable {
  final TasksBlocStatus status;
  final List<Task> taskList;

  const TasksBlocState(this.status, {this.taskList = const []});

  @override
  List<Object?> get props => [];
}

class TasksBloc extends Bloc<TasksBlocEvent, TasksBlocState> {
  TasksBloc({
    required ILoadTasksUsecase loadTasksUsecase,
    required ISaveTaskUsecase saveTaskUsecase,
  }) : super(TasksBlocState(TasksBlocStatus.initial)) {
    on<OnLoadTasks>((event, emit) async {
      final res = await loadTasksUsecase();

      res.resolve(
        onFail: (err) => emit(TasksBlocState(TasksBlocStatus.failed)),
        onSuccess: (data) => emit(TasksBlocState(TasksBlocStatus.loaded)),
      );
    });

    on<OnSaveTask>((event, emit) async {
      final res = await saveTaskUsecase(event.task);

      res.resolve(
        onFail: (err) => emit(TasksBlocState(TasksBlocStatus.failed)),
        onSuccess: (data) => emit(TasksBlocState(TasksBlocStatus.loaded)),
      );
    });
  }
}
