import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Projet Firebase personnel : studybuddy-yassine-abid.
/// Authentification e-mail / mot de passe, sans émulateur.
class DefaultFirebaseOptions {
  static const bool isConfigured = true;
  static const bool useAuthEmulator = false;
  static const String emulatorHost = '127.0.0.1';
  static const int emulatorPort = 9099;

  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        return web;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyB-EMsBvZSMF8enA2nVuIKmfrHSqhTFoqs',
    appId: '1:847565073809:web:eb24b9b6ba5cb3137b3e30',
    messagingSenderId: '847565073809',
    projectId: 'studybuddy-yassine-abid',
    authDomain: 'studybuddy-yassine-abid.firebaseapp.com',
    storageBucket: 'studybuddy-yassine-abid.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyB-EMsBvZSMF8enA2nVuIKmfrHSqhTFoqs',
    appId: '1:847565073809:web:eb24b9b6ba5cb3137b3e30',
    messagingSenderId: '847565073809',
    projectId: 'studybuddy-yassine-abid',
    storageBucket: 'studybuddy-yassine-abid.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyB-EMsBvZSMF8enA2nVuIKmfrHSqhTFoqs',
    appId: '1:847565073809:web:eb24b9b6ba5cb3137b3e30',
    messagingSenderId: '847565073809',
    projectId: 'studybuddy-yassine-abid',
    storageBucket: 'studybuddy-yassine-abid.firebasestorage.app',
    iosBundleId: 'com.example.studyBuddyAiStarter',
  );
}
