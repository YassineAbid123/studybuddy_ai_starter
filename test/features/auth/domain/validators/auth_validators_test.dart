import 'package:flutter_test/flutter_test.dart';
import 'package:study_buddy_ai_starter/features/auth/domain/validators/auth_validators.dart';

void main() {
  test('rejects an empty email', () {
    expect(AuthValidators.email(''), 'L\'e-mail est obligatoire.');
  });

  test('rejects a malformed email', () {
    expect(AuthValidators.email('yassine'), 'Le format de l\'e-mail n\'est pas valide.');
  });

  test('accepts a valid email', () {
    expect(AuthValidators.email('yassine.abid@ipsas.tn'), isNull);
  });

  test('rejects a short password', () {
    expect(
      AuthValidators.password('123'),
      'Le mot de passe doit contenir au moins 6 caractères.',
    );
  });
}
