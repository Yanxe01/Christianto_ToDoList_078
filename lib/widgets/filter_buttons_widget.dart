import 'package:flutter/material.dart';
import '../providers/task_provider.dart';
import '../models/task.dart';

class FilterButtonsWidget extends StatelessWidget {
  final TaskProvider taskProvider;

  const FilterButtonsWidget({super.key, required this.taskProvider});

  Widget _buildFilterButton(
    BuildContext context,
    String label,
    TaskFilter filter,
  ) {
    return ListenableBuilder(
      listenable: taskProvider,
      builder: (context, child) {
        final isSelected = taskProvider.currentFilter == filter;
        return ElevatedButton(
          onPressed: () => taskProvider.setFilter(filter),
          style: ElevatedButton.styleFrom(
            backgroundColor: isSelected ? Colors.blue : Colors.grey[300],
            foregroundColor: isSelected ? Colors.white : Colors.black87,
          ),
          child: Text(label),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildFilterButton(context, 'All', TaskFilter.all),
          _buildFilterButton(context, 'Active', TaskFilter.active),
          _buildFilterButton(context, 'Done', TaskFilter.done),
        ],
      ),
    );
  }
}
