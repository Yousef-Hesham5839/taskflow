import 'package:flutter/material.dart';

class EmptyState extends StatelessWidget {
  final bool isDark;

  const EmptyState({
    super.key,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.task_alt,
            size: 90,
            color: Colors.grey,
          ),
          const SizedBox(height: 12),
          Text(
            "No Tasks Yet",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "Start by adding your first task 🚀",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}