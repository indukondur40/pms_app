import 'task.dart';

class Project {
  String id;
  String name;
  List<Task> tasks;

  Project({
    required this.id,
    required this.name,
    this.tasks = const [],
  });
}