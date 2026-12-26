import 'entidad.dart';

class Torneo extends Entidad {
  String _nombre;
  String _videojuego;
  String fechaInicio;
  String fechaFin;
  int _plazas;
  String _estado;

  Torneo({
    super.id,
    required String nombre,
    required String videojuego,
    required this.fechaInicio,
    required this.fechaFin,
    required int plazas,
    String estado = 'abierto',
  }) : _nombre = nombre.trim(),
       _videojuego = videojuego.trim(),
       _plazas = plazas,
       _estado = estado {
    if (_nombre.isEmpty) {
      throw ArgumentError('El nombre no puede estar vacío');
    }
    if (_videojuego.isEmpty) {
      throw ArgumentError('El videojuego no puede estar vacío');
    }
    if (_plazas <= 0) {
      throw ArgumentError('Las plazas tienen que ser más de 0');
    }
    if (!['abierto', 'en_curso', 'finalizado'].contains(_estado)) {
      throw ArgumentError('Estado no válido');
    }
    if (fechaFin.compareTo(fechaInicio) < 0) {
      throw ArgumentError(
        'La fecha de fin no puede ser antes que la de inicio',
      );
    }
  }

  String get nombre => _nombre;
  String get videojuego => _videojuego;
  int get plazas => _plazas;
  String get estado => _estado;

  set plazas(int valor) {
    if (valor <= 0) {
      throw ArgumentError('Las plazas tienen que ser más de 0');
    }
    _plazas = valor;
  }

  set estado(String valor) {
    if (!['abierto', 'en_curso', 'finalizado'].contains(valor)) {
      throw ArgumentError('Estado no válido');
    }
    _estado = valor;
  }

  factory Torneo.fromMap(Map<String, dynamic> mapa) {
    return Torneo(
      id: mapa['id'] as int?,
      nombre: mapa['nombre'] as String,
      videojuego: mapa['videojuego'] as String,
      fechaInicio: mapa['fecha_inicio'].toString(),
      fechaFin: mapa['fecha_fin'].toString(),
      plazas: mapa['plazas'] as int,
      estado: mapa['estado'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'nombre': _nombre,
      'videojuego': _videojuego,
      'fecha_inicio': fechaInicio,
      'fecha_fin': fechaFin,
      'plazas': _plazas,
      'estado': _estado,
    };
  }

  @override
  String resumen() => '$id. $_nombre ($_videojuego) - $_estado';
}
