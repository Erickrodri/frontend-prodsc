class CargoDto {
  final String nombre;

  CargoDto({
    required this.nombre,
  });

  factory CargoDto.fromJson(Map<String, dynamic> json) {
    return CargoDto(
      nombre: json['nombre'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
    };
  }
}
