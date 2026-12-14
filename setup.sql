-- Mis cuentas: tabla de datos con seguridad por usuario.
-- Pegá todo esto en Supabase > SQL Editor y tocá Run.

create table if not exists public.mis_cuentas_registros (
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  coleccion  text not null,
  id         text not null,
  data       jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, coleccion, id)
);

alter table public.mis_cuentas_registros enable row level security;

drop policy if exists "ver lo propio"   on public.mis_cuentas_registros;
drop policy if exists "crear lo propio" on public.mis_cuentas_registros;
drop policy if exists "editar lo propio" on public.mis_cuentas_registros;
drop policy if exists "borrar lo propio" on public.mis_cuentas_registros;

create policy "ver lo propio"    on public.mis_cuentas_registros for select using (auth.uid() = user_id);
create policy "crear lo propio"  on public.mis_cuentas_registros for insert with check (auth.uid() = user_id);
create policy "editar lo propio" on public.mis_cuentas_registros for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "borrar lo propio" on public.mis_cuentas_registros for delete using (auth.uid() = user_id);
