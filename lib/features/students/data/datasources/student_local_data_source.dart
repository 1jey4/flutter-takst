import '../models/student_model.dart';

abstract class StudentLocalDataSource {
  Future<List<StudentModel>> getStudents();
  Future<void> addStudent(StudentModel student);
  Future<void> deleteStudent(int id);
}

class StudentLocalDataSourceImpl implements StudentLocalDataSource {
  final List<StudentModel> _students = [];
  int _nextId = 1;

  @override
  Future<List<StudentModel>> getStudents() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return List<StudentModel>.from(_students);
  }

  @override
  Future<void> addStudent(StudentModel student) async {
    final savedStudent = StudentModel(
      id: student.id ?? _nextId++,
      name: student.name.trim(),
      email: student.email.trim(),
      department: student.department.trim(),
    );
    _students.add(savedStudent);
  }

  @override
  Future<void> deleteStudent(int id) async {
    _students.removeWhere((student) => student.id == id);
  }
}
