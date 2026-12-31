import '../../domain/entities/student.dart';
import '../../domain/repositories/student_repository.dart';
import '../datasources/student_local_data_source.dart';
import '../models/student_model.dart';

class StudentRepositoryImpl implements StudentRepository {
  final StudentLocalDataSource localDataSource;

  StudentRepositoryImpl(this.localDataSource);

  @override
  Future<List<Student>> getStudents() async {
    return await localDataSource.getStudents();
  }

  @override
  Future<void> addStudent(Student student) async {
    final model = StudentModel(
      id: student.id,
      name: student.name,
      email: student.email,
      department: student.department,
    );
    await localDataSource.addStudent(model);
  }

  @override
  Future<void> deleteStudent(int id) async {
    await localDataSource.deleteStudent(id);
  }
}
