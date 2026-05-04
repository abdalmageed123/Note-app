import 'package:flutter/material.dart';
import 'package:project/addtask.dart';
import 'package:project/empty.dart';
import 'package:project/main.dart';

class TasksScreen extends StatelessWidget {
  final List<Map<String, dynamic>> tasks;
  final Function(int, Map<String, dynamic>) onUpdate;
  final Function(int) onDelete;

  const TasksScreen({super.key, required this.tasks, required this.onUpdate, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) return emptyState('No Tasks Yet');

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return Dismissible(
          key: ValueKey(task['title']),
          background: Container(color: Colors.red, alignment: Alignment.centerLeft, padding: const EdgeInsets.only(left: 20), child: const Icon(Icons.delete, color: Colors.white)),
          secondaryBackground: Container(color: Colors.red, alignment: Alignment.centerRight, padding: const EdgeInsets.only(right: 20), child: const Icon(Icons.delete, color: Colors.white)),
          onDismissed: (_) => onDelete(index),
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: StatefulBuilder(
              builder: (context, setStateInner) => CheckboxListTile(
                activeColor: primaryGreen,
                value: task['completed'],
                title: Text(task['title']),
                subtitle: task['description'] != null ? Text(task['description']) : null,
                onChanged: (value) {
                  setStateInner(() {
                    task['completed'] = value!;
                  });
                  onUpdate(index, task);
                },
                secondary: IconButton(
                  icon: const Icon(Icons.edit, color: primaryGreen),
                  onPressed: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AddEditTaskScreen(
                          title: task['title'],
                          description: task['description'],
                          completed: task['completed'],
                          isEdit: true,
                        ),
                      ),
                    );
                    if (result != null) onUpdate(index, result);
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
