-- ============================================================
-- ReplyPilot — Supabase RLS setup
-- Run this in the Supabase SQL editor
-- ============================================================

-- 1) USERS_DATA -------------------------------------------------
create table if not exists public.users_data (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null unique references auth.users(id) on delete cascade,
  name text,
  email text,
  business_name text,
  business_category text,
  description text,
  phone text,
  location text,
  language text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.users_data enable row level security;

create policy "users_data_select_own"
on public.users_data for select
using (auth.uid() = user_id);

create policy "users_data_insert_own"
on public.users_data for insert
with check (auth.uid() = user_id);

create policy "users_data_update_own"
on public.users_data for update
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "users_data_delete_own"
on public.users_data for delete
using (auth.uid() = user_id);

-- 2) PRODUCTS -----------------------------------------------------
create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  category text,
  description text,
  price numeric,
  currency text default 'LKR',
  short_description text,
  discount numeric,
  sku text,
  stock text,
  keywords text,
  image_url text,
  features text,
  benefits text,
  warranty text,
  status text default 'Active',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.products enable row level security;

create policy "products_select_own"
on public.products for select
using (auth.uid() = user_id);

create policy "products_insert_own"
on public.products for insert
with check (auth.uid() = user_id);

create policy "products_update_own"
on public.products for update
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "products_delete_own"
on public.products for delete
using (auth.uid() = user_id);

-- 3) MESSAGES -------------------------------------------------------
create table if not exists public.messages (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  customer_name text,
  channel text,
  customer_message text,
  ai_reply text,
  status text default 'pending',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.messages enable row level security;

create policy "messages_select_own"
on public.messages for select
using (auth.uid() = user_id);

create policy "messages_insert_own"
on public.messages for insert
with check (auth.uid() = user_id);

create policy "messages_update_own"
on public.messages for update
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "messages_delete_own"
on public.messages for delete
using (auth.uid() = user_id);
