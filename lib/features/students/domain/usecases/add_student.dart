import '../entities/student.dart';
import '../repositories/student_repository.dart';

class AddStudent {
  final StudentRepository repository;

  AddStudent(this.repository);

  Future<void> call(Student student) async {
    if (student.name.trim().isEmpty) {
      throw Exception('لا يمكن ترك اسم الطالب فارغاً');
    }
    if (student.email.trim().isEmpty || !student.email.contains('@')) {
      throw Exception('يرجى إدخال بريد إلكتروني صحيح للطالب');
    }
    if (student.department.trim().isEmpty) {
      throw Exception('لا يمكن ترك قسم الطالب فارغاً');
    }
    await repository.addStudent(student);
  }
}
