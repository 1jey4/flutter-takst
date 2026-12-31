import 'package:flutter_test/flutter_test.dart';
import 'package:task_management_app/features/students/data/datasources/student_local_data_source.dart';
import 'package:task_management_app/features/students/data/models/student_model.dart';
import 'package:task_management_app/features/students/data/repositories/student_repository_impl.dart';
import 'package:task_management_app/features/students/domain/entities/student.dart';
import 'package:task_management_app/features/students/domain/usecases/add_student.dart';
import 'package:task_management_app/features/students/domain/usecases/delete_student.dart';
import 'package:task_management_app/features/students/domain/usecases/get_students.dart';

void main() {
  group('Lab 1&2 Assignment #1 - Student Clean Architecture Tests', () {
    test('StudentModel fromJson and toJson round-trip correctly', () {
      final json = {
        'id': 1,
        'name': 'Ali Ahmed',
        'email': 'ali@university.edu',
        'department': 'Computer Science',
      };

      final model = StudentModel.fromJson(json);
      expect(model.id, 1);
      expect(model.name, 'Ali Ahmed');
      expect(model.email, 'ali@university.edu');
      expect(model.department, 'Computer Science');
      expect(model.toJson(), json);
    });

    test('AddStudent, GetStudents, and DeleteStudent work end-to-end', () async {
      final dataSource = StudentLocalDataSourceImpl();
      final repository = StudentRepositoryImpl(dataSource);
      final getStudents = GetStudents(repository);
      final addStudent = AddStudent(repository);
      final deleteStudent = DeleteStudent(repository);

      expect(await getStudents(), isEmpty);

      await addStudent(
        const Student(
          name: 'Sara Khalid',
          email: 'sara@university.edu',
          department: 'Software Engineering',
        ),
      );

      final students = await getStudents();
      expect(students.length, 1);
      expect(students.first.id, 1);
      expect(students.first.name, 'Sara Khalid');

      await deleteStudent(students.first.id!);
      expect(await getStudents(), isEmpty);
    });

    test('AddStudent throws when name is empty', () async {
      final repository = StudentRepositoryImpl(StudentLocalDataSourceImpl());
      final addStudent = AddStudent(repository);

      expect(
        () => addStudent(
          const Student(name: '   ', email: 'a@b.com', department: 'IT'),
        ),
        throwsException,
      );
    });
  });
}
