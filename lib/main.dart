import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/database/app_database.dart';
import 'features/students/data/datasources/student_local_data_source.dart';
import 'features/students/data/repositories/student_repository_impl.dart';
import 'features/students/domain/repositories/student_repository.dart';
import 'features/students/domain/usecases/add_student.dart';
import 'features/students/domain/usecases/delete_student.dart';
import 'features/students/domain/usecases/get_students.dart';
import 'features/students/presentation/bloc/student_cubit.dart';
import 'features/tasks/data/datasources/task_local_data_source.dart';
import 'features/tasks/data/repositories/task_repository_impl.dart';
import 'features/tasks/domain/repositories/task_repository.dart';
import 'features/tasks/domain/usecases/add_task.dart';
import 'features/tasks/domain/usecases/delete_task.dart';
import 'features/tasks/domain/usecases/update_task.dart';
import 'features/tasks/domain/usecases/watch_tasks.dart';
import 'features/tasks/presentation/bloc/task_bloc.dart';
import 'firebase_options.dart';
import 'screens/labs_hub_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // تهيئة Firebase بشكل آمن (يعمل على Android وباقي المنصات المدعومة)
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }
  } catch (_) {
    // في بيئة الاختبارات أو المنصات غير المهيأة لـ Firebase، يستمر التطبيق بالعمل
  }

  // تهيئة قاعدة بيانات SQLite (Drift) وحقن اعتماديات المهام والطلاب
  final database = AppDatabase();

  // Tasks Feature DI (BLoC + SQLite)
  final taskLocalDataSource = TaskLocalDataSourceImpl(database);
  final TaskRepository taskRepository = TaskRepositoryImpl(taskLocalDataSource);
  final watchTasks = WatchTasks(taskRepository);
  final addTask = AddTask(taskRepository);
  final updateTask = UpdateTask(taskRepository);
  final deleteTask = DeleteTask(taskRepository);

  // Students Feature DI (Lab 1&2 Assignment #1 - Clean Architecture)
  final studentLocalDataSource = StudentLocalDataSourceImpl();
  final StudentRepository studentRepository =
      StudentRepositoryImpl(studentLocalDataSource);
  final getStudents = GetStudents(studentRepository);
  final addStudent = AddStudent(studentRepository);
  final deleteStudent = DeleteStudent(studentRepository);

  runApp(
    ProviderScope(
      child: MyApp(
        database: database,
        createTaskBloc: () => TaskBloc(
          watchTasks: watchTasks,
          addTask: addTask,
          updateTask: updateTask,
          deleteTask: deleteTask,
        ),
        createStudentCubit: () => StudentCubit(
          getStudents: getStudents,
          addStudent: addStudent,
          deleteStudent: deleteStudent,
        ),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  final AppDatabase database;
  final TaskBloc Function() createTaskBloc;
  final StudentCubit Function() createStudentCubit;

  const MyApp({
    super.key,
    required this.database,
    required this.createTaskBloc,
    required this.createStudentCubit,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'تطبيق إدارة المهام والتكاليف',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: LabsHubScreen(
        database: database,
        createTaskBloc: createTaskBloc,
        createStudentCubit: createStudentCubit,
      ),
    );
  }
}