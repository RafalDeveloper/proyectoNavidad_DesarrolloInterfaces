import '../models/jugador.dart';
import '../repositories/jugador_repository.dart';
import '../repositories/participacion_repository.dart';

// Estadísticas calculadas con los datos reales de Supabase.
class EstadisticasService {
  final JugadorRepository jugadores;
  final ParticipacionRepository participaciones;

  EstadisticasService(this.jugadores, this.participaciones);

  Future<void> mostrar() async {
    final listaJugadores = await jugadores.listar();
    final listaParticipaciones = await participaciones.listar();

    final victoriasTotales = listaParticipaciones.fold<int>(
      0,
      (suma, participacion) => suma + participacion.victorias,
    );

    final niveles = listaJugadores.map((jugador) => jugador.nivel).toSet();

    final avanzados = listaJugadores
        .where((jugador) => jugador.nivel == 'avanzado')
        .map((jugador) => jugador.nombre)
        .toList();

    // Puntos totales de cada jugador, sumando todos sus torneos.
    final puntosPorJugador = <int, int>{};
    for (final participacion in listaParticipaciones) {
      puntosPorJugador[participacion.jugadorId] =
          (puntosPorJugador[participacion.jugadorId] ?? 0) +
          participacion.puntos;
    }

    final clasificacion = puntosPorJugador.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    print('');
    print('--- Estadísticas GameZone ---');
    print('Participaciones totales: ${listaParticipaciones.length}');
    print('Victorias totales: $victoriasTotales');
    print('Niveles de los jugadores: ${niveles.join(', ')}');
    print('Jugadores avanzados: ${avanzados.join(', ')}');
    print('');
    print('Clasificación general:');

    var posicion = 1;
    for (final entrada in clasificacion) {
      final jugador = _buscarJugador(listaJugadores, entrada.key);
      print(
        '$posicion. ${jugador?.nombre ?? 'Jugador ${entrada.key}'}: '
        '${entrada.value} puntos',
      );
      posicion++;
    }
  }

  Jugador? _buscarJugador(List<Jugador> lista, int id) {
    for (final jugador in lista) {
      if (jugador.id == id) return jugador;
    }
    return null;
  }
}
