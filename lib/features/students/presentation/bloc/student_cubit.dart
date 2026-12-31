import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/student.dart';
import '../../domain/usecases/add_student.dart';
import '../../domain/usecases/delete_student.dart';
import '../../domain/usecases/get_students.dart';
import 'student_state.dart';

class StudentCubit extends Cubit<StudentState> {
  final GetStudents getStudents;
  final AddStudent addStudent;
  final DeleteStudent deleteStudent;

  StudentCubit({
    required this.getStudents,
    required this.addStudent,
    required this.deleteStudent,
  }) : super(StudentInitial());

  Future<void> loadStudents() async {
    try {
      emit(StudentLoading());
      final students = await getStudents();
      emit(StudentLoaded(students));
    } catch (e) {
      emit(StudentError(e.toString().replaceFirst('Exception: ', '')));
    }
  }

  Future<void> addNewStudent({
    required String name,
    required String email,
    required String department,
  }) async {
    try {
      await addStudent(
        Student(
          name: name,
          email: email,
          department: department,
        ),
      );
      await loadStudents();
    } catch (e) {
      emit(StudentError(e.toString().replaceFirst('Exception: ', '')));
    }
  }

  Future<void> removeStudent(int id) async {
    try {
      await deleteStudent(id);
      await loadStudents();
    } catch (e) {
      emit(StudentError(e.toString().replaceFirst('Exception: ', '')));
    }
  }
}
