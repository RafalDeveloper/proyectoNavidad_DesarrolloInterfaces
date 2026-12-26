import 'package:supabase/supabase.dart';

import '../models/participacion.dart';

// Aquí van las operaciones con la tabla participaciones.
class ParticipacionRepository {
  final SupabaseClient client;

  ParticipacionRepository(this.client);

  Future<List<Participacion>> listar() async {
    final datos = await client
        .from('participaciones')
        .select()
        .order('puntos', ascending: false);
    return datos
        .map((fila) => Participacion.fromMap(Map<String, dynamic>.from(fila)))
        .toList();
  }

  Future<Participacion?> buscarPorId(int id) async {
    final fila = await client
        .from('participaciones')
        .select()
        .eq('id', id)
        .maybeSingle();
    if (fila == null) return null;
    return Participacion.fromMap(fila);
  }

  // Clasificación de un torneo, de más a menos puntos.
  Future<List<Participacion>> clasificacion(int torneoId) async {
    final datos = await client
        .from('participaciones')
        .select()
        .eq('torneo_id', torneoId)
        .order('puntos', ascending: false)
        .order('victorias', ascending: false);
    return datos
        .map((fila) => Participacion.fromMap(Map<String, dynamic>.from(fila)))
        .toList();
  }

  Future<List<Participacion>> porJugador(int jugadorId) async {
    final datos = await client
        .from('participaciones')
        .select()
        .eq('jugador_id', jugadorId)
        .order('puntos', ascending: false);
    return datos
        .map((fila) => Participacion.fromMap(Map<String, dynamic>.from(fila)))
        .toList();
  }

  Future<Participacion> insertar(Participacion participacion) async {
    final fila = await client
        .from('participaciones')
        .insert(participacion.toMap()..remove('id'))
        .select()
        .single();
    return Participacion.fromMap(fila);
  }

  Future<Participacion> actualizar(Participacion participacion) async {
    if (participacion.id == null) {
      throw ArgumentError('La participación no tiene id');
    }
    final fila = await client
        .from('participaciones')
        .update(participacion.toMap()..remove('id'))
        .eq('id', participacion.id!)
        .select()
        .single();
    return Participacion.fromMap(fila);
  }

  // Reto: suma un resultado y guarda el cambio en Supabase.
  Future<Participacion> registrarResultado(int id, String resultado) async {
    final participacion = await buscarPorId(id);
    if (participacion == null) {
      throw ArgumentError('No existe la participación $id');
    }
    participacion.registrarResultado(resultado);
    return actualizar(participacion);
  }

  Future<void> eliminar(int id) async {
    await client.from('participaciones').delete().eq('id', id);
  }
}
