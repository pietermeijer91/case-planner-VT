-- Casesplanner: database in Supabase
-- Plak dit in Supabase -> SQL Editor -> New query, en klik Run.

create table if not exists public.cp_docs (
  path       text primary key,          -- bijv. 'team/main', 'avail/2026-11_m5', 'cases/2026-11_12'
  col        text not null,             -- 'team', 'avail' of 'cases'
  month      text,                      -- '2026-11' (leeg voor team)
  data       jsonb not null,
  updated_at timestamptz not null default now()
);
create index if not exists cp_docs_col_month on public.cp_docs (col, month);

-- Alleen ingelogde (uitgenodigde) collega's mogen lezen en schrijven.
alter table public.cp_docs enable row level security;

drop policy if exists "team leest"   on public.cp_docs;
drop policy if exists "team voegt toe" on public.cp_docs;
drop policy if exists "team wijzigt" on public.cp_docs;

create policy "team leest"     on public.cp_docs for select to authenticated using (true);
create policy "team voegt toe" on public.cp_docs for insert to authenticated with check (true);
create policy "team wijzigt"   on public.cp_docs for update to authenticated using (true) with check (true);
-- Geen delete-policy: verwijderen kan alleen via het Supabase-dashboard.

-- Live bijwerken: wijzigingen van collega's verschijnen direct op het bord.
alter publication supabase_realtime add table public.cp_docs;
