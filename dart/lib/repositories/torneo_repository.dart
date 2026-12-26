import 'package:supabase/supabase.dart';

import '../models/torneo.dart';

// Aquí van las operaciones con la tabla torneos.
class TorneoRepository {
  final SupabaseClient client;

  TorneoRepository(this.client);

  Future<List<Torneo>> listar() async {
    final datos = await client.from('torneos').select().order('fecha_inicio');
    return datos
        .map((fila) => Torneo.fromMap(Map<String, dynamic>.from(fila)))
        .toList();
  }

  Future<Torneo?> buscarPorId(int id) async {
    final fila = await client
        .from('torneos')
        .select()
        .eq('id', id)
        .maybeSingle();
    if (fila == null) return null;
    return Torneo.fromMap(fila);
  }

  Future<List<Torneo>> buscarPorNombre(String texto) async {
    final datos = await client
        .from('torneos')
        .select()
        .ilike('nombre', '%$texto%')
        .order('fecha_inicio');
    return datos
        .map((fila) => Torneo.fromMap(Map<String, dynamic>.from(fila)))
        .toList();
  }

  Future<List<Torneo>> filtrarPorEstado(String estado) async {
    final datos = await client
        .from('torneos')
        .select()
        .eq('estado', estado)
        .order('fecha_inicio');
    return datos
        .map((fila) => Torneo.fromMap(Map<String, dynamic>.from(fila)))
        .toList();
  }

  Future<List<Torneo>> ordenarPorFecha({bool ascendente = true}) async {
    final datos = await client
        .from('torneos')
        .select()
        .order('fecha_inicio', ascending: ascendente);
    return datos
        .map((fila) => Torneo.fromMap(Map<String, dynamic>.from(fila)))
        .toList();
  }

  Future<Torneo> insertar(Torneo torneo) async {
    final fila = await client
        .from('torneos')
        .insert(torneo.toMap()..remove('id'))
        .select()
        .single();
    return Torneo.fromMap(fila);
  }

  Future<Torneo> actualizar(Torneo torneo) async {
    if (torneo.id == null) {
      throw ArgumentError('El torneo no tiene id');
    }
    final fila = await client
        .from('torneos')
        .update(torneo.toMap()..remove('id'))
        .eq('id', torneo.id!)
        .select()
        .single();
    return Torneo.fromMap(fila);
  }

  Future<void> eliminar(int id) async {
    await client.from('torneos').delete().eq('id', id);
  }
}
