import 'package:supabase/supabase.dart';

import '../models/jugador.dart';

// Aquí van las operaciones con la tabla jugadores.
class JugadorRepository {
  final SupabaseClient client;

  JugadorRepository(this.client);

  Future<List<Jugador>> listar() async {
    final datos = await client.from('jugadores').select().order('nombre');
    return datos
        .map((fila) => Jugador.fromMap(Map<String, dynamic>.from(fila)))
        .toList();
  }

  Future<Jugador?> buscarPorId(int id) async {
    final fila = await client
        .from('jugadores')
        .select()
        .eq('id', id)
        .maybeSingle();
    if (fila == null) return null;
    return Jugador.fromMap(fila);
  }

  Future<List<Jugador>> buscarPorNombre(String texto) async {
    final datos = await client
        .from('jugadores')
        .select()
        .ilike('nombre', '%$texto%')
        .order('nombre');
    return datos
        .map((fila) => Jugador.fromMap(Map<String, dynamic>.from(fila)))
        .toList();
  }

  Future<List<Jugador>> filtrarPorNivel(String nivel) async {
    final datos = await client
        .from('jugadores')
        .select()
        .eq('nivel', nivel)
        .order('nombre');
    return datos
        .map((fila) => Jugador.fromMap(Map<String, dynamic>.from(fila)))
        .toList();
  }

  Future<List<Jugador>> ordenarPorNombre({bool ascendente = true}) async {
    final datos = await client
        .from('jugadores')
        .select()
        .order('nombre', ascending: ascendente);
    return datos
        .map((fila) => Jugador.fromMap(Map<String, dynamic>.from(fila)))
        .toList();
  }

  Future<Jugador> insertar(Jugador jugador) async {
    final fila = await client
        .from('jugadores')
        .insert(jugador.toMap()..remove('id'))
        .select()
        .single();
    return Jugador.fromMap(fila);
  }

  Future<Jugador> actualizar(Jugador jugador) async {
    if (jugador.id == null) {
      throw ArgumentError('El jugador no tiene id');
    }
    final fila = await client
        .from('jugadores')
        .update(jugador.toMap()..remove('id'))
        .eq('id', jugador.id!)
        .select()
        .single();
    return Jugador.fromMap(fila);
  }

  Future<void> eliminar(int id) async {
    await client.from('jugadores').delete().eq('id', id);
  }
}
