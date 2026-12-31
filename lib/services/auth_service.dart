import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth auth;

  AuthService({FirebaseAuth? firebaseAuth})
      : auth = firebaseAuth ?? FirebaseAuth.instance;

  User? get currentUser => auth.currentUser;

  /// إنشاء حساب جديد
  Future<UserCredential> register(
    String email,
    String password,
  ) async {
    return await auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  /// تسجيل الدخول
  Future<UserCredential> login(
    String email,
    String password,
  ) async {
    return await auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  /// تسجيل الخروج
  Future<void> logout() async {
    await auth.signOut();
  }

  /// متابعة حالة المستخدم عبر Stream
  Stream<User?> get authStateChanges {
    return auth.authStateChanges();
  }

  /// تحويل رموز أخطاء Firebase إلى رسائل واضحة باللغة العربية
  static String mapAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'لا يوجد حساب مسجل بهذا البريد الإلكتروني.';
      case 'wrong-password':
        return 'كلمة المرور غير صحيحة، يرجى المحاولة مرة أخرى.';
      case 'invalid-credential':
        return 'بيانات تسجيل الدخول غير صحيحة.';
      case 'email-already-in-use':
        return 'هذا البريد الإلكتروني مستخدم مسبقاً.';
      case 'invalid-email':
        return 'يرجى إدخال بريد إلكتروني صحيح.';
      case 'weak-password':
        return 'كلمة المرور ضعيفة جداً (يجب أن تكون 6 أحرف على الأقل).';
      case 'network-request-failed':
        return 'لا يوجد اتصال بالإنترنت، يرجى التحقق من الشبكة.';
      default:
        return e.message ?? 'فشلت عملية المصادقة (${e.code}).';
    }
  }
}
