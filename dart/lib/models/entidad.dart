// Clase base de la que heredan jugador, torneo y participación.
abstract class Entidad {
  int? id;

  Entidad({this.id});

  String resumen();
}
