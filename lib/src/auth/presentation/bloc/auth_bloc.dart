import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prodsc/src/auth/data/datasources/auth_datasource_remote.dart';
import 'package:prodsc/src/auth/domain/mappers/auth_mapper.dart';
import 'package:prodsc/src/auth/presentation/bloc/auth_event.dart';
import 'package:prodsc/src/auth/presentation/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthDataSourceRemote _authDataSource;

  AuthBloc(this._authDataSource) : super(AuthInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
  }

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    try {
      final dto = await _authDataSource.login(
        username: event.username,
        password: event.password,
      );

      final entity = dto.toEntity();

      emit(AuthSuccess(authResponse: entity));
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }
}
