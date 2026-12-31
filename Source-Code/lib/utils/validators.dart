class PrivoraValidators {
  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Email is required';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v)) return 'Enter a valid email';
    return null;
  }

  static String? password(String? value) {
    if ((value ?? '').length < 8) return 'Password must be at least 8 characters';
    return null;
  }
}

