//main.dart

import 'package:doseup/features/user_auth/cart/cart.dart';
import 'package:doseup/features/user_auth/wishlist/wishlist.dart';
import 'package:doseup/provider/cart_wishlist_provider.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:doseup/config/theme.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:doseup/features/user_auth/home/home.dart';
import 'package:doseup/features/user_auth/pages/signin.dart';
import 'package:doseup/features/user_auth/pages/signup.dart';
import 'package:doseup/features/user_auth/pages/verify.dart';
import 'package:doseup/features/splash_screen/splash_screen.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp();

  // Set persistence for Realtime Database (optional)
  FirebaseDatabase.instance.setPersistenceEnabled(true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartWishlistProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'DoseUp',
        theme: AppTheme.theme,
        home: const SplashScreenWrapper(),
        routes: {
          '/login': (context) => const SignInPage(),
          '/signup': (context) => const SignUpPage(),
          '/verify': (context) => const VerifyEmailPage(),
          '/home': (context) => const HomePage(),
          '/cart': (context) => const CartPage(),
          '/wishlist': (context) => const WishlistPage(),
        },
      ),
    );
  }
}

class SplashScreenWrapper extends StatefulWidget {
  const SplashScreenWrapper({super.key});

  @override
  State<SplashScreenWrapper> createState() => _SplashScreenWrapperState();
}

class _SplashScreenWrapperState extends State<SplashScreenWrapper> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const AuthCheck()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const SplashScreen();
  }
}

class AuthCheck extends StatelessWidget {
  const AuthCheck({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.data == null) {
          return const SignInPage(); // User is signed out, show SignInPage
        }
        if (!snapshot.data!.emailVerified) {
          return const VerifyEmailPage(); // Show verification page if email isn't verified
        }
        return const HomePage(); // Show HomePage if user is authenticated
      },
    );
  }
}