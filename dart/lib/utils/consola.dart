import 'dart:io';

// Funciones pequeñas para leer datos por consola sin repetir código.
String leerTexto(String mensaje) {
  while (true) {
    stdout.write(mensaje);
    final texto = stdin.readLineSync()?.trim() ?? '';
    if (texto.isNotEmpty) return texto;
    print('No puede estar vacío, inténtalo otra vez.');
  }
}

int leerEntero(String mensaje) {
  while (true) {
    stdout.write(mensaje);
    final numero = int.tryParse(stdin.readLineSync()?.trim() ?? '');
    if (numero != null) return numero;
    print('Escribe un número entero, por favor.');
  }
}

String leerFecha(String mensaje) {
  while (true) {
    final texto = leerTexto(mensaje);
    final fecha = DateTime.tryParse(texto);
    if (fecha != null && texto.length == 10) return texto;
    print('Fecha no válida. Usa el formato 2027-01-15.');
  }
}

bool confirmar(String mensaje) {
  stdout.write('$mensaje (s/n): ');
  final respuesta = stdin.readLineSync()?.trim().toLowerCase() ?? '';
  return respuesta == 's' || respuesta == 'si' || respuesta == 'sí';
}
