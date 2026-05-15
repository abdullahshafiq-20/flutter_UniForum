import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';
import '../../../services/repositories/auth_repository.dart';

// ─── Auth BLoC ─────────────────────────────────────────────────
// Handles all authentication logic: sign up, sign in, sign out.
// Validates inputs BEFORE calling the repository.
// Shows AuthLoading while waiting for Firebase.

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;

  AuthBloc(this.repository) : super(AuthInitial()) {
    on<SignUpRequested>(_signUp);
    on<SignInRequested>(_signIn);
    on<SignOutRequested>(_signOut);
  }

  // ── Sign Up ──────────────────────────────────────────────────
  Future<void> _signUp(
    SignUpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    // Validation before hitting Firebase
    if (event.email.isEmpty || event.password.isEmpty) {
      emit(AuthError('Email and password are required'));
      return;
    }

    try {
      final user = await repository.signUp(event.email, event.password);
      emit(AuthSuccess(user.email ?? ''));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  // ── Sign In ──────────────────────────────────────────────────
  Future<void> _signIn(
    SignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    if (event.email.isEmpty || event.password.isEmpty) {
      emit(AuthError('Email and password are required'));
      return;
    }

    try {
      final user = await repository.signIn(event.email, event.password);
      emit(AuthSuccess(user.email ?? ''));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  // ── Sign Out ─────────────────────────────────────────────────
  Future<void> _signOut(
    SignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await repository.signOut();
    emit(AuthLoggedOut());
  }
}
