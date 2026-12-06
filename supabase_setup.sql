-- GymTrack : table clé/valeur (contenu chiffré côté navigateur)
-- Exécuté le 06/12/2026 dans le projet Supabase weysgsovouxtvorusmiz (organisation GymTrack).
create table if not exists public.kv (
  key text primary key,
  value jsonb,
  updated_at timestamptz not null default now()
);
alter table public.kv enable row level security;

-- Accès public limité au seul document "gymtrack", sans suppression possible
grant select, insert, update on table public.kv to anon;
drop policy if exists "gymtrack lecture" on public.kv;
drop policy if exists "gymtrack ajout" on public.kv;
drop policy if exists "gymtrack maj" on public.kv;
create policy "gymtrack lecture" on public.kv for select to anon using (key = 'gymtrack');
create policy "gymtrack ajout" on public.kv for insert to anon with check (key = 'gymtrack');
create policy "gymtrack maj" on public.kv for update to anon using (key = 'gymtrack') with check (key = 'gymtrack');
