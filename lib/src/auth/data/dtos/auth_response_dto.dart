import 'package:prodsc/src/auth/data/dtos/user_dto.dart';

class AuthResponseDto {
  final bool success;
  final String token;
  final UserDto user;
  final String message;

  AuthResponseDto({
    required this.success,
    required this.token,
    required this.user,
    required this.message,
  });

  factory AuthResponseDto.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;
    return AuthResponseDto(
      success: json['success'] as bool,
      token: data['token'] as String,
      user: UserDto.fromJson(data['user'] as Map<String, dynamic>),
      message: json['message'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': {
        'token': token,
        'user': user.toJson(),
      },
      'message': message,
    };
  }
}
