class Contacto {
  final int? id;
  final String nombre;
  final String apellido;
  final String telefono;
  final String email;
  final String? domicilio;
  final String? fechaNacimiento;
  final String? genero;
  final int? usuarioId;

  Contacto({
    this.id,
    required this.nombre,
    required this.apellido,
    required this.telefono,
    required this.email,
    this.domicilio,
    this.fechaNacimiento,
    this.genero,
    this.usuarioId,
  });

  factory Contacto.fromJson(Map<String, dynamic> json) {
    return Contacto(
      id: json['id'],
      nombre: json['nombre'],
      apellido: json['apellido'],
      telefono: json['telefono'],
      email: json['email'],
      domicilio: json['domicilio'],
      fechaNacimiento: json['fechaNacimiento'],
      genero: json['genero'],
      usuarioId: json['usuarioId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id ?? 0,
      'nombre': nombre,
      'apellido': apellido,
      'telefono': telefono,
      'email': email,
      'domicilio': domicilio,
      'fechaNacimiento': fechaNacimiento,
      'genero': genero,
      'usuarioId': usuarioId,
    };
  }
}