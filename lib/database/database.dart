// import 'dart:io';
// import 'package:drift/drift.dart';
// import 'package:drift/native.dart';
// import 'package:path/path.dart' as p;
// import 'package:path_provider/path_provider.dart';
//
// import '../core/database/app_database.dart';
// part 'database.g.dart';
//
// class Tasks extends Table {
//   IntColumn get id => integer().autoIncrement()();
//
//   TextColumn get title => text()();
//
//   BoolColumn get isCompleted =>
//       boolean().withDefault(const Constant(false))();
// }
// @DriftDatabase(tables: [Tasks])
// class AppDatabase extends _$AppDatabase {
//
//   Stream<List<Task>> watchAllTasks() {
//     return select(tasks).watch();
//   }
//
//   AppDatabase() : super(NativeDatabase.memory());
//
//   @override
//   int get schemaVersion => 1;
//   Future<int> addTask(String title) {
//     return into(tasks).insert(
//       TasksCompanion.insert(title: title),
//     );
//   }
//
//   Future<List<Task>> getAllTasks() {
//     return select(tasks).get();
//   }
//
//   Future<int> updateTask(int id, bool status) {
//     return (update(tasks)
//       ..where((task) => task.id.equals(id))).write(
//       TasksCompanion(
//         isCompleted: Value(status),
//       ),
//     );
//   }
//
//   Future<int> deleteTask(int id) {
//     return (delete(tasks)
//         where((task) => task.id.equals(id))).go();
//   }
// }
// LazyDatabase _openConnection() {
//   return LazyDatabase(() async {
//     final folder = await getApplicationDocumentsDirectory();
//
//     final file = File(
//       p.join(folder.path, 'tasks.sqlite'),
//     );
//
//     return NativeDatabase.createInBackground(file);
//   });
// }