import 'package:prodsc/src/auth/domain/entities/personal_entity.dart';

class UserEntity {
  final int idUsuario;
  final String uuid;
  final String username;
  final int idPersonal;
  final PersonalEntity personal;

  UserEntity({
    required this.idUsuario,
    required this.uuid,
    required this.username,
    required this.idPersonal,
    required this.personal,
  });
}
