import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_app/providers/task_provider.dart';
import 'package:task_manager_app/widgets/task_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController controller = TextEditingController();

  void addTask(String task) {
    if (task.trim().isEmpty) return;
    Provider.of<TaskProvider>(context, listen: false).addTask(task);
    controller.clear();
  }

  void toggleTask(int index) {
    Provider.of<TaskProvider>(context, listen: false).toggleTask(index);
  }

  void deleteTask(int index) {
    Provider.of<TaskProvider>(context, listen: false).deleteTask(index);
  }

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);
    final tasks = taskProvider.tasks;

    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text("My Tasks"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: const [Icon(Icons.task_alt), SizedBox(width: 15)],
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.edit_note),
                      hintText: "Add a new task...",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                FloatingActionButton(
                  mini: true,
                  backgroundColor: Colors.indigo,
                  onPressed: () => addTask(controller.text),
                  child: const Icon(Icons.add, color: Colors.white),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];

                return TaskItem(
                  task: task,
                  deleteTask: deleteTask,
                  index: index,
                  toggleTask: toggleTask,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
