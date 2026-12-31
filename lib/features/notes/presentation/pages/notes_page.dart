import 'package:flutter/material.dart';
import '../../../../core/database/app_database.dart';
import '../widgets/note_dialog.dart';

class NotesPage extends StatelessWidget {
  final AppDatabase database;

  const NotesPage({
    super.key,
    required this.database,
  });

  Future<void> _addNote(BuildContext context) async {
    final result = await showDialog<NoteDialogResult>(
      context: context,
      builder: (_) => const NoteDialog(),
    );

    if (result != null) {
      await database.addNote(result.title, result.content);
    }
  }

  Future<void> _editNote(BuildContext context, Note note) async {
    final result = await showDialog<NoteDialogResult>(
      context: context,
      builder: (_) => NoteDialog(
        initialTitle: note.title,
        initialContent: note.content,
      ),
    );

    if (result != null) {
      await database.updateNote(
        id: note.id,
        title: result.title,
        content: result.content,
      );
    }
  }

  Future<void> _deleteNote(BuildContext context, Note note) async {
    await database.deleteNoteById(note.id);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تم حذف الملاحظة "${note.title}"')),
      );
    }
  }

  String _formatDate(DateTime date) {
    final y = date.year.toString();
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    final h = date.hour.toString().padLeft(2, '0');
    final min = date.minute.toString().padLeft(2, '0');
    return '$y-$m-$d $h:$min';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الملاحظات (SQLite و Drift)'),
      ),
      body: StreamBuilder<List<Note>>(
        stream: database.watchAllNotes(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('حدث خطأ: ${snapshot.error}'));
          }

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final notes = snapshot.data!;
          if (notes.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.note_alt_outlined, size: 64, color: Colors.grey),
                  SizedBox(height: 12),
                  Text(
                    'لا توجد ملاحظات بعد',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'اضغط على الزر بالأسفل لإضافة ملاحظة محفوظة محلياً',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = notes[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  title: Text(
                    note.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(note.content),
                      const SizedBox(height: 6),
                      Text(
                        _formatDate(note.createdAt),
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  isThreeLine: true,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        tooltip: 'تعديل الملاحظة',
                        onPressed: () => _editNote(context, note),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        tooltip: 'حذف الملاحظة',
                        onPressed: () => _deleteNote(context, note),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addNote(context),
        icon: const Icon(Icons.add),
        label: const Text('إضافة ملاحظة'),
      ),
    );
  }
}
