-- Consultas de GameZone

-- 1. Buscar un jugador por nombre
select * from public.jugadores
where nombre ilike '%luc%';

-- 2. Filtrar torneos por estado
select * from public.torneos
where estado = 'abierto';

-- 3. Ordenar participaciones por puntos
select * from public.participaciones
order by puntos desc;

-- 4. Jugadores de un torneo, con sus resultados
select j.nombre, j.nickname, p.victorias, p.empates, p.derrotas, p.puntos
from public.participaciones p
join public.jugadores j on j.id = p.jugador_id
join public.torneos t on t.id = p.torneo_id
where t.nombre = 'Copa Rocket'
order by p.puntos desc, p.victorias desc;

-- 5. Jugadores avanzados en torneos abiertos
select j.nombre, j.nivel, t.nombre as torneo, p.puntos
from public.participaciones p
join public.jugadores j on j.id = p.jugador_id
join public.torneos t on t.id = p.torneo_id
where j.nivel = 'avanzado' and t.estado = 'abierto'
order by p.puntos desc;

-- Estadística: total de participaciones y victorias
select count(*) as participaciones, sum(victorias) as victorias_totales
from public.participaciones;

-- Estadística: clasificación general por jugador
select j.nombre, sum(p.puntos) as puntos_totales, sum(p.victorias) as victorias
from public.participaciones p
join public.jugadores j on j.id = p.jugador_id
group by j.nombre
order by puntos_totales desc, victorias desc;
