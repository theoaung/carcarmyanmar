import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Firebase Email/Password auth needs an email, but our app only collects
  // a phone number. We convert the phone into a fake, app-only email so we
  // can use Firebase's free Email/Password auth without changing the UI.
  String _phoneToFakeEmail(String phone) {
    final digitsOnly = phone.replaceAll(RegExp(r'[^0-9]'), '');
    return '$digitsOnly@carcarmyanmar.app';
  }

  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<String?> register({
    required String name,
    required String phone,
    required String password,
  }) async {
    try {
      final email = _phoneToFakeEmail(phone);
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await credential.user?.updateDisplayName(name);
      return null; // null = success
    } on FirebaseAuthException catch (e) {
      return _friendlyError(e);
    } catch (e) {
      return 'Something went wrong. Please try again.';
    }
  }

  Future<String?> login({
    required String phone,
    required String password,
  }) async {
    try {
      final email = _phoneToFakeEmail(phone);
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null; // null = success
    } on FirebaseAuthException catch (e) {
      return _friendlyError(e);
    } catch (e) {
      return 'Something went wrong. Please try again.';
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  String _friendlyError(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return 'This phone number is already registered.';
      case 'invalid-email':
        return 'Please enter a valid phone number.';
      case 'weak-password':
        return 'Password is too weak (use at least 6 characters).';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect phone number or password.';
      default:
        return e.message ?? 'Authentication failed. Please try again.';
    }
  }
}
