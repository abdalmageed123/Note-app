import 'package:flutter/material.dart';
import 'package:project/addnot.dart';
import 'package:project/addtask.dart';
import 'package:project/main.dart';
import 'package:project/note.dart';
import 'package:project/task.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, String>> notes = [];
  List<Map<String, dynamic>> tasks = [];

  void addNote(Map<String, String> note) {
    setState(() {
      notes.add(note);
    });
  }

  void updateNote(int index, Map<String, String> note) {
    setState(() {
      notes[index] = note;
    });
  }

  void deleteNote(int index) {
    setState(() {
      notes.removeAt(index);
    });
  }

  void addTask(Map<String, dynamic> task) {
    setState(() {
      tasks.add(task);
    });
  }

  void updateTask(int index, Map<String, dynamic> task) {
    setState(() {
      tasks[index] = task;
    });
  }

  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: primaryGreen,
          title: const Text('My Organizer'),
          bottom: const TabBar(
            indicatorColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.note), text: 'Notes'),
              Tab(icon: Icon(Icons.check), text: 'Tasks'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            NotesScreen(
              notes: notes,
              onUpdate: updateNote,
              onDelete: deleteNote,
            ),
            TasksScreen(
              tasks: tasks,
              onUpdate: updateTask,
              onDelete: deleteTask,
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: primaryGreen,
          onPressed: () {
            showModalBottomSheet(
              context: context,
              shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
              builder: (_) => Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Add New', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreen,
                        minimumSize: const Size.fromHeight(50),
                      ),
                      onPressed: () async {
                        Navigator.pop(context);
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AddEditNoteScreen(),
                          ),
                        );
                        if (result != null) addNote(result);
                      },
                      icon: const Icon(Icons.note_add),
                      label: const Text('Add Note'),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreen,
                        minimumSize: const Size.fromHeight(50),
                      ),
                      onPressed: () async {
                        Navigator.pop(context);
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AddEditTaskScreen(),
                          ),
                        );
                        if (result != null) addTask(result);
                      },
                      icon: const Icon(Icons.check_circle_outline),
                      label: const Text('Add Task'),
                    ),
                  ],
                ),
              ),
            );
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
