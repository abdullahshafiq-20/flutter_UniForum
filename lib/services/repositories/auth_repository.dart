import 'package:firebase_auth/firebase_auth.dart';
import '../firebase_auth_service.dart';

// ─── Auth Repository ───────────────────────────────────────────
// Sits between the BLoC and the FirebaseAuthService.
// This layer allows easy mocking in unit tests with Mockito.

class AuthRepository {
  final FirebaseAuthService authService;

  AuthRepository(this.authService);

  Future<User> signUp(String email, String password) {
    return authService.signUp(email, password);
  }

  Future<User> signIn(String email, String password) {
    return authService.signIn(email, password);
  }

  Future<void> signOut() {
    return authService.signOut();
  }

  User? getCurrentUser() {
    return authService.getCurrentUser();
  }
}
