//firebase.dart

import 'package:firebase_core/firebase_core.dart';

class FirebaseConfig {

  static const apiKey = "AIzaSyBlnTWSrCMtTgaP_uae5OFDCnvyn8pBoh0";
  static const appId = "1:839008900932:web:b3cf1b12d4849f4d586911";
  static const messagingSenderId = "839008900932";
  static const projectId = "doseup-11";

  static FirebaseOptions get webOptions => FirebaseOptions(
    apiKey: apiKey,
    appId: appId,
    messagingSenderId: messagingSenderId,
    projectId: projectId,
  );
}