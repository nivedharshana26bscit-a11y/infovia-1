/// Immutable model representing an authenticated Infovia user.
class AuthUser {
  const AuthUser({
    required this.name,
    required this.email,
  });

  final String name;
  final String email;
}
