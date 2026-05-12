import 'package:flutter/material.dart';

class TaskItem extends StatelessWidget {
  // ignore: prefer_typing_uninitialized_variables, strict_top_level_inference
  final task;
  // ignore: prefer_typing_uninitialized_variables, strict_top_level_inference
  final toggleTask;
  // ignore: prefer_typing_uninitialized_variables, strict_top_level_inference
  final index;
  // ignore: prefer_typing_uninitialized_variables, strict_top_level_inference
  final deleteTask;
  const TaskItem({
    super.key,
    this.task,
    this.toggleTask,
    this.index,
    this.deleteTask,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: IconButton(
          icon: Icon(
            task["isDone"] ? Icons.check_circle : Icons.radio_button_unchecked,
            color: task["isDone"] ? Colors.green : Colors.grey,
          ),
          onPressed: () => toggleTask(index),
        ),

        title: Text(
          task["title"],
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            decoration: task["isDone"] ? TextDecoration.lineThrough : null,
          ),
        ),

        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () => deleteTask(index),
        ),
      ),
    );
  }
}
