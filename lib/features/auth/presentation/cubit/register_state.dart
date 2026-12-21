import 'package:equatable/equatable.dart';

enum RegisterStatus { idle, loading, success, failure }

class RegisterState extends Equatable {
  const RegisterState({
    this.status = RegisterStatus.idle,
    this.errorMessage,
  });

  final RegisterStatus status;
  final String? errorMessage;

  bool get isLoading => status == RegisterStatus.loading;

  @override
  List<Object?> get props => [status, errorMessage];
}
