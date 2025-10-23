import 'package:prodsc/src/auth/domain/entities/user_entity.dart';

class AuthResponseEntity {
  final bool success;
  final String token;
  final UserEntity user;
  final String message;

  AuthResponseEntity({
    required this.success,
    required this.token,
    required this.user,
    required this.message,
  });
}
