-- Casesplanner: database in Supabase
-- Plak dit in Supabase -> SQL Editor -> New query, en klik Run.

create table if not exists public.cp_docs (
  path       text primary key,
  col        text not null,
  month      text,
  data       jsonb not null,
  updated_at timestamptz not null default now()
);
create index if not exists cp_docs_col_month on public.cp_docs (col, month);

-- Basisrechten voor ingelogde gebruikers (nieuwe projecten geven die niet automatisch)
grant usage on schema public to authenticated;
grant select, insert, update on public.cp_docs to authenticated;

-- Alleen ingelogd (teamaccount) mag lezen en schrijven
alter table public.cp_docs enable row level security;
drop policy if exists "team leest"     on public.cp_docs;
drop policy if exists "team voegt toe" on public.cp_docs;
drop policy if exists "team wijzigt"   on public.cp_docs;
create policy "team leest"     on public.cp_docs for select to authenticated using (true);
create policy "team voegt toe" on public.cp_docs for insert to authenticated with check (true);
create policy "team wijzigt"   on public.cp_docs for update to authenticated using (true) with check (true);

-- Live bijwerken (geeft een melding als dit al aan stond; dat is goed)
alter publication supabase_realtime add table public.cp_docs;
