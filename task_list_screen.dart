import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/task_api_service.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  late Future<List<Task>> tasksFuture;

  @override
  void initState() {
    super.initState();
    tasksFuture = TaskApiService.fetchTasks();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Task>>(
      future: tasksFuture,
      builder: (context, snapshot) {

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Text("Błąd: ${snapshot.error}"),
          );
        }

        final tasks = snapshot.data!;

        return ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            final task = tasks[index];

            return Card(
              child: ListTile(
                title: Text(task.title),
                subtitle: Text(
                  "Termin: ${task.deadline}\nPriorytet: ${task.priority}",
                ),
                trailing: Icon(
                  task.done
                      ? Icons.check_circle
                      : Icons.radio_button_unchecked,
                ),
              ),
            );
          },
        );
      },
    );
  }
}