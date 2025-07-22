class AppValidators {
  AppValidators._();

  static const String _requiredField = 'This field is required';
  static const String _invalidEmail = 'Enter a valid email';
  static const String _weakPassword = 'Strong password please';
  static const String _passwordMismatch = 'Passwords do not match';
  static const String _invalidUsername = 'Enter a valid username';
  static const String _invalidPhone = 'Enter numbers only';
  static const String _invalidPhoneLength = 'Phone number must be 11 digits';

  static bool _isNullOrEmpty(String? val) => val?.trim().isEmpty ?? true;

  static String? validateFullName(String? value) {
    return _isNullOrEmpty(value) ? _requiredField : null;
  }

  static String? validateUsername(String? value) {
    if (_isNullOrEmpty(value)) return _requiredField;

    final usernameRegex = RegExp(r'^[a-zA-Z0-9_.-]+$');
    return usernameRegex.hasMatch(value!.trim()) ? null : _invalidUsername;
  }

  static String? validatePhoneNumber(String? value) {
    if (_isNullOrEmpty(value)) return _requiredField;

    final phone = value!.trim();
    if (int.tryParse(phone) == null) return _invalidPhone;
    if (phone.length != 11) return _invalidPhoneLength;

    return null;
  }

  static String? validateEmail(String? value) {
    if (_isNullOrEmpty(value)) return _requiredField;

    final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
    return emailRegex.hasMatch(value!.trim()) ? null : _invalidEmail;
  }

  static String? validatePassword(String? value) {
    if (_isNullOrEmpty(value)) return _requiredField;

    final password = value!.trim();
    final passwordRegex = RegExp(r'^(?=.*[A-Za-z])(?=.*\d).{8,}$');
    return passwordRegex.hasMatch(password) ? null : _weakPassword;
  }

  static String? validateConfirmPassword(String? value, String? password) {
    if (_isNullOrEmpty(value)) return _requiredField;

    return value!.trim() == password?.trim() ? null : _passwordMismatch;
  }
}
