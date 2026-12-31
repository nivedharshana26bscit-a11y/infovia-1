/// Immutable model representing an authenticated Infovia user.
class AuthUser {
  const AuthUser({
    required this.name,
    required this.email,
    this.phone = '',
    this.bio = '',
  });

  final String name;
  final String email;
  final String phone;
  final String bio;

  AuthUser copyWith({
    String? name,
    String? email,
    String? phone,
    String? bio,
  }) {
    return AuthUser(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      bio: bio ?? this.bio,
    );
  }
}
