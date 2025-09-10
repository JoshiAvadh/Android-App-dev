//verify_email_page.dart

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:doseup/features/user_auth/pages/signup.dart';
import 'package:doseup/global/widgets/toast.dart';
import 'package:doseup/features/user_auth/firebase/firebase_auth.dart';
import 'package:doseup/features/user_auth/pages/signin.dart';
import 'package:doseup/config/theme.dart';

class VerifyEmailPage extends StatefulWidget {
  const VerifyEmailPage({super.key});

  @override
  _VerifyEmailPageState createState() => _VerifyEmailPageState();
}

class _VerifyEmailPageState extends State<VerifyEmailPage> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseAuthService _authService = FirebaseAuthService();
  bool _isVerified = false;
  bool _isLoading = false;
  bool _canResendEmail = true;
  Timer? _timer;
  int _timeLeft = 30;

  @override
  void initState() {
    super.initState();
    _checkVerificationStatus();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _checkVerificationStatus() async {
    setState(() {
      _isLoading = true;
    });

    try {
      User? user = _auth.currentUser;
      await user?.reload();
      _isVerified = user?.emailVerified ?? false;

      if (_isVerified) {
        bool registrationComplete = await _authService.completeRegistration();

        if (registrationComplete) {
          ToastHelper.showToast("Email verified! Registration complete.");
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => SignInPage()),
          );
        } else {
          ToastHelper.showToast("Error completing registration. Please try again.");
        }
      }
    } catch (e) {
      ToastHelper.showToast("Error checking verification status.");
    }

    setState(() {
      _isLoading = false;
    });
  }

  void _startResendTimer() {
    setState(() {
      _canResendEmail = false;
      _timeLeft = 30;
    });

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft > 0) {
        setState(() {
          _timeLeft--;
        });
      } else {
        setState(() {
          _canResendEmail = true;
        });
        timer.cancel();
      }
    });
  }

  Future<void> _resendVerificationEmail() async {
    if (!_canResendEmail) return;

    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await user.sendEmailVerification();
        ToastHelper.showToast("Verification email sent again!");
        _startResendTimer();
      } else {
        ToastHelper.showToast("Error: No user found.");
      }
    } catch (e) {
      print("Error sending verification email: $e");
      ToastHelper.showToast("Error sending verification email.");
    }
  }

  Future<void> _verifyEmail() async {
    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    await _checkVerificationStatus();

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.primaryBlue),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => SignUpPage()),
            );
          },
        ),
      ),
      body: _isLoading
          ? const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
        ),
      )
          : SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  color: AppTheme.primaryBlue,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.mark_email_unread_outlined,
                  size: 60,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 40),
              const Text(
                "Check your email",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryBlue,
                  fontFamily: 'Roboto', // Using Roboto
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "We've sent a verification email to:\n${_auth.currentUser?.email ?? ''}",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                  height: 1.5,
                  fontFamily: 'Roboto', // Using Roboto
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: _verifyEmail,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryBlue,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Verify",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Roboto', // Using Roboto
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: _canResendEmail ? _resendVerificationEmail : null,
                style: TextButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(
                      color: _canResendEmail ? AppTheme.primaryBlue : Colors.grey,
                    ),
                  ),
                ),
                child: Text(
                  _canResendEmail
                      ? "Resend Email"
                      : "Wait ${_timeLeft}s to resend",
                  style: TextStyle(
                    color: _canResendEmail ? AppTheme.primaryBlue : Colors.grey,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Roboto', // Using Roboto
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                "Didn't receive the email? Check your spam folder",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 14,
                  fontFamily: 'Roboto', // Using Roboto
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}