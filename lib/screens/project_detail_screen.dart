import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/project.dart';
import '../provider/project_provider.dart';
import '../widgets/task_tile.dart'; // ✅ IMPORT THIS

class ProjectDetailScreen extends StatelessWidget {
  final Project project;

  const ProjectDetailScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProjectProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text(project.name)),
      body: ListView.builder(
        itemCount: project.tasks.length,
        itemBuilder: (_, index) {
          final task = project.tasks[index];

          // ✅ REPLACED CheckboxListTile WITH TaskTile
          return TaskTile(
            projectId: project.id,
            task: task,
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) {
              TextEditingController controller = TextEditingController();
              return AlertDialog(
                title: const Text("Add Task"),
                content: TextField(controller: controller),
                actions: [
                  ElevatedButton(
                    onPressed: () {
                      provider.addTask(project.id, controller.text);
                      Navigator.pop(context);
                    },
                    child: const Text("Add"),
                  )
                ],
              );
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}