import 'package:prodsc/src/auth/domain/entities/cargo_entity.dart';

class PersonalEntity {
  final String nombre;
  final String apellido;
  final String email;
  final CargoEntity cargo;

  PersonalEntity({
    required this.nombre,
    required this.apellido,
    required this.email,
    required this.cargo,
  });
}
