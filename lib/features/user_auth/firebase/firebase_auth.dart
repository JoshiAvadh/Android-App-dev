//firebase_auth.dart

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class FirebaseAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final DatabaseReference _database = FirebaseDatabase.instance.ref();

  // This flag helps us track if we're in the verification process
  bool isVerificationInProgress = false;

  // Sign up with email and password, store full name, phone number, and handle verification
  Future<User?> signUpWithEmailAndPassword(
      String email, String password, String fullName, String phoneNumber) async {
    try {
      // Create user with email and password
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = credential.user;

      if (user != null) {
        // Store the user's full name and phone number in Realtime Database
        await _database.child('users').child(user.uid).set({
          'fullName': fullName,
          'phoneNumber': phoneNumber,
          'email': email,
          'createdAt': ServerValue.timestamp,
        });

        // Mark verification in progress and send email verification
        isVerificationInProgress = true;
        await user.sendEmailVerification();

        // Start a timer to automatically delete unverified users after 24 hours
        Future.delayed(const Duration(hours: 24), () async {
          await checkAndDeleteUnverifiedUser(user.uid);
        });
      }

      return user;
    } catch (e) {
      print("Error during signup: $e");
      rethrow; // Rethrow the error so we can handle it in the UI
    }
  }

  // Check and delete unverified user after 24 hours
  Future<void> checkAndDeleteUnverifiedUser(String uid) async {
    try {
      // Get fresh user data
      User? user = _auth.currentUser;
      await user?.reload();

      // If user still exists and is not verified, delete them
      if (user != null && !user.emailVerified) {
        // Remove from Realtime Database first
        await _database.child('users').child(uid).remove();
        // Then delete auth user
        await user.delete();
        isVerificationInProgress = false;
      }
    } catch (e) {
      print("Error checking/deleting unverified user: $e");
    }
  }

  // Complete the registration after email verification
  Future<bool> completeRegistration() async {
    try {
      User? user = _auth.currentUser;
      await user?.reload();

      if (user != null && user.emailVerified) {
        // Update verified status in Realtime Database
        await _database.child('users').child(user.uid).update({
          'emailVerified': true,
          'verifiedAt': ServerValue.timestamp,
        });

        isVerificationInProgress = false;
        return true;
      }
      return false;
    } catch (e) {
      print("Error completing registration: $e");
      return false;
    }
  }

  // Check if the email is verified
  Future<bool> isEmailVerified() async {
    try {
      User? user = _auth.currentUser;
      await user?.reload();
      return user?.emailVerified ?? false;
    } catch (e) {
      print("Error checking email verification: $e");
      return false;
    }
  }

  // Send email verification if not verified yet
  Future<void> sendEmailVerification() async {
    try {
      User? user = _auth.currentUser;
      if (user != null && !user.emailVerified) {
        await user.sendEmailVerification();
      }
    } catch (e) {
      print("Error sending verification email: $e");
    }
  }

  // Retrieve the user's full name and phone number from Realtime Database
  Future<Map<String, String>> getUserDetails(String uid) async {
    try {
      final snapshot = await _database.child('users').child(uid).get();

      if (snapshot.exists) {
        final data = snapshot.value as Map<dynamic, dynamic>;
        return {
          'fullName': data['fullName'] ?? "No name available",
          'phoneNumber': data['phoneNumber'] ?? "No phone number available",
        };
      } else {
        return {
          'fullName': "No name available",
          'phoneNumber': "No phone number available",
        };
      }
    } catch (e) {
      print("Error fetching user details: $e");
      return {
        'fullName': "Error fetching name",
        'phoneNumber': "Error fetching phone number",
      };
    }
  }

  // Check if the username is available in Realtime Database
  Future<bool> isUsernameAvailable(String username) async {
    try {
      final snapshot = await _database.child('users')
          .orderByChild('username')
          .equalTo(username)
          .get();

      return !snapshot.exists; // Returns true if username is available
    } catch (e) {
      print("Error checking username availability: $e");
      return false;
    }
  }
}