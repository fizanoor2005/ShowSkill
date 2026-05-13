create extension if not exists pgcrypto;

create table if not exists public.public_portfolios (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  owner_id uuid not null references auth.users (id) on delete cascade,
  title text,
  template_key text not null,
  portfolio_data jsonb not null default '[]'::jsonb,
  is_public boolean not null default true,
  created_at timestamptz not null default timezone('utc', now()),
  updated_at timestamptz not null default timezone('utc', now())
);

create index if not exists public_portfolios_owner_id_idx
  on public.public_portfolios (owner_id);

create index if not exists public_portfolios_slug_idx
  on public.public_portfolios (slug);

create or replace function public.set_public_portfolios_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = timezone('utc', now());
  return new;
end;
$$;

drop trigger if exists trg_public_portfolios_updated_at
on public.public_portfolios;

create trigger trg_public_portfolios_updated_at
before update on public.public_portfolios
for each row
execute function public.set_public_portfolios_updated_at();

alter table public.public_portfolios enable row level security;

drop policy if exists "Public portfolios are viewable by everyone"
on public.public_portfolios;
create policy "Public portfolios are viewable by everyone"
on public.public_portfolios
for select
using (is_public = true or auth.uid() = owner_id);

drop policy if exists "Authenticated users can insert their own public portfolios"
on public.public_portfolios;
create policy "Authenticated users can insert their own public portfolios"
on public.public_portfolios
for insert
to authenticated
with check (auth.uid() = owner_id);

drop policy if exists "Owners can update their own public portfolios"
on public.public_portfolios;
create policy "Owners can update their own public portfolios"
on public.public_portfolios
for update
to authenticated
using (auth.uid() = owner_id)
with check (auth.uid() = owner_id);

drop policy if exists "Owners can delete their own public portfolios"
on public.public_portfolios;
create policy "Owners can delete their own public portfolios"
on public.public_portfolios
for delete
to authenticated
using (auth.uid() = owner_id);
