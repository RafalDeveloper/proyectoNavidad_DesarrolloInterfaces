# GameZone

Aplicación de consola en Dart para gestionar torneos de videojuegos, con diseño en Figma y datos en Supabase.

Proyecto de Desarrollo de interfaces, 2.º DAM.
Autor: Rafal Wozniak Bebenek.

## Qué hace

- Alta, búsqueda, edición y eliminación de jugadores y torneos.
- Inscripción de jugadores en torneos abiertos.
- Registro de resultados: victoria 3 puntos, empate 1 y derrota 0.
- Clasificación automática de cada torneo y estadísticas generales.

## Cómo ejecutarlo

Necesitas Dart instalado. Dentro de la carpeta `dart`:

1. Instala las dependencias:

```bash
dart pub get
```

2. Crea tu `config.json` a partir de `config.example.json` y pon la URL y la clave publicable de tu proyecto de Supabase.

3. Ejecuta:

```bash
dart run bin/main.dart
```

## Estructura

- `figma/`: enlace al diseño y capturas de pantallas y estados.
- `dart/`: aplicación de consola (modelos, repositorios, servicios, menú y utilidades).
- `supabase/`: esquema, políticas RLS, datos de prueba y consultas SQL.
- `documentacion/`: memoria técnica, diagramas y capturas de las pruebas.

## Figma

https://www.figma.com/design/dMB6zehkBtBn93DsYZsVUz/GameZone---Desarrollo-de-interfaces?node-id=1-3&t=8Eot7eelXZxLoAx6-1
