create table if not exists public.tracker_state (
  id text primary key,
  payload jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.tracker_state enable row level security;

create policy "anon can read tracker_state"
on public.tracker_state
for select
using (true);

create policy "anon can insert tracker_state"
on public.tracker_state
for insert
with check (true);

create policy "anon can update tracker_state"
on public.tracker_state
for update
using (true)
with check (true);
