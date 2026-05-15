// ─── Auth Events ───────────────────────────────────────────────
// Represents all possible user-triggered actions for authentication.

abstract class AuthEvent {}

// Fired when the user submits the Sign Up form
class SignUpRequested extends AuthEvent {
  final String email;
  final String password;

  SignUpRequested(this.email, this.password);
}

// Fired when the user submits the Sign In form
class SignInRequested extends AuthEvent {
  final String email;
  final String password;

  SignInRequested(this.email, this.password);
}

// Fired when the user taps the Sign Out button
class SignOutRequested extends AuthEvent {}
