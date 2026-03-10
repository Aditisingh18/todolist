import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/task/task_bloc.dart';
import '../blocs/task/task_event.dart';
import '../blocs/task/task_state.dart';

class HomeScreen extends StatefulWidget {

  final String userId;

  const HomeScreen({required this.userId});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final controller = TextEditingController();

  @override
  void initState() {
    super.initState();

    context.read<TaskBloc>().add(
      LoadTasks(widget.userId),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(title: Text("My Tasks")),

      body: BlocBuilder<TaskBloc, TaskState>(
        builder: (context, state) {

          if (state is TaskLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (state is TaskLoaded) {

            return ListView.builder(
              itemCount: state.tasks.length,

              itemBuilder: (context, index) {

                final task = state.tasks[index];

                return ListTile(

                  title: Text(task.title),

                  leading: Checkbox(
                    value: task.completed,
                    onChanged: (_) {
                      context.read<TaskBloc>().add(
                        ToggleTask(
                          widget.userId,
                          task.id,
                          !task.completed,
                        ),
                      );
                    },
                  ),

                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      context.read<TaskBloc>().add(
                        DeleteTask(widget.userId, task.id),
                      );
                    },
                  ),
                );
              },
            );
          }

          return Container();
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {

          showDialog(
            context: context,
            builder: (_) {

              return AlertDialog(

                title: Text("Add Task"),

                content: TextField(
                  controller: controller,
                ),

                actions: [

                  TextButton(
                    onPressed: () {

                      context.read<TaskBloc>().add(
                        AddTask(widget.userId, controller.text),
                      );

                      controller.clear();

                      Navigator.pop(context);
                    },

                    child: Text("Add"),
                  )

                ],
              );
            },
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}