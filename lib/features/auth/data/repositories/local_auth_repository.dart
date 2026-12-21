import 'dart:async';

import '../../../../core/error/failure.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';

class LocalAuthRepository implements AuthRepository {
  LocalAuthRepository() {
    _users['yassine.abid@ipsas.tn'] = _LocalAccount(
      id: 'local-yassine',
      email: 'yassine.abid@ipsas.tn',
      password: 'study123',
      displayName: 'Yassine Abid',
    );
  }

  final _controller = StreamController<AppUser?>.broadcast();
  final Map<String, _LocalAccount> _users = {};
  AppUser? _current;

  @override
  AppUser? get currentUser => _current;

  @override
  Stream<AppUser?> authStateChanges() async* {
    yield _current;
    yield* _controller.stream;
  }

  @override
  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final account = _users[email];
    if (account == null || account.password != password) {
      throw const AuthFailure('E-mail ou mot de passe incorrect.');
    }
    _current = account.toUser();
    _controller.add(_current);
    return _current!;
  }

  @override
  Future<AppUser> register({
    required String displayName,
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    if (_users.containsKey(email)) {
      throw const AuthFailure('Cet e-mail est déjà utilisé.');
    }
    final account = _LocalAccount(
      id: 'local-${_users.length + 1}',
      email: email,
      password: password,
      displayName: displayName,
    );
    _users[email] = account;
    _current = account.toUser();
    _controller.add(_current);
    return _current!;
  }

  @override
  Future<void> signOut() async {
    _current = null;
    _controller.add(null);
  }
}

class _LocalAccount {
  const _LocalAccount({
    required this.id,
    required this.email,
    required this.password,
    required this.displayName,
  });

  final String id;
  final String email;
  final String password;
  final String displayName;

  AppUser toUser() => AppUser(id: id, email: email, displayName: displayName);
}
