import 'package:flutter/material.dart';
import '../providers/task_provider.dart';

class TaskCounterWidget extends StatelessWidget {
  final TaskProvider taskProvider;

  const TaskCounterWidget({super.key, required this.taskProvider});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: taskProvider,
      builder: (context, child) {
        return Container(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Jumlah tugas aktif: ${taskProvider.activeTasksCount}',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        );
      },
    );
  }
}
