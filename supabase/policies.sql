-- Seguridad: RLS activado y permisos para la app de consola.
-- La app usa la clave publicable, sin login, por eso se da acceso a anon.

alter table public.jugadores enable row level security;
alter table public.torneos enable row level security;
alter table public.participaciones enable row level security;

grant select, insert, update, delete
  on public.jugadores, public.torneos, public.participaciones
  to anon, authenticated;

grant usage, select on all sequences in schema public
  to anon, authenticated;

create policy "jugadores acceso app"
  on public.jugadores
  for all
  to anon, authenticated
  using (true)
  with check (true);

create policy "torneos acceso app"
  on public.torneos
  for all
  to anon, authenticated
  using (true)
  with check (true);

create policy "participaciones acceso app"
  on public.participaciones
  for all
  to anon, authenticated
  using (true)
  with check (true);
