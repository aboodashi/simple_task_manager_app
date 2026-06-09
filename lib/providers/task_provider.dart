import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TaskProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _tasks = [];

  List<Map<String, dynamic>> get tasks => _tasks;

  TaskProvider() {
    loadTasks();
  }

  Future<void> loadTasks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final data = prefs.getString('tasks');
      if (data != null) {
        _tasks = List<Map<String, dynamic>>.from(jsonDecode(data));
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading tasks: $e');
    }
  }

  Future<void> saveTasks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('tasks', jsonEncode(_tasks));
    } catch (e) {
      debugPrint('Error saving tasks: $e');
    }
  }

  void addTask(String title) {
    if (title.trim().isEmpty) return;
    _tasks.add({'title': title.trim(), 'isDone': false});
    notifyListeners();
    saveTasks();
  }

  void toggleTask(int index) {
    if (index >= 0 && index < _tasks.length) {
      _tasks[index]['isDone'] = !_tasks[index]['isDone'];
      notifyListeners();
      saveTasks();
    }
  }

  void deleteTask(int index) {
    if (index >= 0 && index < _tasks.length) {
      _tasks.removeAt(index);
      notifyListeners();
      saveTasks();
    }
  }
}
