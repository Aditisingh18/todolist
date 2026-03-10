import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task_model.dart';

class TaskService {

  final String baseUrl =
      "https://YOUR_PROJECT_ID-default-rtdb.firebaseio.com";

  Future<List<Task>> fetchTasks(String userId) async {

    final url = "$baseUrl/tasks/$userId.json";

    final response = await http.get(Uri.parse(url));

    if (response.body == "null") return [];

    final data = jsonDecode(response.body) as Map<String, dynamic>;

    return data.entries
        .map((e) => Task.fromJson(e.key, e.value))
        .toList();
  }

  Future<void> addTask(String userId, String title) async {

    final url = "$baseUrl/tasks/$userId.json";

    await http.post(
      Uri.parse(url),
      body: jsonEncode({
        "title": title,
        "completed": false
      }),
    );
  }

  Future<void> toggleTask(
      String userId, String taskId, bool completed) async {

    final url = "$baseUrl/tasks/$userId/$taskId.json";

    await http.patch(
      Uri.parse(url),
      body: jsonEncode({"completed": completed}),
    );
  }

  Future<void> deleteTask(String userId, String taskId) async {

    final url = "$baseUrl/tasks/$userId/$taskId.json";

    await http.delete(Uri.parse(url));
  }
}