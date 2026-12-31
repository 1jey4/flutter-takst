import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TaskService {
  final FirebaseFirestore db;
  final FirebaseAuth auth;

  TaskService({
    FirebaseFirestore? firestore,
    FirebaseAuth? firebaseAuth,
  })  : db = firestore ?? FirebaseFirestore.instance,
        auth = firebaseAuth ?? FirebaseAuth.instance;

  String get uid {
    final user = auth.currentUser;
    if (user == null) {
      throw StateError('لا يوجد مستخدم مسجل الدخول حالياً.');
    }
    return user.uid;
  }

  CollectionReference<Map<String, dynamic>> get tasksRef {
    return db.collection('users').doc(uid).collection('tasks');
  }

  /// إضافة مهمة إلى Firestore مرتبطة بالمستخدم الحالي
  Future<void> addTask(String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError('لا يمكن ترك عنوان المهمة فارغاً');
    }
    await tasksRef.add({
      'title': trimmed,
      'isCompleted': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// الاستماع المباشر لمهام المستخدم الحالي (Real-time)
  Stream<QuerySnapshot<Map<String, dynamic>>> watchTasks() {
    return tasksRef.orderBy('createdAt', descending: true).snapshots();
  }

  /// تعديل حالة المهمة بين مكتملة وغير مكتملة
  Future<void> updateTaskStatus(String documentId, bool isCompleted) async {
    await tasksRef.doc(documentId).update({
      'isCompleted': isCompleted,
    });
  }

  /// حذف مهمة
  Future<void> deleteTask(String documentId) async {
    await tasksRef.doc(documentId).delete();
  }
}
