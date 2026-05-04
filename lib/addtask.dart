import 'package:flutter/material.dart';
import 'main.dart';

class AddEditTaskScreen extends StatefulWidget {
  final String? title;
  final String? description;
  final bool completed;
  final bool isEdit;

  const AddEditTaskScreen({super.key, this.title, this.description, this.completed = false, this.isEdit = false});

  @override
  State<AddEditTaskScreen> createState() => _AddEditTaskScreenState();
}

class _AddEditTaskScreenState extends State<AddEditTaskScreen> {
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late bool isCompleted;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.title ?? '');
    descriptionController = TextEditingController(text: widget.description ?? '');
    isCompleted = widget.completed;
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryGreen,
        title: Text(widget.isEdit ? 'Edit Task' : 'Add Task'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Task Title'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(labelText: 'Description'),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Text('Completed'),
                const Spacer(),
                Checkbox(
                  value: isCompleted,
                  activeColor: primaryGreen,
                  onChanged: (value) {
                    setState(() {
                      isCompleted = value!;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryGreen,
                  padding: const EdgeInsets.all(14),
                ),
                onPressed: () {
                  // هنا لاحقًا نحفظ أو نحدّث المهمة
              if (titleController.text.isEmpty) return;
  Navigator.pop(context, {
    'title': titleController.text,
    'description': descriptionController.text,
    'completed': isCompleted,
  });
                },
                child: Text(widget.isEdit ? 'Update Task' : 'Save Task'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
