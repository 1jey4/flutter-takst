import 'package:flutter/material.dart';
import '../../domain/entities/student.dart';

class StudentItem extends StatelessWidget {
  final Student student;
  final VoidCallback onDelete;

  const StudentItem({
    super.key,
    required this.student,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          child: Text(
            student.name.isNotEmpty ? student.name[0].toUpperCase() : '؟',
          ),
        ),
        title: Text(
          student.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(student.email),
            Text(
              'القسم: ${student.department}',
              style: TextStyle(color: Colors.grey.shade700, fontSize: 12),
            ),
          ],
        ),
        isThreeLine: true,
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          tooltip: 'حذف الطالب',
          onPressed: onDelete,
        ),
      ),
    );
  }
}
