/// Reusable form validators for authentication screens.
abstract final class AuthValidators {
  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final RegExp _upperRegex = RegExp(r'[A-Z]');
  static final RegExp _lowerRegex = RegExp(r'[a-z]');
  static final RegExp _digitRegex = RegExp(r'\d');

  static String? validateName(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Please enter your full name.';
    if (text.length < 2) return 'Name must be at least 2 characters.';
    return null;
  }

  static String? validateEmail(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Please enter your email address.';
    if (!_emailRegex.hasMatch(text)) {
      return 'Please enter a valid email address.';
    }
    return null;
  }

  static String? validateLoginPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password.';
    }
    return null;
  }

  static String? validateNewPassword(String? value) {
    final text = value ?? '';
    if (text.isEmpty) return 'Please create a password.';
    if (text.length < 8) return 'Password must be at least 8 characters.';
    if (!_upperRegex.hasMatch(text)) {
      return 'Include at least one uppercase letter.';
    }
    if (!_lowerRegex.hasMatch(text)) {
      return 'Include at least one lowercase letter.';
    }
    if (!_digitRegex.hasMatch(text)) {
      return 'Include at least one number.';
    }
    return null;
  }

  static String? validateConfirmPassword(String? value, String original) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password.';
    }
    if (value != original) return 'Passwords do not match.';
    return null;
  }
}
