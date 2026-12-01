-- Ya esta aplicado en tu proyecto de Supabase. Se deja aqui como referencia.
create table if not exists public.finanzas (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.finanzas enable row level security;
create policy "ver solo lo propio"    on public.finanzas for select using (auth.uid() = user_id);
create policy "crear solo lo propio"  on public.finanzas for insert with check (auth.uid() = user_id);
create policy "editar solo lo propio" on public.finanzas for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "borrar solo lo propio" on public.finanzas for delete using (auth.uid() = user_id);
