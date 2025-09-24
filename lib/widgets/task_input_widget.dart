import 'package:flutter/material.dart';
import '../providers/task_provider.dart';

class TaskInputWidget extends StatefulWidget {
  final TaskProvider taskProvider;

  const TaskInputWidget({super.key, required this.taskProvider});

  @override
  _TaskInputWidgetState createState() => _TaskInputWidgetState();
}

class _TaskInputWidgetState extends State<TaskInputWidget> {
  final TextEditingController _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _addTask() {
    if (_textController.text.trim().isNotEmpty) {
      widget.taskProvider.addTask(_textController.text);
      _textController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _textController,
              decoration: InputDecoration(
                hintText: 'Tambah tugas baru (min. 3 karakter)',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _addTask(),
            ),
          ),
          SizedBox(width: 8),
          ElevatedButton(onPressed: _addTask, child: Text('Tambah')),
        ],
      ),
    );
  }
}
