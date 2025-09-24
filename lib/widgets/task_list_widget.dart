import 'package:flutter/material.dart';
import '../providers/task_provider.dart';
import '../models/task.dart';

class TaskListWidget extends StatelessWidget {
  final TaskProvider taskProvider;

  const TaskListWidget({super.key, required this.taskProvider});

  void _showDeleteTaskSnackBar(BuildContext context, Task task) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Item dihapus'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            // Implement undo functionality
            taskProvider.undoLastAction();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListenableBuilder(
        listenable: taskProvider,
        builder: (context, child) {
          final tasks = taskProvider.tasks;

          if (tasks.isEmpty) {
            return Center(
              child: Text(
                'Belum ada tugas',
                style: TextStyle(fontSize: 18, color: Colors.grey[600]),
              ),
            );
          }

          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return Card(
                margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
                child: ListTile(
                  leading: Checkbox(
                    value: task.isCompleted,
                    onChanged: (_) => taskProvider.toggleTask(task.id),
                  ),
                  title: Text(
                    task.title,
                    style: TextStyle(
                      decoration: task.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                      color: task.isCompleted ? Colors.grey[600] : null,
                    ),
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      taskProvider.deleteTask(task.id);
                      _showDeleteTaskSnackBar(context, task);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
