//signup.dart

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:doseup/config/theme.dart';
import 'package:doseup/features/user_auth/pages/signin.dart';
import 'package:doseup/features/user_auth/pages/verify.dart';
import 'package:doseup/features/user_auth/firebase/firebase_auth.dart';
import 'package:doseup/global/widgets/form_container.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();

  final FirebaseAuthService _authService = FirebaseAuthService();

  bool _isLoading = false;
  String? _emailError, _passwordError, _fullNameError, _mobileError;

  // Validate Full Name
  bool _validateFullName(String fullName) {
    return fullName.isNotEmpty;
  }

  // Validate Mobile Number (checking both length and numeric value)
  bool _validateMobile(String mobile) {
    final regex = RegExp(r'^[0-9]{10}$'); // Ensures it is a 10-digit number
    return regex.hasMatch(mobile);
  }

  // Validate Email
  bool _validateEmail(String email) {
    final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    return regex.hasMatch(email);
  }

  // Validate Password
  bool _validatePassword(String password) {
    return password.length >= 6 && password.length <= 15;
  }

  Future<void> _validateInputs() async {
    setState(() {
      _emailError = _passwordError = _fullNameError = _mobileError = null;

      // Basic validation first
      if (_fullNameController.text.isEmpty) {
        _fullNameError = "Full Name is required";
      }

      if (_mobileController.text.isEmpty) {
        _mobileError = "Mobile number is required";
      } else if (!_validateMobile(_mobileController.text.trim())) {
        _mobileError = "Invalid mobile number";
      }

      if (_emailController.text.isEmpty) {
        _emailError = "Email is required";
      } else if (!_validateEmail(_emailController.text.trim())) {
        _emailError = "Invalid email format";
      }

      if (_passwordController.text.isEmpty) {
        _passwordError = "Password is required";
      } else if (!_validatePassword(_passwordController.text.trim())) {
        _passwordError = "Password must be between 6 and 15 characters";
      }
    });

    // Only check uniqueness if basic validation passed
    if (_emailError == null) {
      try {
        // Check email uniqueness
        String email = _emailController.text.trim();
        var userCredential = await FirebaseAuth.instance.fetchSignInMethodsForEmail(email);
        if (userCredential.isNotEmpty) {
          setState(() {
            _emailError = "This email is already registered.";
          });
        }
      } catch (e) {
        print("Error during validation: $e");
      }
    }
  }

  Future<void> _signUp() async {
    await _validateInputs();
    if (_emailError != null || _passwordError != null || _fullNameError != null || _mobileError != null) return;

    setState(() => _isLoading = true);

    try {
      // Proceed with Firebase signup
      User? user = await _authService.signUpWithEmailAndPassword(
        _emailController.text.trim(),
        _passwordController.text.trim(),
        _fullNameController.text.trim(),
        _mobileController.text.trim(),
      );

      if (user != null) {
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const VerifyEmailPage()),
        );
      }
    } catch (e) {
      setState(() {
        // Check if the error message contains the specific text
        if (e.toString().contains("email address is already in use")) {
          _emailError = "The email address is already in use by another account.";
        } else {
          _emailError = "An unexpected error occurred. Please try again.";
        }
      });
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/handshake.png', width: 180, height: 180),
                const SizedBox(height: 24),
                Text(
                  "Create Account",
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: AppTheme.primaryBlue,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Join DoseUp and take control of your health!",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppTheme.neutralGray.withOpacity(0.7),
                  ),
                ),
                const SizedBox(height: 32),

                // Full Name Field
                FormContainerWidget(
                  controller: _fullNameController,
                  hintText: "Full Name",
                  labelText: "Full Name",
                  inputType: TextInputType.name,
                  textColor: AppTheme.textDark,
                ),
                if (_fullNameError != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8, left: 12),
                    child: Text(
                      _fullNameError!,
                      style: TextStyle(
                        color: AppTheme.errorRed,
                        fontSize: 13,
                      ),
                    ),
                  ),
                const SizedBox(height: 16),

                // Mobile Number Field
                FormContainerWidget(
                  controller: _mobileController,
                  hintText: "Mobile Number",
                  labelText: "Mobile Number",
                  inputType: TextInputType.phone,
                  textColor: AppTheme.textDark,
                ),
                if (_mobileError != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8, left: 12),
                    child: Text(
                      _mobileError!,
                      style: TextStyle(
                        color: AppTheme.errorRed,
                        fontSize: 13,
                      ),
                    ),
                  ),
                const SizedBox(height: 16),

                // Email Field
                FormContainerWidget(
                  controller: _emailController,
                  hintText: "Email",
                  labelText: "Email",
                  inputType: TextInputType.emailAddress,
                  textColor: AppTheme.textDark,
                ),
                if (_emailError != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8, left: 12),
                    child: Text(
                      _emailError!,
                      style: TextStyle(
                        color: AppTheme.errorRed,
                        fontSize: 13,
                      ),
                    ),
                  ),
                const SizedBox(height: 16),

                // Password Field
                FormContainerWidget(
                  controller: _passwordController,
                  hintText: "Password",
                  labelText: "Password",
                  isPasswordField: true,
                  textColor: AppTheme.textDark,
                ),
                if (_passwordError != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8, left: 12),
                    child: Text(
                      _passwordError!,
                      style: TextStyle(
                        color: AppTheme.errorRed,
                        fontSize: 13,
                      ),
                    ),
                  ),
                const SizedBox(height: 32),

                // Sign Up Button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _signUp,
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                      "SIGN UP",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Already have an account?
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Already have an account?"),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const SignInPage()),
                        );
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(
                          color: AppTheme.primaryBlue,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}