-- Datos de prueba de GameZone

insert into public.jugadores (nombre, nickname, email, nivel) values
  ('Lucía Martín', 'lucia_gg', 'lucia@example.com', 'avanzado'),
  ('Diego Torres', 'diego_plays', 'diego@example.com', 'intermedio'),
  ('Sara López', 'sara_queen', 'sara@example.com', 'avanzado'),
  ('Hugo Pérez', 'hugo_99', 'hugo@example.com', 'principiante'),
  ('Nora Díaz', 'nora_pixel', 'nora@example.com', 'intermedio'),
  ('Iván Ruiz', 'ivan_pro', 'ivan@example.com', 'principiante');

insert into public.torneos
  (nombre, videojuego, fecha_inicio, fecha_fin, plazas, estado) values
  ('Copa Rocket', 'Rocket League', '2026-12-28', '2026-12-30', 16, 'abierto'),
  ('Liga FC 26', 'EA Sports FC 26', '2027-01-03', '2027-01-10', 20, 'abierto'),
  ('Torneo Valorant', 'Valorant', '2026-12-20', '2026-12-27', 10, 'en_curso'),
  ('Gran Premio Kart', 'Mario Kart 8', '2026-12-15', '2026-12-18', 12, 'finalizado'),
  ('Batalla Fortnite', 'Fortnite', '2027-01-12', '2027-01-15', 24, 'abierto');

insert into public.participaciones
  (jugador_id, torneo_id, victorias, empates, derrotas)
select j.id, t.id, datos.victorias, datos.empates, datos.derrotas
from (values
  ('lucia_gg', 'Copa Rocket', 5, 1, 0),
  ('diego_plays', 'Copa Rocket', 3, 2, 1),
  ('sara_queen', 'Copa Rocket', 4, 0, 2),
  ('hugo_99', 'Copa Rocket', 1, 1, 4),
  ('lucia_gg', 'Liga FC 26', 2, 2, 0),
  ('nora_pixel', 'Liga FC 26', 3, 0, 1),
  ('ivan_pro', 'Liga FC 26', 0, 1, 3),
  ('sara_queen', 'Torneo Valorant', 6, 0, 1),
  ('diego_plays', 'Torneo Valorant', 4, 1, 2),
  ('nora_pixel', 'Gran Premio Kart', 3, 1, 1),
  ('hugo_99', 'Gran Premio Kart', 2, 0, 3),
  ('ivan_pro', 'Batalla Fortnite', 1, 0, 0)
) as datos(nickname, torneo, victorias, empates, derrotas)
join public.jugadores j on j.nickname = datos.nickname
join public.torneos t on t.nombre = datos.torneo;
