-- Run once in Supabase → SQL Editor → New query → Run.
create table if not exists public.kv (
  user_id    uuid not null default auth.uid() references auth.users on delete cascade,
  key        text not null,
  data       jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, key)
);
alter table public.kv enable row level security;
drop policy if exists "Only my own rows" on public.kv;
create policy "Only my own rows" on public.kv
  for all to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
