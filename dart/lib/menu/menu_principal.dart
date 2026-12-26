import 'package:supabase/supabase.dart';

import '../models/jugador.dart';
import '../models/participacion.dart';
import '../models/torneo.dart';
import '../repositories/jugador_repository.dart';
import '../repositories/participacion_repository.dart';
import '../repositories/torneo_repository.dart';
import '../services/estadisticas_service.dart';
import '../utils/consola.dart';

// Menú de consola de GameZone.
class MenuPrincipal {
  final JugadorRepository jugadores;
  final TorneoRepository torneos;
  final ParticipacionRepository participaciones;
  final EstadisticasService estadisticas;

  MenuPrincipal(
    this.jugadores,
    this.torneos,
    this.participaciones,
    this.estadisticas,
  );

  Future<void> mostrar() async {
    var salir = false;

    while (!salir) {
      print('');
      print('===== GameZone =====');
      print('1. Listar jugadores');
      print('2. Buscar jugador por nombre');
      print('3. Filtrar jugadores por nivel');
      print('4. Añadir jugador');
      print('5. Editar jugador');
      print('6. Eliminar jugador');
      print('7. Listar torneos');
      print('8. Filtrar torneos por estado');
      print('9. Añadir torneo');
      print('10. Cambiar estado de un torneo');
      print('11. Eliminar torneo');
      print('12. Ver clasificación de un torneo');
      print('13. Inscribir jugador en un torneo');
      print('14. Registrar resultado');
      print('15. Eliminar participación');
      print('16. Estadísticas');
      print('0. Salir');

      final opcion = leerEntero('Elige una opción: ');

      try {
        switch (opcion) {
          case 1:
            await _listarJugadores();
          case 2:
            await _buscarJugador();
          case 3:
            await _filtrarJugadores();
          case 4:
            await _anadirJugador();
          case 5:
            await _editarJugador();
          case 6:
            await _eliminarJugador();
          case 7:
            await _listarTorneos();
          case 8:
            await _filtrarTorneos();
          case 9:
            await _anadirTorneo();
          case 10:
            await _cambiarEstadoTorneo();
          case 11:
            await _eliminarTorneo();
          case 12:
            await _verClasificacion();
          case 13:
            await _inscribirJugador();
          case 14:
            await _registrarResultado();
          case 15:
            await _eliminarParticipacion();
          case 16:
            await estadisticas.mostrar();
          case 0:
            salir = true;
            print('Hasta luego.');
          default:
            print('Esa opción no existe.');
        }
      } on PostgrestException catch (error) {
        print('Error de Supabase: ${error.message}');
      } catch (error) {
        print('Error: $error');
      }
    }
  }

  Future<void> _listarJugadores() async {
    final lista = await jugadores.listar();
    if (lista.isEmpty) {
      print('No hay jugadores.');
      return;
    }
    for (final jugador in lista) {
      print(jugador.resumen());
    }
  }

  Future<void> _buscarJugador() async {
    final texto = leerTexto('Nombre a buscar: ');
    final lista = await jugadores.buscarPorNombre(texto);
    if (lista.isEmpty) {
      print('No se ha encontrado ningún jugador.');
      return;
    }
    for (final jugador in lista) {
      print(jugador.resumen());
    }
  }

  Future<void> _filtrarJugadores() async {
    final nivel = leerTexto('Nivel (principiante/intermedio/avanzado): ')
        .toLowerCase();
    final lista = await jugadores.filtrarPorNivel(nivel);
    if (lista.isEmpty) {
      print('No hay jugadores de ese nivel.');
      return;
    }
    for (final jugador in lista) {
      print(jugador.resumen());
    }
  }

  Future<void> _anadirJugador() async {
    final jugador = Jugador(
      nombre: leerTexto('Nombre: '),
      nickname: leerTexto('Nickname: '),
      email: leerTexto('Email: '),
      nivel: leerTexto('Nivel (principiante/intermedio/avanzado): ')
          .toLowerCase(),
    );
    final guardado = await jugadores.insertar(jugador);
    print('Jugador guardado: ${guardado.resumen()}');
  }

  Future<void> _editarJugador() async {
    await _listarJugadores();
    final id = leerEntero('Id del jugador a editar: ');
    final jugador = await jugadores.buscarPorId(id);
    if (jugador == null) {
      print('Ese jugador no existe.');
      return;
    }
    jugador.nombre = leerTexto('Nuevo nombre: ');
    jugador.nivel =
        leerTexto('Nuevo nivel (principiante/intermedio/avanzado): ')
            .toLowerCase();
    final guardado = await jugadores.actualizar(jugador);
    print('Jugador actualizado: ${guardado.resumen()}');
  }

  Future<void> _eliminarJugador() async {
    await _listarJugadores();
    final id = leerEntero('Id del jugador a eliminar: ');
    if (!confirmar('¿Seguro que quieres eliminarlo?')) return;
    await jugadores.eliminar(id);
    print('Jugador eliminado.');
  }

  Future<void> _listarTorneos() async {
    final lista = await torneos.listar();
    if (lista.isEmpty) {
      print('No hay torneos.');
      return;
    }
    for (final torneo in lista) {
      print(torneo.resumen());
    }
  }

  Future<void> _filtrarTorneos() async {
    final estado =
        leerTexto('Estado (abierto/en_curso/finalizado): ').toLowerCase();
    final lista = await torneos.filtrarPorEstado(estado);
    if (lista.isEmpty) {
      print('No hay torneos en ese estado.');
      return;
    }
    for (final torneo in lista) {
      print(torneo.resumen());
    }
  }

  Future<void> _anadirTorneo() async {
    final torneo = Torneo(
      nombre: leerTexto('Nombre del torneo: '),
      videojuego: leerTexto('Videojuego: '),
      fechaInicio: leerFecha('Fecha de inicio (2027-01-15): '),
      fechaFin: leerFecha('Fecha de fin (2027-01-20): '),
      plazas: leerEntero('Plazas: '),
    );
    final guardado = await torneos.insertar(torneo);
    print('Torneo guardado: ${guardado.resumen()}');
  }

  Future<void> _cambiarEstadoTorneo() async {
    await _listarTorneos();
    final id = leerEntero('Id del torneo: ');
    final torneo = await torneos.buscarPorId(id);
    if (torneo == null) {
      print('Ese torneo no existe.');
      return;
    }
    torneo.estado =
        leerTexto('Nuevo estado (abierto/en_curso/finalizado): ')
            .toLowerCase();
    final guardado = await torneos.actualizar(torneo);
    print('Torneo actualizado: ${guardado.resumen()}');
  }

  Future<void> _eliminarTorneo() async {
    await _listarTorneos();
    final id = leerEntero('Id del torneo a eliminar: ');
    if (!confirmar('¿Seguro que quieres eliminarlo?')) return;
    await torneos.eliminar(id);
    print('Torneo eliminado.');
  }

  Future<void> _verClasificacion() async {
    await _listarTorneos();
    final torneoId = leerEntero('Id del torneo: ');
    final lista = await participaciones.clasificacion(torneoId);
    if (lista.isEmpty) {
      print('Ese torneo todavía no tiene jugadores.');
      return;
    }

    var posicion = 1;
    for (final participacion in lista) {
      final jugador = await jugadores.buscarPorId(participacion.jugadorId);
      print('$posicion. ${jugador?.nombre ?? 'Jugador'} - '
          '${participacion.puntos} puntos '
          '(${participacion.victorias} V, ${participacion.empates} E, '
          '${participacion.derrotas} D) '
          '[participación ${participacion.id}]');
      posicion++;
    }
  }

  Future<void> _inscribirJugador() async {
    await _listarJugadores();
    final jugadorId = leerEntero('Id del jugador: ');
    await _listarTorneos();
    final torneoId = leerEntero('Id del torneo: ');

    final jugador = await jugadores.buscarPorId(jugadorId);
    final torneo = await torneos.buscarPorId(torneoId);
    if (jugador == null || torneo == null) {
      print('El jugador o el torneo no existe.');
      return;
    }
    if (torneo.estado != 'abierto') {
      print('Ese torneo no está abierto, no se puede inscribir.');
      return;
    }

    final inscritos = await participaciones.clasificacion(torneoId);
    if (inscritos.length >= torneo.plazas) {
      print('El torneo está completo, no quedan plazas.');
      return;
    }

    final guardada = await participaciones.insertar(
      Participacion(jugadorId: jugadorId, torneoId: torneoId),
    );
    print('Inscripción guardada con id ${guardada.id}.');
  }

  Future<void> _registrarResultado() async {
    await _verClasificacion();
    final id = leerEntero('Id de la participación: ');
    final resultado =
        leerTexto('Resultado (victoria/empate/derrota): ').toLowerCase();
    final guardada = await participaciones.registrarResultado(id, resultado);
    print('Resultado guardado. Ahora tiene ${guardada.puntos} puntos.');
  }

  Future<void> _eliminarParticipacion() async {
    await _verClasificacion();
    final id = leerEntero('Id de la participación a eliminar: ');
    if (!confirmar('¿Seguro que quieres eliminarla?')) return;
    await participaciones.eliminar(id);
    print('Participación eliminada.');
  }
}
