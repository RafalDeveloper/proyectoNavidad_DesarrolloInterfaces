import 'entidad.dart';

class Participacion extends Entidad {
  int jugadorId;
  int torneoId;
  int _victorias;
  int _empates;
  int _derrotas;

  Participacion({
    super.id,
    required this.jugadorId,
    required this.torneoId,
    int victorias = 0,
    int empates = 0,
    int derrotas = 0,
  }) : _victorias = victorias,
       _empates = empates,
       _derrotas = derrotas {
    if (jugadorId <= 0 || torneoId <= 0) {
      throw ArgumentError('Jugador y torneo tienen que existir');
    }
    if (_victorias < 0 || _empates < 0 || _derrotas < 0) {
      throw ArgumentError('Los resultados no pueden ser negativos');
    }
  }

  int get victorias => _victorias;
  int get empates => _empates;
  int get derrotas => _derrotas;

  // Los puntos no se escriben a mano: salen de los resultados.
  int get puntos => _victorias * 3 + _empates;

  int get partidos => _victorias + _empates + _derrotas;

  // Reto: registrar un resultado y recalcular la clasificación.
  void registrarResultado(String resultado) {
    switch (resultado) {
      case 'victoria':
        _victorias++;
      case 'empate':
        _empates++;
      case 'derrota':
        _derrotas++;
      default:
        throw ArgumentError('Resultado no válido: $resultado');
    }
  }

  factory Participacion.fromMap(Map<String, dynamic> mapa) {
    return Participacion(
      id: mapa['id'] as int?,
      jugadorId: mapa['jugador_id'] as int,
      torneoId: mapa['torneo_id'] as int,
      victorias: mapa['victorias'] as int,
      empates: mapa['empates'] as int,
      derrotas: mapa['derrotas'] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'jugador_id': jugadorId,
      'torneo_id': torneoId,
      'victorias': _victorias,
      'empates': _empates,
      'derrotas': _derrotas,
    };
  }

  @override
  String resumen() =>
      'Jugador $jugadorId en torneo $torneoId: $puntos puntos '
      '($_victorias V, $_empates E, $_derrotas D)';
}
