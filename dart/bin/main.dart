import 'package:gamezone/menu/menu_principal.dart';
import 'package:gamezone/repositories/jugador_repository.dart';
import 'package:gamezone/repositories/participacion_repository.dart';
import 'package:gamezone/repositories/torneo_repository.dart';
import 'package:gamezone/services/estadisticas_service.dart';
import 'package:gamezone/services/supabase_service.dart';

Future<void> main() async {
  try {
    final servicio = SupabaseService();
    await servicio.conectar();

    final jugadores = JugadorRepository(servicio.client);
    final torneos = TorneoRepository(servicio.client);
    final participaciones = ParticipacionRepository(servicio.client);
    final estadisticas = EstadisticasService(jugadores, participaciones);

    final menu = MenuPrincipal(
      jugadores,
      torneos,
      participaciones,
      estadisticas,
    );

    await menu.mostrar();
  } catch (error) {
    print('No se ha podido conectar con Supabase.');
    print('Revisa config.json y tu conexión a internet.');
    print('Detalle: $error');
  }
}
