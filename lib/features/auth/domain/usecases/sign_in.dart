import '../../../../core/error/failure.dart';
import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';
import '../validators/auth_validators.dart';

class SignIn {
  const SignIn(this._repository);

  final AuthRepository _repository;

  Future<AppUser> call({required String email, required String password}) {
    final emailError = AuthValidators.email(email);
    if (emailError != null) throw ValidationFailure(emailError);
    final passwordError = AuthValidators.password(password);
    if (passwordError != null) throw ValidationFailure(passwordError);
    return _repository.signIn(
      email: email.trim().toLowerCase(),
      password: password,
    );
  }
}
