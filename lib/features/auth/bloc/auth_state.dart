// ─── Auth States ───────────────────────────────────────────────
// Represents every possible UI state for authentication.

abstract class AuthState {}

// Default state before any action
class AuthInitial extends AuthState {}

// Shows a loader while Firebase processes the request
class AuthLoading extends AuthState {}

// Emitted after successful sign up or sign in
class AuthSuccess extends AuthState {
  final String email;

  AuthSuccess(this.email);
}

// Emitted after user signs out
class AuthLoggedOut extends AuthState {}

// Emitted when an error occurs (validation or Firebase error)
class AuthError extends AuthState {
  final String message;

  AuthError(this.message);
}
