import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../auth_error_mapper.dart';

class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository(this._auth);

  final FirebaseAuth _auth;

  @override
  AppUser? get currentUser => _map(_auth.currentUser);

  @override
  Stream<AppUser?> authStateChanges() => _auth.userChanges().map(_map);

  @override
  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = _map(credential.user);
      if (user == null) {
        throw const AuthFailure('La connexion a échoué. Réessaie.');
      }
      return user;
    } on FirebaseAuthException catch (error) {
      throw mapAuthException(error);
    }
  }

  @override
  Future<AppUser> register({
    required String displayName,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final firebaseUser = credential.user;
      if (firebaseUser == null) {
        throw const AuthFailure('La création du compte a échoué. Réessaie.');
      }
      await firebaseUser.updateDisplayName(displayName);
      await firebaseUser.reload();
      final user = _map(_auth.currentUser);
      if (user == null) {
        throw const AuthFailure('La création du compte a échoué. Réessaie.');
      }
      return user;
    } on FirebaseAuthException catch (error) {
      throw mapAuthException(error);
    }
  }

  @override
  Future<void> signOut() => _auth.signOut();

  AppUser? _map(User? user) {
    if (user == null) return null;
    return AppUser(
      id: user.uid,
      email: user.email ?? '',
      displayName: user.displayName ?? '',
    );
  }
}
