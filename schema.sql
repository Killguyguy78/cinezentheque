-- À coller dans Supabase > SQL Editor > New query, puis Run. Peut être relancé sans risque.
create table if not exists public.films (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);
alter table public.films enable row level security;

drop policy if exists "lire" on public.films;
drop policy if exists "ajouter" on public.films;
drop policy if exists "modifier" on public.films;
drop policy if exists "supprimer" on public.films;
create policy "lire" on public.films for select using (auth.uid() = user_id);
create policy "ajouter" on public.films for insert with check (auth.uid() = user_id);
create policy "modifier" on public.films for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "supprimer" on public.films for delete using (auth.uid() = user_id);

-- Les nouveaux projets Supabase n'accordent plus ces droits automatiquement.
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.films to authenticated;
