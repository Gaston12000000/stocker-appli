-- STOCKER PRO : tables Supabase (déjà appliquées sur votre projet)
create table public.sauvegardes (
  user_id uuid primary key references auth.users(id) on delete cascade,
  donnees jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.sauvegardes enable row level security;
create policy "sauvegardes_select_own" on public.sauvegardes for select to authenticated using ((select auth.uid()) = user_id);
create policy "sauvegardes_insert_own" on public.sauvegardes for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "sauvegardes_update_own" on public.sauvegardes for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "sauvegardes_delete_own" on public.sauvegardes for delete to authenticated using ((select auth.uid()) = user_id);

create table public.licences (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete set null,
  client text not null,
  cle text not null unique,
  debut timestamptz not null default now(),
  fin timestamptz not null,
  notes text,
  created_at timestamptz not null default now()
);
alter table public.licences enable row level security;
create policy "licences_select_own" on public.licences for select to authenticated using ((select auth.uid()) = user_id);
create index licences_user_id_idx on public.licences (user_id);
