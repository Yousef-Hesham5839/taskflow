import 'package:flutter/material.dart';
import '../../data/models/task.dart';
import 'task_card.dart';

class TaskSection extends StatelessWidget {
  final String title;
  final List<Task> tasks;
  final List<Task> allTasks;
  final bool isDark;
  final Function(int) onToggle;
  final Function(int) onDelete;
  const TaskSection({
    super.key,
    required this.title,
    required this.tasks,
    required this.allTasks,
    required this.isDark,
    required this.onToggle,
    required this.onDelete,
  });
  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) return const SizedBox();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        const SizedBox(height: 10),
        ...tasks.map((task) {
          final index = allTasks.indexOf(task);
          return TaskCard(
            task: task,
            isDark: isDark,
            onToggle: () => onToggle(index),
            onDelete: () => onDelete(index),
          );
        }),
      ],
    );
  }
}
