import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import '../models/user_model.dart';

class AuthResult {
  final bool success;
  final String message;

  AuthResult({required this.success, required this.message});
}

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  DatabaseReference get _dbRef => FirebaseDatabase.instance.ref();

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  User? get currentUser => _auth.currentUser;

  Future<bool> isCurrentUserAdmin() async {
    final user = _auth.currentUser;
    if (user == null) return false;

    final snapshot = await _dbRef.child('users').child(user.uid).child('role').get();
    return snapshot.exists && snapshot.value == 'admin';
  }

  Future<bool> isCurrentUserApproved() async {
    final user = _auth.currentUser;
    if (user == null) return false;

    final userData = await getCurrentUserData();
    if (userData == null) return false;
    return userData.status == 'approved' || userData.role == 'admin';
  }

  Future<void> requireAdmin() async {
    if (!await isCurrentUserAdmin()) {
      throw Exception('غير مصرح: هذه العملية متاحة للإدارة فقط');
    }
  }

  Future<UserModel?> getCurrentUserData() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    final snapshot = await _dbRef.child('users').child(user.uid).get();
    if (snapshot.exists && snapshot.value != null) {
      final data = Map<String, dynamic>.from(snapshot.value as Map);
      return UserModel.fromMap(data);
    }
    return null;
  }

  Future<AuthResult> signUp({
    required String name,
    required String storeName,
    required String wilaya,
    required String email,
    required String phone,
    required String password,
  }) async {
    if (name.trim().isEmpty) {
      return AuthResult(success: false, message: 'الرجاء إدخال الاسم الكامل');
    }
    if (email.trim().isEmpty || !email.contains('@')) {
      return AuthResult(
          success: false, message: 'الرجاء إدخال بريد إلكتروني صحيح');
    }
    if (phone.trim().isEmpty) {
      return AuthResult(success: false, message: 'الرجاء إدخال رقم الهاتف');
    }
    if (password.length < 6) {
      return AuthResult(
          success: false,
          message: 'كلمة المرور يجب أن تكون 6 أحرف على الأقل');
    }

    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final userModel = UserModel(
        uid: credential.user!.uid,
        name: name.trim(),
        storeName: storeName.trim(),
        wilaya: wilaya.trim(),
        email: email.trim(),
        phone: phone.trim(),
        status: 'pending',
        role: 'user',
      );

      await _dbRef
          .child('users')
          .child(credential.user!.uid)
          .set(userModel.toMap());

      await _auth.signOut();

      return AuthResult(success: true, message: 'تم إنشاء الحساب بنجاح. يرجى انتظار اتصال من فريقنا لتفعيل الحساب');
    } on FirebaseAuthException catch (e) {
      return AuthResult(success: false, message: _mapErrorToArabic(e.code));
    } catch (e) {
      return AuthResult(
          success: false, message: 'حدث خطأ غير متوقع. حاول مرة أخرى.');
    }
  }

  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    if (email.trim().isEmpty || !email.contains('@')) {
      return AuthResult(
          success: false, message: 'الرجاء إدخال بريد إلكتروني صحيح');
    }
    if (password.isEmpty) {
      return AuthResult(success: false, message: 'الرجاء إدخال كلمة المرور');
    }

    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return AuthResult(success: true, message: 'تم تسجيل الدخول بنجاح');
    } on FirebaseAuthException catch (e) {
      return AuthResult(success: false, message: _mapErrorToArabic(e.code));
    } catch (e) {
      return AuthResult(
          success: false, message: 'حدث خطأ غير متوقع. حاول مرة أخرى.');
    }
  }

  Future<void> updateUserStatus(String uid, String status) async {
    await requireAdmin();
    await _dbRef.child('users').child(uid).update({'status': status});
  }

  Future<List<Map<String, dynamic>>> fetchAllUsers() async {
    await requireAdmin();
    final snapshot = await _dbRef.child('users').get();
    if (!snapshot.exists || snapshot.value == null) return [];
    final rawData = snapshot.value;
    if (rawData is! Map) return [];
    final List<Map<String, dynamic>> users = [];
    for (final entry in rawData.entries) {
      if (entry.value is Map) {
        final userMap = <String, dynamic>{};
        (entry.value as Map).forEach((key, value) {
          userMap[key.toString()] = value;
        });
        users.add(userMap);
      }
    }
    return users;
  }

  Future<void> deleteUserAccount(String uid) async {
    await requireAdmin();
    await _dbRef.child('users').child(uid).remove();
  }

  Future<AuthResult> deleteOwnAccount({required String password}) async {
    final user = _auth.currentUser;
    if (user == null || user.email == null) {
      return AuthResult(success: false, message: 'يجب تسجيل الدخول أولاً');
    }
    if (password.isEmpty) {
      return AuthResult(success: false, message: 'الرجاء إدخال كلمة المرور للتأكيد');
    }

    try {
      final credential = EmailAuthProvider.credential(
        email: user.email!,
        password: password,
      );
      await user.reauthenticateWithCredential(credential);

      final uid = user.uid;
      try {
        await _dbRef.child('favorites').child(uid).remove();
      } catch (_) {}
      try {
        await _dbRef.child('user_notes').child(uid).remove();
      } catch (_) {}
      try {
        await _dbRef.child('users').child(uid).remove();
      } catch (_) {}

      await user.delete();
      return AuthResult(success: true, message: 'تم حذف الحساب بنجاح');
    } on FirebaseAuthException catch (e) {
      return AuthResult(success: false, message: _mapErrorToArabic(e.code));
    } catch (_) {
      return AuthResult(
        success: false,
        message: 'حدث خطأ أثناء حذف الحساب. حاول مرة أخرى.',
      );
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  String _mapErrorToArabic(String code) {
    switch (code) {
      case 'invalid-email':
        return 'البريد الإلكتروني غير صحيح';
      case 'user-disabled':
        return 'هذا الحساب معطل. تواصل مع الدعم.';
      case 'user-not-found':
        return 'البريد الإلكتروني غير مسجل';
      case 'wrong-password':
        return 'كلمة المرور غير صحيحة';
      case 'email-already-in-use':
        return 'هذا البريد الإلكتروني مسجل بالفعل';
      case 'operation-not-allowed':
        return 'تسجيل الدخول بالبريد الإلكتروني غير مفعّل';
      case 'weak-password':
        return 'كلمة المرور ضعيفة جداً';
      case 'too-many-requests':
        return 'محاولات كثيرة جداً. حاول لاحقاً.';
      case 'network-request-failed':
        return 'خطأ في الاتصال بالإنترنت';
      case 'invalid-credential':
        return 'البريد الإلكتروني أو كلمة المرور غير صحيحة';
      case 'requires-recent-login':
        return 'يرجى إعادة تسجيل الدخول ثم المحاولة مرة أخرى';
      default:
        return 'حدث خطأ غير متوقع. حاول مرة أخرى.';
    }
  }
}
