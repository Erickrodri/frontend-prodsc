import 'package:prodsc/src/auth/data/dtos/personal_dto.dart';

class UserDto {
  final int idUsuario;
  final String uuid;
  final String username;
  final int idPersonal;
  final PersonalDto personal;

  UserDto({
    required this.idUsuario,
    required this.uuid,
    required this.username,
    required this.idPersonal,
    required this.personal,
  });

  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      idUsuario: json['id_usuario'] as int,
      uuid: json['uuid'] as String,
      username: json['username'] as String,
      idPersonal: json['id_personal'] as int,
      personal: PersonalDto.fromJson(json['personal'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_usuario': idUsuario,
      'uuid': uuid,
      'username': username,
      'id_personal': idPersonal,
      'personal': personal.toJson(),
    };
  }
}
