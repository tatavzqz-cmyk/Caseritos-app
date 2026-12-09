-- Tareas en casa: crea la tabla donde se guarda todo.
-- Pegalo en Supabase > SQL Editor y tocá "Run".
create table if not exists public.docs (
  path text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.docs enable row level security;
drop policy if exists "familia" on public.docs;
create policy "familia" on public.docs for all to anon, authenticated using (true) with check (true);
alter publication supabase_realtime add table public.docs;
