-- Fresh Avenue database foundation (Supabase / PostgreSQL)
-- Run this in Supabase Dashboard > SQL Editor.
-- Never expose the service_role key in browser code.

create extension if not exists pgcrypto;

create table if not exists public.store_admins (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name_en text not null,
  name_zh_tw text not null default '',
  name_zh_cn text not null default '',
  description_en text not null default '',
  description_zh_tw text not null default '',
  description_zh_cn text not null default '',
  category text not null check (category in ('Fruit & Vegetables','Meat','Seafood','Wellness')),
  price numeric(10,2) not null check (price >= 0),
  unit text not null default 'each',
  image_url text not null default '',
  stock integer not null default 0 check (stock >= 0),
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create or replace function public.set_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists products_set_updated_at on public.products;
create trigger products_set_updated_at
before update on public.products
for each row execute function public.set_updated_at();

alter table public.store_admins enable row level security;
alter table public.products enable row level security;

drop policy if exists "Admins can read their own admin record" on public.store_admins;
create policy "Admins can read their own admin record"
on public.store_admins for select
to authenticated
using (user_id = auth.uid());

drop policy if exists "Anyone can read active products" on public.products;
create policy "Anyone can read active products"
on public.products for select
to anon, authenticated
using (is_active = true);

drop policy if exists "Admins can read all products" on public.products;
create policy "Admins can read all products"
on public.products for select
to authenticated
using (exists (select 1 from public.store_admins a where a.user_id = auth.uid()));

drop policy if exists "Admins can add products" on public.products;
create policy "Admins can add products"
on public.products for insert
to authenticated
with check (exists (select 1 from public.store_admins a where a.user_id = auth.uid()));

drop policy if exists "Admins can update products" on public.products;
create policy "Admins can update products"
on public.products for update
to authenticated
using (exists (select 1 from public.store_admins a where a.user_id = auth.uid()))
with check (exists (select 1 from public.store_admins a where a.user_id = auth.uid()));

drop policy if exists "Admins can delete products" on public.products;
create policy "Admins can delete products"
on public.products for delete
to authenticated
using (exists (select 1 from public.store_admins a where a.user_id = auth.uid()));

-- After creating your owner's account in Supabase Authentication > Users,
-- add that exact user's UUID here (run as the project owner in SQL Editor):
-- insert into public.store_admins (user_id) values ('YOUR_AUTH_USER_UUID');
