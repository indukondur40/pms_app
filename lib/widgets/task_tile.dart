import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../provider/project_provider.dart';

class TaskTile extends StatelessWidget {
  final String projectId;
  final Task task;

  const TaskTile({
    super.key,
    required this.projectId,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProjectProvider>(context, listen: false);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        leading: Checkbox(
          value: task.isDone,
          onChanged: (_) {
            provider.toggleTask(projectId, task.id);
          },
        ),
        title: Text(
          task.title,
          style: TextStyle(
            decoration:
            task.isDone ? TextDecoration.lineThrough : TextDecoration.none,
          ),
        ),
        trailing: Icon(
          task.isDone ? Icons.check_circle : Icons.radio_button_unchecked,
          color: task.isDone ? Colors.green : Colors.grey,
        ),
      ),
    );
  }
}