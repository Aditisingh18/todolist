import 'package:equatable/equatable.dart';

abstract class TaskEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadTasks extends TaskEvent {
  final String userId;

  LoadTasks(this.userId);
}

class AddTask extends TaskEvent {
  final String userId;
  final String title;

  AddTask(this.userId, this.title);
}

class ToggleTask extends TaskEvent {
  final String userId;
  final String taskId;
  final bool completed;

  ToggleTask(this.userId, this.taskId, this.completed);
}

class DeleteTask extends TaskEvent {
  final String userId;
  final String taskId;

  DeleteTask(this.userId, this.taskId);
}