import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'core/di/injection.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var useFirebase = DefaultFirebaseOptions.isConfigured;
  if (useFirebase) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    if (DefaultFirebaseOptions.useAuthEmulator) {
      await FirebaseAuth.instance.useAuthEmulator(
        DefaultFirebaseOptions.emulatorHost,
        DefaultFirebaseOptions.emulatorPort,
      );
    }
  }
  await initDependencies(useFirebase: useFirebase);
  runApp(StudyBuddyApp());
}
