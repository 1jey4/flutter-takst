import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

// تعريف جدول المهام في SQLite
class Tasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
}

// تعريف جدول الملاحظات (Lab 5&6 - Assignment #1)
class Notes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get content => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(tables: [Tasks, Notes])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
        },
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 2) {
            await m.createTable(notes);
          }
        },
      );

  // ================= Tasks CRUD =================

  // Create: إضافة مهمة جديدة
  Future<int> addTask(String title) {
    return into(tasks).insert(
      TasksCompanion.insert(title: title),
    );
  }

  // Read: قراءة جميع المهام مرة واحدة
  Future<List<Task>> getAllTasks() {
    return select(tasks).get();
  }

  // Watch: مراقبة التغييرات تلقائياً باستخدام Stream
  Stream<List<Task>> watchAllTasks() {
    return select(tasks).watch();
  }

  // Update: تحديث حالة اكتمال المهمة
  Future<int> updateTaskStatus(int id, bool status) {
    return (update(tasks)..where((task) => task.id.equals(id))).write(
      TasksCompanion(isCompleted: Value(status)),
    );
  }

  // Delete: حذف مهمة
  Future<int> deleteTaskById(int id) {
    return (delete(tasks)..where((task) => task.id.equals(id))).go();
  }

  // ================= Notes CRUD (Lab 5&6 Assignment #1) =================

  // Create: إضافة ملاحظة جديدة
  Future<int> addNote(String title, String content) {
    return into(notes).insert(
      NotesCompanion.insert(
        title: title.trim(),
        content: content.trim(),
      ),
    );
  }

  // Read: قراءة جميع الملاحظات مرة واحدة
  Future<List<Note>> getAllNotes() {
    return (select(notes)
          ..orderBy([(n) => OrderingTerm.desc(n.createdAt)]))
        .get();
  }

  // Watch: مراقبة الملاحظات تلقائياً باستخدام Stream
  Stream<List<Note>> watchAllNotes() {
    return (select(notes)
          ..orderBy([(n) => OrderingTerm.desc(n.createdAt)]))
        .watch();
  }

  // Update: تعديل عنوان الملاحظة ومحتواها
  Future<int> updateNote({
    required int id,
    required String title,
    required String content,
  }) {
    return (update(notes)..where((note) => note.id.equals(id))).write(
      NotesCompanion(
        title: Value(title.trim()),
        content: Value(content.trim()),
      ),
    );
  }

  // Delete: حذف ملاحظة
  Future<int> deleteNoteById(int id) {
    return (delete(notes)..where((note) => note.id.equals(id))).go();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final folder = await getApplicationDocumentsDirectory();
    final file = File(p.join(folder.path, 'tasks.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}