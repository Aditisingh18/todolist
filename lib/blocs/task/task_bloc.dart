import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/task_repository.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {

  final TaskRepository repository;

  TaskBloc(this.repository) : super(TaskInitial()) {

    on<LoadTasks>((event, emit) async {

      emit(TaskLoading());

      try {

        final tasks =
        await repository.fetchTasks(event.userId);

        emit(TaskLoaded(tasks));

      } catch (e) {

        emit(TaskError(e.toString()));
      }
    });

    on<AddTask>((event, emit) async {

      await repository.addTask(event.userId, event.title);

      add(LoadTasks(event.userId));
    });

    on<ToggleTask>((event, emit) async {

      await repository.toggleTask(
          event.userId, event.taskId, event.completed);

      add(LoadTasks(event.userId));
    });

    on<DeleteTask>((event, emit) async {

      await repository.deleteTask(event.userId, event.taskId);

      add(LoadTasks(event.userId));
    });
  }
}