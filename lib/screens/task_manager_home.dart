import 'package:flutter/material.dart';
import '../providers/task_provider.dart';
import '../widgets/task_input_widget.dart';
import '../widgets/filter_buttons_widget.dart';
import '../widgets/task_counter_widget.dart';
import '../widgets/task_list_widget.dart';

class TaskManagerHome extends StatefulWidget {
  const TaskManagerHome({super.key});

  @override
  _TaskManagerHomeState createState() => _TaskManagerHomeState();
}

class _TaskManagerHomeState extends State<TaskManagerHome> {
  final TaskProvider _taskProvider = TaskProvider();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Task Manager'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'clear') {
                _taskProvider.clearCompleted();
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(value: 'clear', child: Text('Hapus Selesai')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          TaskInputWidget(taskProvider: _taskProvider),
          FilterButtonsWidget(taskProvider: _taskProvider),
          TaskCounterWidget(taskProvider: _taskProvider),
          TaskListWidget(taskProvider: _taskProvider),
        ],
      ),
    );
  }
}
