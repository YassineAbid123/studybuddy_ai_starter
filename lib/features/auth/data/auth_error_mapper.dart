import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/error/failure.dart';

AuthFailure mapAuthException(FirebaseAuthException error) {
  switch (error.code) {
    case 'invalid-email':
      return const AuthFailure('Le format de l\'e-mail n\'est pas valide.');
    case 'user-disabled':
      return const AuthFailure('Ce compte a été désactivé.');
    case 'user-not-found':
    case 'wrong-password':
    case 'invalid-credential':
    case 'INVALID_LOGIN_CREDENTIALS':
      return const AuthFailure('E-mail ou mot de passe incorrect.');
    case 'email-already-in-use':
      return const AuthFailure('Cet e-mail est déjà utilisé.');
    case 'weak-password':
      return const AuthFailure('Le mot de passe est trop faible.');
    case 'too-many-requests':
      return const AuthFailure('Trop de tentatives. Attends un moment.');
    case 'network-request-failed':
      return const AuthFailure('Pas de connexion. Réessaie.');
    case 'operation-not-allowed':
      return const AuthFailure('La connexion par e-mail n\'est pas activée.');
    default:
      return const AuthFailure('La connexion a échoué. Réessaie.');
  }
}
