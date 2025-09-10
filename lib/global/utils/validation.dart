//validation.dart

class ValidationUtils {
  // Regex for email validation
  static final RegExp _emailRegex = RegExp(
    r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
  );

  // Regex for password validation
  static final RegExp _passwordRegex = RegExp(
    r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@$!%*?&]{6,15}$',
  );

  // Regex for phone number validation (must be exactly 10 digits)
  static final RegExp _phoneRegex = RegExp(
    r'^[0-9]{10}$', // Exactly 10 digits
  );

  /// Validates if the given [email] is valid
  static bool isValidEmail(String email) => _emailRegex.hasMatch(email);

  /// Validates if the given [password] meets the requirements
  static bool isValidPassword(String password) {
    return password.length >= 6 && password.length <= 15 && _passwordRegex.hasMatch(password);
  }

  /// Validates if the given [phone] number is valid (10 digits)
  static bool isValidPhone(String phone) => _phoneRegex.hasMatch(phone);

  /// Returns an error message for invalid email or null if valid
  static String? validateEmail(String? email) {
    if (email == null || email.isEmpty) return 'Email is required';
    if (!isValidEmail(email)) return 'Please enter a valid email address';
    return null;
  }

  /// Returns an error message for invalid password or null if valid
  static String? validatePassword(String? password) {
    if (password == null || password.isEmpty) return 'Password is required';
    if (!isValidPassword(password)) {
      return 'Password must be 6-15 characters long and include:\n• At least one letter\n• At least one number';
    }
    return null;
  }

  /// Returns an error message for invalid phone number or null if valid
  static String? validatePhone(String? phone) {
    if (phone == null || phone.isEmpty) return 'Phone number is required';
    if (!isValidPhone(phone)) return 'Please enter a valid 10-digit phone number';
    return null;
  }

  /// Returns an error message for invalid name or null if valid
  static String? validateName(String? name) {
    if (name == null || name.isEmpty) return 'Name is required';
    if (name.length < 2) return 'Name must be at least 2 characters long';
    return null;
  }

  /// Validates if the confirm password matches the given [password]
  static String? validateConfirmPassword(String? confirmPassword, String? password) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return 'Please confirm your password';
    }
    if (confirmPassword != password) return 'Passwords do not match';
    return null;
  }
}