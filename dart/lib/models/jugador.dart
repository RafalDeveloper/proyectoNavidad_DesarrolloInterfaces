import 'entidad.dart';

class Jugador extends Entidad {
  String _nombre;
  String _nickname;
  String _email;
  String _nivel;
  String fechaRegistro;

  Jugador({
    super.id,
    required String nombre,
    required String nickname,
    required String email,
    String nivel = 'principiante',
    this.fechaRegistro = '',
  }) : _nombre = nombre.trim(),
       _nickname = nickname.trim(),
       _email = email.trim(),
       _nivel = nivel {
    if (_nombre.isEmpty) {
      throw ArgumentError('El nombre no puede estar vacío');
    }
    if (_nickname.isEmpty) {
      throw ArgumentError('El nickname no puede estar vacío');
    }
    if (!_email.contains('@')) {
      throw ArgumentError('El email no es válido');
    }
    if (!['principiante', 'intermedio', 'avanzado'].contains(_nivel)) {
      throw ArgumentError('Nivel no válido');
    }
  }

  String get nombre => _nombre;
  String get nickname => _nickname;
  String get email => _email;
  String get nivel => _nivel;

  set nombre(String valor) {
    if (valor.trim().isEmpty) {
      throw ArgumentError('El nombre no puede estar vacío');
    }
    _nombre = valor.trim();
  }

  set nivel(String valor) {
    if (!['principiante', 'intermedio', 'avanzado'].contains(valor)) {
      throw ArgumentError('Nivel no válido');
    }
    _nivel = valor;
  }

  factory Jugador.fromMap(Map<String, dynamic> mapa) {
    return Jugador(
      id: mapa['id'] as int?,
      nombre: mapa['nombre'] as String,
      nickname: mapa['nickname'] as String,
      email: mapa['email'] as String,
      nivel: mapa['nivel'] as String,
      fechaRegistro: mapa['fecha_registro']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'nombre': _nombre,
      'nickname': _nickname,
      'email': _email,
      'nivel': _nivel,
    };
  }

  @override
  String resumen() => '$id. $_nombre ($_nickname) - $_nivel';
}
