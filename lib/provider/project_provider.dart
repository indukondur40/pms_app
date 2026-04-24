import 'package:flutter/material.dart';
import '../models/project.dart';
import '../models/task.dart';
import 'dart:math';

class ProjectProvider with ChangeNotifier {
  List<Project> _projects = [];

  List<Project> get projects => _projects;

  void addProject(String name) {
    _projects.add(Project(id: Random().toString(), name: name));
    notifyListeners();
  }

  void addTask(String projectId, String title) {
    final project = _projects.firstWhere((p) => p.id == projectId);
    project.tasks.add(Task(id: Random().toString(), title: title));
    notifyListeners();
  }

  void toggleTask(String projectId, String taskId) {
    final project = _projects.firstWhere((p) => p.id == projectId);
    final task = project.tasks.firstWhere((t) => t.id == taskId);
    task.isDone = !task.isDone;
    notifyListeners();
  }
}