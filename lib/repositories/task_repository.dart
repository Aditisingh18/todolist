import '../models/task_model.dart';
import '../services/task_service.dart';

class TaskRepository {

  final TaskService service = TaskService();

  Future<List<Task>> fetchTasks(String userId) {
    return service.fetchTasks(userId);
  }

  Future<void> addTask(String userId, String title) {
    return service.addTask(userId, title);
  }

  Future<void> toggleTask(
      String userId, String taskId, bool completed) {

    return service.toggleTask(userId, taskId, completed);
  }

  Future<void> deleteTask(String userId, String taskId) {

    return service.deleteTask(userId, taskId);
  }
}