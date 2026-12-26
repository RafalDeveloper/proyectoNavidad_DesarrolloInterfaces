import 'dart:convert';
import 'dart:io';

import 'package:supabase/supabase.dart';

// Lee la URL y la clave publicable desde config.json,
// para no dejarlas escritas en el código.
class SupabaseService {
  late final SupabaseClient client;

  Future<void> conectar() async {
    final archivo = File('config.json');

    if (!await archivo.exists()) {
      throw Exception('Falta el archivo config.json en la carpeta dart');
    }

    final datos =
        jsonDecode(await archivo.readAsString()) as Map<String, dynamic>;

    final url = datos['supabaseUrl'] as String? ?? '';
    final clave = datos['supabaseKey'] as String? ?? '';

    if (url.isEmpty || clave.isEmpty) {
      throw Exception('Revisa la URL y la clave de config.json');
    }

    client = SupabaseClient(url, clave);
  }
}
