-- GameZone: torneos, jugadores y participaciones

create table public.jugadores (
  id bigint generated always as identity primary key,
  nombre text not null,
  nickname text not null unique,
  email text not null unique,
  nivel text not null default 'principiante'
    check (nivel in ('principiante', 'intermedio', 'avanzado')),
  fecha_registro date not null default current_date
);

create table public.torneos (
  id bigint generated always as identity primary key,
  nombre text not null unique,
  videojuego text not null,
  fecha_inicio date not null,
  fecha_fin date not null,
  plazas integer not null check (plazas > 0),
  estado text not null default 'abierto'
    check (estado in ('abierto', 'en_curso', 'finalizado')),
  check (fecha_fin >= fecha_inicio)
);

create table public.participaciones (
  id bigint generated always as identity primary key,
  jugador_id bigint not null
    references public.jugadores(id) on delete cascade,
  torneo_id bigint not null
    references public.torneos(id) on delete cascade,
  victorias integer not null default 0 check (victorias >= 0),
  empates integer not null default 0 check (empates >= 0),
  derrotas integer not null default 0 check (derrotas >= 0),
  puntos integer generated always as (victorias * 3 + empates) stored,
  unique (jugador_id, torneo_id)
);

-- Índices para buscar y ordenar más rápido
create index idx_jugadores_nombre on public.jugadores (nombre);
create index idx_torneos_videojuego on public.torneos (videojuego);
create index idx_participaciones_torneo on public.participaciones (torneo_id);
create index idx_participaciones_puntos on public.participaciones (puntos desc);
