-- À coller une fois dans Supabase > SQL Editor > New query, puis Run.
create table if not exists public.films (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);
alter table public.films enable row level security;
create policy "lire mes films" on public.films for select using (auth.uid() = user_id);
create policy "ajouter mes films" on public.films for insert with check (auth.uid() = user_id);
create policy "modifier mes films" on public.films for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "supprimer mes films" on public.films for delete using (auth.uid() = user_id);
