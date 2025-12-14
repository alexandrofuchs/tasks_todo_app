// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';
import 'package:task_todo_app/modules/task_list/domain/usecases/load_tasks_usecase.dart';
import 'package:task_todo_app/modules/task_list/domain/usecases/save_task_usecase.dart';

part 'tasks_bloc_state_part.dart';
part 'tasks_bloc_events_part.dart';

class TasksBloc extends Bloc<TasksBlocEvent, TasksBlocState> {
  TasksBloc({
    required ILoadTasksUsecase loadTasksUsecase,
    required ISaveTaskUsecase saveTaskUsecase,
  }) : super(TasksBlocState(TasksBlocStatus.initial)) {
    on<OnLoadTasks>((event, emit) async {
      // final res = await loadTasksUsecase();

      List<Task> taskList = [Task("Task 1"), Task("Task 2"), Task("Task 3")];

      emit(
        TasksBlocState(
          TasksBlocStatus.loaded,
          sourceTaskList: taskList,
          filteredTaskList: taskList,
          taskFilter: TaskFilter.all,
        ),
      );

      // res.resolve(
      //   onFail: (err) => emit(TasksBlocState(TasksBlocStatus.failed)),
      //   onSuccess: (data) => emit(TasksBlocState(TasksBlocStatus.loaded)),
      // );
    });

    on<OnSaveTasks>((event, emit) async {
      // final res = await saveTaskUsecase(event.task);

      final updatedList = Set.of(state.sourceTaskList)..addAll(event.tasks);

      emit(
        state.copyWith(
          sourceTaskList: updatedList.toList(),
          filteredTaskList: _filterList(state.taskFilter, updatedList.toList()),
        ),
      );

      // res.resolve(
      //   onFail: (err) => emit(TasksBlocState(TasksBlocStatus.failed)),
      //   onSuccess: (data) => emit(TasksBlocState(TasksBlocStatus.loaded)),
      // );
    });

    on<OnSetTasks>((event, emit) async {
      // final res = await saveTaskUsecase(event.task);

      final updatedList = state.sourceTaskList
          .where((e) => !event.modifiedTasks.contains(e))
          .toList();

      updatedList.addAll(event.modifiedTasks);

      final finalList = updatedList.toList();

      emit(
        state.copyWith(
          sourceTaskList: finalList,
          filteredTaskList: _filterList(state.taskFilter, finalList),
        ),
      );

      // res.resolve(
      //   onFail: (err) => emit(TasksBlocState(TasksBlocStatus.failed)),
      //   onSuccess: (data) => emit(TasksBlocState(TasksBlocStatus.loaded)),
      // );
    });

    on<OnRemoveTasks>((event, emit) async {
      // final res = await saveTaskUsecase(event.task);

      final updatedList = state.sourceTaskList
          .where((e) => !event.tasksToRemove.contains(e))
          .toList();

      emit(
        state.copyWith(
          sourceTaskList: updatedList,
          filteredTaskList: _filterList(state.taskFilter, updatedList),
        ),
      );

      // res.resolve(
      //   onFail: (err) => emit(TasksBlocState(TasksBlocStatus.failed)),
      //   onSuccess: (data) => emit(TasksBlocState(TasksBlocStatus.loaded)),
      // );
    });

    on<OnFilterTasks>((event, emit) async {
      emit(
        state.copyWith(
          taskFilter: event.filter,
          filteredTaskList: _filterList(event.filter, state.sourceTaskList),
        ),
      );

      // res.resolve(
      //   onFail: (err) => emit(TasksBlocState(TasksBlocStatus.failed)),
      //   onSuccess: (data) => emit(TasksBlocState(TasksBlocStatus.loaded)),
      // );
    });
  }

  List<Task> _filterList(TaskFilter filter, List<Task> sourceList) {
    List<Task> filteredList = [];

    switch (filter) {
      case TaskFilter.pending:
        filteredList = sourceList.where((e) => e.taskStatus.isPending).toList();
        break;
      case TaskFilter.done:
        filteredList = sourceList.where((e) => e.taskStatus.isDone).toList();
        break;
      case TaskFilter.all:
        filteredList = sourceList;
    }
    return filteredList;
  }
}
