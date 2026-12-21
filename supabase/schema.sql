-- TRADE BRIDGE: Supabase starter schema
-- Run this in Supabase SQL Editor for a new project.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  role text not null check (role in ('buyer','supplier','admin')) default 'buyer',
  company_name text not null default '',
  country text not null default '',
  contact_name text not null default '',
  created_at timestamptz not null default now()
);

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  supplier_id uuid not null references public.profiles(id) on delete cascade,
  name text not null,
  category text not null,
  description text not null default '',
  price numeric(14,2),
  currency text not null default 'USD',
  country text not null,
  image_url text,
  status text not null default 'active' check (status in ('active','paused','removed')),
  created_at timestamptz not null default now()
);

create index if not exists products_search_idx on public.products using gin (
  to_tsvector('simple', coalesce(name,'') || ' ' || coalesce(category,'') || ' ' || coalesce(description,'') || ' ' || coalesce(country,''))
);
create index if not exists products_supplier_idx on public.products(supplier_id);

create table if not exists public.quote_requests (
  id uuid primary key default gen_random_uuid(),
  buyer_id uuid not null references public.profiles(id) on delete cascade,
  product_id uuid references public.products(id) on delete set null,
  product_name text not null,
  quantity text not null default '',
  destination_country text not null default '',
  message text not null default '',
  status text not null default 'new' check (status in ('new','in_progress','closed')),
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.products enable row level security;
alter table public.quote_requests enable row level security;

drop policy if exists "Profiles readable by owner" on public.profiles;
create policy "Profiles readable by owner" on public.profiles for select to authenticated using (id = auth.uid());
drop policy if exists "Users create own profile" on public.profiles;
create policy "Users create own profile" on public.profiles for insert to authenticated with check (id = auth.uid());
drop policy if exists "Users update own profile" on public.profiles;
create policy "Users update own profile" on public.profiles for update to authenticated using (id = auth.uid()) with check (id = auth.uid());

drop policy if exists "Anyone can read active products" on public.products;
create policy "Anyone can read active products" on public.products for select using (status = 'active' or supplier_id = auth.uid());
drop policy if exists "Suppliers create own products" on public.products;
create policy "Suppliers create own products" on public.products for insert to authenticated with check (supplier_id = auth.uid() and exists (select 1 from public.profiles p where p.id = auth.uid() and p.role = 'supplier'));
drop policy if exists "Suppliers update own products" on public.products;
create policy "Suppliers update own products" on public.products for update to authenticated using (supplier_id = auth.uid()) with check (supplier_id = auth.uid());
drop policy if exists "Suppliers delete own products" on public.products;
create policy "Suppliers delete own products" on public.products for delete to authenticated using (supplier_id = auth.uid());

drop policy if exists "Buyers read own quote requests" on public.quote_requests;
create policy "Buyers read own quote requests" on public.quote_requests for select to authenticated using (buyer_id = auth.uid());
drop policy if exists "Buyers create own quote requests" on public.quote_requests;
create policy "Buyers create own quote requests" on public.quote_requests for insert to authenticated with check (buyer_id = auth.uid());

-- Product image storage bucket (public images; writes restricted to the owner folder).
insert into storage.buckets (id, name, public) values ('product-images','product-images',true)
on conflict (id) do nothing;
drop policy if exists "Public product images read" on storage.objects;
create policy "Public product images read" on storage.objects for select using (bucket_id = 'product-images');
drop policy if exists "Users upload own product images" on storage.objects;
create policy "Users upload own product images" on storage.objects for insert to authenticated
with check (bucket_id = 'product-images' and (storage.foldername(name))[1] = auth.uid()::text);
drop policy if exists "Users update own product images" on storage.objects;
create policy "Users update own product images" on storage.objects for update to authenticated
using (bucket_id = 'product-images' and (storage.foldername(name))[1] = auth.uid()::text)
with check (bucket_id = 'product-images' and (storage.foldername(name))[1] = auth.uid()::text);
