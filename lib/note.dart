import 'package:flutter/material.dart';
import 'package:project/addnot.dart';
import 'package:project/empty.dart';
import 'package:project/main.dart';

class NotesScreen extends StatelessWidget {
  final List<Map<String, String>> notes;
  final Function(int, Map<String, String>) onUpdate;
  final Function(int) onDelete;

  const NotesScreen({super.key, required this.notes, required this.onUpdate, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    if (notes.isEmpty) return emptyState('No Notes Yet');

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: notes.length,
      itemBuilder: (context, index) {
        final note = notes[index];
        return Dismissible(
          key: ValueKey(note['title']),
          background: Container(color: Colors.red, alignment: Alignment.centerLeft, padding: const EdgeInsets.only(left: 20), child: const Icon(Icons.delete, color: Colors.white)),
          secondaryBackground: Container(color: Colors.red, alignment: Alignment.centerRight, padding: const EdgeInsets.only(right: 20), child: const Icon(Icons.delete, color: Colors.white)),
          onDismissed: (_) => onDelete(index),
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              title: Text(note['title']!),
              subtitle: Text(note['content']!),
              trailing: IconButton(
                icon: const Icon(Icons.edit, color: primaryGreen),
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AddEditNoteScreen(
                        title: note['title'],
                        content: note['content'],
                        isEdit: true,
                      ),
                    ),
                  );
                  if (result != null) onUpdate(index, result);
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
