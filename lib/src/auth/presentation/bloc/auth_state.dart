import 'package:prodsc/src/auth/domain/entities/auth_response_entity.dart';

sealed class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final AuthResponseEntity authResponse;

  AuthSuccess({required this.authResponse});
}

class AuthError extends AuthState {
  final String message;

  AuthError({required this.message});
}
