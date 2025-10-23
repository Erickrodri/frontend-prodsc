import 'package:prodsc/src/auth/data/dtos/auth_response_dto.dart';
import 'package:prodsc/src/auth/data/dtos/cargo_dto.dart';
import 'package:prodsc/src/auth/data/dtos/personal_dto.dart';
import 'package:prodsc/src/auth/data/dtos/user_dto.dart';
import 'package:prodsc/src/auth/domain/entities/auth_response_entity.dart';
import 'package:prodsc/src/auth/domain/entities/cargo_entity.dart';
import 'package:prodsc/src/auth/domain/entities/personal_entity.dart';
import 'package:prodsc/src/auth/domain/entities/user_entity.dart';

extension AuthResponseMapper on AuthResponseDto {
  AuthResponseEntity toEntity() {
    return AuthResponseEntity(
      success: success,
      token: token,
      user: user.toEntity(),
      message: message,
    );
  }
}

extension UserMapper on UserDto {
  UserEntity toEntity() {
    return UserEntity(
      idUsuario: idUsuario,
      uuid: uuid,
      username: username,
      idPersonal: idPersonal,
      personal: personal.toEntity(),
    );
  }
}

extension PersonalMapper on PersonalDto {
  PersonalEntity toEntity() {
    return PersonalEntity(
      nombre: nombre,
      apellido: apellido,
      email: email,
      cargo: cargo.toEntity(),
    );
  }
}

extension CargoMapper on CargoDto {
  CargoEntity toEntity() {
    return CargoEntity(
      nombre: nombre,
    );
  }
}
