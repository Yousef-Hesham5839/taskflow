import 'package:flutter/material.dart';
import 'package:taskflow/features/data/controllers/task_controller.dart';
import '../widgets/add_task_button.dart';
import '../widgets/empty_state.dart';
import '../widgets/task_section.dart';
import 'add_task_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDark;
  const HomeScreen({
    super.key,
    required this.toggleTheme,
    required this.isDark,
  });
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
late final TaskController controller;

@override
void initState() {
  super.initState();
  controller = TaskController();
  controller.loadTasks();
}

void openAddTaskScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddTaskScreen(
          onAdd: (value) {
            controller.addTask(value);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDark;
    
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : Colors.white,
      appBar: AppBar(
        title: const Text("TaskFlow"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: widget.toggleTheme,
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            AddTaskButton(onPressed: openAddTaskScreen),
            const SizedBox(height: 20),
            Expanded(
              child: ListenableBuilder(
                listenable: controller,
                builder: (context, child) {
                  final todoTasks = controller.tasks.where((task) => !task.isDone).toList();
                  final doneTasks = controller.tasks.where((task) => task.isDone).toList();

                  return controller.tasks.isEmpty
                      ? EmptyState(isDark: isDark)
                      : SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TaskSection(
                                title: "🟡 To Do",
                                tasks: todoTasks,
                                allTasks: controller.tasks,
                                isDark: isDark,
                                onToggle: controller.toggleTask,
                                onDelete: controller.deleteTask,
                              ),
                              if (doneTasks.isNotEmpty) const SizedBox(height: 20),
                              TaskSection(
                                title: "🟢 Done",
                                tasks: doneTasks,
                                allTasks: controller.tasks,
                                isDark: isDark,
                                onToggle: controller.toggleTask,
                                onDelete: controller.deleteTask,
                              ),
                            ],
                          ),
                        );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
