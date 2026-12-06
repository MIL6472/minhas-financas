-- Cole TUDO isto no Supabase: menu "SQL Editor" -> New query -> Run.
-- Cria a tabela onde o app guarda os dados e garante que cada pessoa
-- só consegue ler e gravar as PRÓPRIAS linhas (Row Level Security).

create table if not exists public.app_docs (
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  key        text not null,
  body       jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, key)
);

alter table public.app_docs enable row level security;

create policy "ler as proprias linhas"   on public.app_docs for select using (auth.uid() = user_id);
create policy "criar as proprias linhas" on public.app_docs for insert with check (auth.uid() = user_id);
create policy "editar as proprias linhas" on public.app_docs for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "apagar as proprias linhas" on public.app_docs for delete using (auth.uid() = user_id);
