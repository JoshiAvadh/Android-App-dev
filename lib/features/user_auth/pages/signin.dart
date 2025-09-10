//signin.dart

import 'package:doseup/features/user_auth/pages/signup.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:doseup/config/theme.dart';
import 'package:doseup/features/user_auth/home/home.dart';
import 'package:doseup/global/widgets/form_container.dart';
import 'package:doseup/global/widgets/toast.dart';
import 'package:doseup/global/utils/validation.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  bool _isLoading = false;
  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _validateInputs() {
    setState(() {
      _emailError = null;
      _passwordError = null;

      if (_emailController.text.isEmpty) {
        _emailError = "Email is required";
      } else if (!ValidationUtils.isValidEmail(_emailController.text.trim())) {
        _emailError = "Invalid email format";
      }

      if (_passwordController.text.isEmpty) {
        _passwordError = "Password is required";
      }
    });
  }

  Future<void> _login() async {
    _validateInputs();
    if (_emailError != null || _passwordError != null) return;

    setState(() => _isLoading = true);

    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      if (userCredential.user != null) {
        if (!userCredential.user!.emailVerified) {
          ToastHelper.showWarningToast("Please verify your email first.");
          setState(() => _isLoading = false);
          return;
        }

        if (mounted) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const HomePage()),
                (route) => false,
          );
        }
      }
    } on FirebaseAuthException catch (e) {
      String message = _getErrorMessage(e.code);
      ToastHelper.showErrorToast(message);
      setState(() => _isLoading = false);
    } catch (e) {
      ToastHelper.showErrorToast("An unexpected error occurred. Please try again.");
      setState(() => _isLoading = false);
    }
  }

  String _getErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return "This Email is not registered.";
      case 'wrong-password':
      case 'invalid-credential':
        return "Invalid Email or Password.";
      case 'user-disabled':
        return "This account has been disabled.";
      case 'too-many-requests':
        return "Too many attempts. Please try again later.";
      case 'network-request-failed':
        return "Network error. Please check your connection.";
      default:
        return "An unexpected error occurred. Please try again.";
    }
  }

  Future<void> _resetPassword() async {
    final email = _emailController.text.trim();

    if (email.isEmpty) {
      ToastHelper.showWarningToast("Please enter your Email address.");
      return;
    }

    if (!ValidationUtils.isValidEmail(email)) {
      ToastHelper.showErrorToast("Please enter a valid Email address.");
      return;
    }

    try {
      final signInMethods = await _auth.fetchSignInMethodsForEmail(email);

      if (signInMethods.isEmpty) {
        ToastHelper.showErrorToast("Email is not registered.");
        return;
      }

      await _auth.sendPasswordResetEmail(email: email);
      ToastHelper.showSuccessToast("Password reset email sent. Please check your inbox.");
    } catch (e) {
      ToastHelper.showErrorToast("An error occurred. Please try again.");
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
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/namaste.png', width: 180, height: 180),
                  const SizedBox(height: 24),

                  Text(
                    "Welcome Back!",
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      color: AppTheme.primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "We're happy to see you again",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.neutralGray.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 32),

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
                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _login,
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                        "LOGIN",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ),

                  TextButton(
                    onPressed: _resetPassword,
                    child: Text(
                      "Forgot Password?",
                      style: TextStyle(color: AppTheme.primaryBlue),
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account?"),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignUpPage(),
                            ),
                          );
                        },
                        child: Text(
                          "Sign Up",
                          style: TextStyle(
                            color: AppTheme.primaryBlue,
                            fontWeight: FontWeight.bold,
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
      ),
    );
  }
}