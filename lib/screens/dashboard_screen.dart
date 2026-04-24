import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/project_provider.dart';
import 'project_detail_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProjectProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Projects")),
      body: ListView.builder(
        itemCount: provider.projects.length,
        itemBuilder: (_, index) {
          final project = provider.projects[index];
          return ListTile(
            title: Text(project.name),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProjectDetailScreen(project: project),
                ),
              );
            },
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
                title: const Text("Add Project"),
                content: TextField(controller: controller),
                actions: [
                  ElevatedButton(
                    onPressed: () {
                      provider.addProject(controller.text);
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