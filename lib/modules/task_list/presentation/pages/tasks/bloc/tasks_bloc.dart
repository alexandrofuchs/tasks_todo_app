// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';
import 'package:task_todo_app/modules/task_list/domain/usecases/load_tasks_usecase.dart';
import 'package:task_todo_app/modules/task_list/domain/usecases/save_task_usecase.dart';

part 'tasks_bloc_part.dart';

class TasksBloc extends Bloc<TasksBlocEvent, TasksBlocState> {
  TasksBloc({
    required ILoadTasksUsecase loadTasksUsecase,
    required ISaveTaskUsecase saveTaskUsecase,
  }) : super(TasksBlocState(TasksBlocStatus.initial)) {
    on<OnLoadTasks>((event, emit) async {
      // final res = await loadTasksUsecase();

      List<Task> taskList = [Task("Task 1"), Task("Task 2"), Task("Task 3")];

      emit(TasksBlocState(TasksBlocStatus.loaded, taskList: taskList));

      // res.resolve(
      //   onFail: (err) => emit(TasksBlocState(TasksBlocStatus.failed)),
      //   onSuccess: (data) => emit(TasksBlocState(TasksBlocStatus.loaded)),
      // );
    });

    on<OnSaveTask>((event, emit) async {
      // final res = await saveTaskUsecase(event.task);

      final updatedList = Set.of(state.taskList)..add(event.newTask);

      emit(state.copyWith(taskList: updatedList.toList()));

      // res.resolve(
      //   onFail: (err) => emit(TasksBlocState(TasksBlocStatus.failed)),
      //   onSuccess: (data) => emit(TasksBlocState(TasksBlocStatus.loaded)),
      // );
    });

    on<OnRemoveTasks>((event, emit) async {
      // final res = await saveTaskUsecase(event.task);

      final updatedList = state.taskList
          .where((e) => !event.tasksToRemove.contains(e))
          .toList();

      emit(state.copyWith(taskList: updatedList));

      // res.resolve(
      //   onFail: (err) => emit(TasksBlocState(TasksBlocStatus.failed)),
      //   onSuccess: (data) => emit(TasksBlocState(TasksBlocStatus.loaded)),
      // );
    });
  }
}
