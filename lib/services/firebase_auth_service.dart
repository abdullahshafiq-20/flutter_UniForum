import 'package:firebase_auth/firebase_auth.dart';

// ─── Firebase Auth Service ─────────────────────────────────────
// Direct wrapper around FirebaseAuth SDK calls.
// The Repository sits above this and is what BLoC uses.

class FirebaseAuthService {
  final FirebaseAuth auth;

  FirebaseAuthService(this.auth);

  Future<User> signUp(String email, String password) async {
    final result = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    return result.user!;
  }

  Future<User> signIn(String email, String password) async {
    final result = await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return result.user!;
  }

  Future<void> signOut() async {
    await auth.signOut();
  }

  User? getCurrentUser() {
    return auth.currentUser;
  }
}
