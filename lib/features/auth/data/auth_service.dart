import 'dart:convert';
import 'dart:math';

import '../domain/auth_user.dart';

/// Exception thrown when an authentication operation fails.
class AuthException implements Exception {
  const AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}

class _StoredCredential {
  const _StoredCredential({
    required this.user,
    required this.salt,
    required this.passwordHash,
  });

  final AuthUser user;
  final String salt;
  final String passwordHash;
}

/// Local authentication service with salted password hashing.
///
/// Designed as a clean abstraction that can later be backed by a remote API
/// without changing the presentation layer.
class AuthService {
  AuthService() {
    // Seed a demo account for convenient local testing.
    final salt = _generateSalt();
    _users['demo@infovia.app'] = _StoredCredential(
      user: const AuthUser(name: 'Infovia Demo', email: 'demo@infovia.app'),
      salt: salt,
      passwordHash: _hashPassword('Infovia@123', salt),
    );
  }

  final Map<String, _StoredCredential> _users = {};
  final Random _random = Random.secure();

  AuthUser? _currentUser;
  AuthUser? get currentUser => _currentUser;

  /// Signs in an existing user using email and password.
  Future<AuthUser> login({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final normalizedEmail = email.trim().toLowerCase();
    final record = _users[normalizedEmail];

    if (record == null ||
        _hashPassword(password, record.salt) != record.passwordHash) {
      throw const AuthException('Invalid email or password.');
    }

    _currentUser = record.user;
    return record.user;
  }

  /// Registers a new user account with a salted password hash.
  Future<AuthUser> register({
    required String name,
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final normalizedEmail = email.trim().toLowerCase();

    if (_users.containsKey(normalizedEmail)) {
      throw const AuthException('An account with this email already exists.');
    }

    final salt = _generateSalt();
    final user = AuthUser(name: name.trim(), email: normalizedEmail);
    _users[normalizedEmail] = _StoredCredential(
      user: user,
      salt: salt,
      passwordHash: _hashPassword(password, salt),
    );

    _currentUser = user;
    return user;
  }

  /// Requests a password reset link for an existing account.
  Future<void> sendPasswordReset({required String email}) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final normalizedEmail = email.trim().toLowerCase();

    if (!_users.containsKey(normalizedEmail)) {
      throw const AuthException('No account found with that email address.');
    }
  }

  /// Updates the signed-in user's profile information.
  Future<AuthUser> updateProfile({
    required String name,
    required String email,
    String phone = '',
    String bio = '',
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    final current = _currentUser;
    if (current == null) {
      throw const AuthException('No user is currently signed in.');
    }

    final oldEmail = current.email.trim().toLowerCase();
    final newEmail = email.trim().toLowerCase();
    if (newEmail != oldEmail && _users.containsKey(newEmail)) {
      throw const AuthException('An account with this email already exists.');
    }

    final record = _users.remove(oldEmail);
    final updated = current.copyWith(
      name: name.trim(),
      email: newEmail,
      phone: phone.trim(),
      bio: bio.trim(),
    );

    if (record != null) {
      _users[newEmail] = _StoredCredential(
        user: updated,
        salt: record.salt,
        passwordHash: record.passwordHash,
      );
    }

    _currentUser = updated;
    return updated;
  }

  /// Signs out the current user.
  void logout() {
    _currentUser = null;
  }

  String _generateSalt() {
    final bytes = List<int>.generate(16, (_) => _random.nextInt(256));
    return base64Url.encode(bytes);
  }

  /// Pure-Dart salted iterative hash so plaintext passwords are never stored.
  String _hashPassword(String password, String salt) {
    final input = utf8.encode('$salt::$password::infovia');
    var h1 = 0x6A09E667;
    var h2 = 0xBB67AE85;
    var h3 = 0x3C6EF372;
    var h4 = 0xA54FF53A;

    for (var round = 0; round < 1024; round++) {
      for (final b in input) {
        h1 = ((h1 ^ b) * 0x01000193) & 0xFFFFFFFF;
        h2 = ((h2 + h1 + round) * 0x85EBCA6B) & 0xFFFFFFFF;
        h3 = ((h3 ^ h2) * 0xC2B2AE35) & 0xFFFFFFFF;
        h4 = ((h4 + h3 + b) * 0x27D4EB2F) & 0xFFFFFFFF;
      }
    }

    return [h1, h2, h3, h4]
        .map((v) => v.toRadixString(16).padLeft(8, '0'))
        .join();
  }
}
