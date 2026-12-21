import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failure.dart';
import '../../domain/usecases/register.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this._register) : super(const RegisterState());

  final Register _register;

  Future<void> submit({
    required String displayName,
    required String email,
    required String password,
  }) async {
    if (state.isLoading) return;
    emit(const RegisterState(status: RegisterStatus.loading));
    try {
      await _register(
        displayName: displayName,
        email: email,
        password: password,
      );
      if (isClosed) return;
      emit(const RegisterState(status: RegisterStatus.success));
    } on Failure catch (failure) {
      if (isClosed) return;
      emit(
        RegisterState(
          status: RegisterStatus.failure,
          errorMessage: failure.message,
        ),
      );
    }
  }
}
