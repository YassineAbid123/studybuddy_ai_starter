import '../../../../core/error/failure.dart';
import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';
import '../validators/auth_validators.dart';

class Register {
  const Register(this._repository);

  final AuthRepository _repository;

  Future<AppUser> call({
    required String displayName,
    required String email,
    required String password,
  }) {
    final nameError = AuthValidators.fullName(displayName);
    if (nameError != null) throw ValidationFailure(nameError);
    final emailError = AuthValidators.email(email);
    if (emailError != null) throw ValidationFailure(emailError);
    final passwordError = AuthValidators.password(password);
    if (passwordError != null) throw ValidationFailure(passwordError);
    return _repository.register(
      displayName: displayName.trim(),
      email: email.trim().toLowerCase(),
      password: password,
    );
  }
}
