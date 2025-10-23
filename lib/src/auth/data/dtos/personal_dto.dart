import 'package:prodsc/src/auth/data/dtos/cargo_dto.dart';

class PersonalDto {
  final String nombre;
  final String apellido;
  final String email;
  final CargoDto cargo;

  PersonalDto({
    required this.nombre,
    required this.apellido,
    required this.email,
    required this.cargo,
  });

  factory PersonalDto.fromJson(Map<String, dynamic> json) {
    return PersonalDto(
      nombre: json['nombre'] as String,
      apellido: json['apellido'] as String,
      email: json['email'] as String,
      cargo: CargoDto.fromJson(json['cargo'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'apellido': apellido,
      'email': email,
      'cargo': cargo.toJson(),
    };
  }
}
