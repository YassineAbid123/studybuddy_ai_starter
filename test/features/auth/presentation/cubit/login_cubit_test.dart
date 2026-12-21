import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:study_buddy_ai_starter/core/error/failure.dart';
import 'package:study_buddy_ai_starter/features/auth/domain/entities/app_user.dart';
import 'package:study_buddy_ai_starter/features/auth/domain/usecases/sign_in.dart';
import 'package:study_buddy_ai_starter/features/auth/presentation/cubit/login_cubit.dart';
import 'package:study_buddy_ai_starter/features/auth/presentation/cubit/login_state.dart';

class MockSignIn extends Mock implements SignIn {}

void main() {
  late MockSignIn signIn;

  setUp(() {
    signIn = MockSignIn();
  });

  blocTest<LoginCubit, LoginState>(
    'emits [loading, success] when sign in works',
    build: () {
      when(
        () => signIn(email: any(named: 'email'), password: any(named: 'password')),
      ).thenAnswer(
        (_) async => const AppUser(
          id: '1',
          email: 'yassine.abid@ipsas.tn',
          displayName: 'Yassine Abid',
        ),
      );
      return LoginCubit(signIn);
    },
    act: (cubit) => cubit.submit(
      email: 'yassine.abid@ipsas.tn',
      password: 'study123',
    ),
    expect: () => const [
      LoginState(status: LoginStatus.loading),
      LoginState(status: LoginStatus.success),
    ],
  );

  blocTest<LoginCubit, LoginState>(
    'emits [loading, failure] when credentials are wrong',
    build: () {
      when(
        () => signIn(email: any(named: 'email'), password: any(named: 'password')),
      ).thenThrow(const AuthFailure('E-mail ou mot de passe incorrect.'));
      return LoginCubit(signIn);
    },
    act: (cubit) => cubit.submit(
      email: 'yassine.abid@ipsas.tn',
      password: 'mauvais',
    ),
    expect: () => const [
      LoginState(status: LoginStatus.loading),
      LoginState(
        status: LoginStatus.failure,
        errorMessage: 'E-mail ou mot de passe incorrect.',
      ),
    ],
  );
}
