-- NEXUS Study OS database

create table if not exists public.nexus_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{"plans":[],"sessions":[],"notes":[],"goal":20}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.nexus_data enable row level security;

drop policy if exists "Users can read own NEXUS data" on public.nexus_data;

create policy "Users can read own NEXUS data"
on public.nexus_data
for select
to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can insert own NEXUS data" on public.nexus_data;

create policy "Users can insert own NEXUS data"
on public.nexus_data
for insert
to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Users can update own NEXUS data" on public.nexus_data;

create policy "Users can update own NEXUS data"
on public.nexus_data
for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

grant select, insert, update on public.nexus_data to authenticated;
