-- ============================================================
-- ReplyPilot — AI Knowledge Center (8 modules) — Supabase setup
-- Run this in the Supabase SQL editor AFTER supabase-rls-setup.sql
-- Additive only: does not touch users_data / messages.
-- ============================================================

-- 1) COMPANY INFORMATION (one row per user) ------------------------
create table if not exists public.kb_company_information (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null unique references auth.users(id) on delete cascade,
  business_name text,
  business_category text,
  description text,
  about_us text,
  website text,
  email text,
  phone text,
  address text,
  working_hours text,
  timezone text,
  social_facebook text,
  social_instagram text,
  social_whatsapp text,
  social_other text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create unique index if not exists kb_company_information_user_id_key on public.kb_company_information (user_id);
alter table public.kb_company_information enable row level security;
create policy "kb_company_information_select_own" on public.kb_company_information for select using (auth.uid() = user_id);
create policy "kb_company_information_insert_own" on public.kb_company_information for insert with check (auth.uid() = user_id);
create policy "kb_company_information_update_own" on public.kb_company_information for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "kb_company_information_delete_own" on public.kb_company_information for delete using (auth.uid() = user_id);

-- 2) SERVICES (many rows per user) ----------------------------------
create table if not exists public.kb_services (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  category text,
  description text,
  price numeric,
  duration text,
  availability text,
  requirements text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.kb_services enable row level security;
create policy "kb_services_select_own" on public.kb_services for select using (auth.uid() = user_id);
create policy "kb_services_insert_own" on public.kb_services for insert with check (auth.uid() = user_id);
create policy "kb_services_update_own" on public.kb_services for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "kb_services_delete_own" on public.kb_services for delete using (auth.uid() = user_id);

-- 3) FAQ (many rows per user) ----------------------------------------
create table if not exists public.kb_faqs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  question text not null,
  answer text not null,
  category text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.kb_faqs enable row level security;
create policy "kb_faqs_select_own" on public.kb_faqs for select using (auth.uid() = user_id);
create policy "kb_faqs_insert_own" on public.kb_faqs for insert with check (auth.uid() = user_id);
create policy "kb_faqs_update_own" on public.kb_faqs for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "kb_faqs_delete_own" on public.kb_faqs for delete using (auth.uid() = user_id);

-- 4) SHIPPING INFORMATION (one row per user) --------------------------
create table if not exists public.kb_shipping_information (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null unique references auth.users(id) on delete cascade,
  methods text,
  delivery_time text,
  shipping_cost text,
  countries text,
  tracking_info text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create unique index if not exists kb_shipping_information_user_id_key on public.kb_shipping_information (user_id);
alter table public.kb_shipping_information enable row level security;
create policy "kb_shipping_information_select_own" on public.kb_shipping_information for select using (auth.uid() = user_id);
create policy "kb_shipping_information_insert_own" on public.kb_shipping_information for insert with check (auth.uid() = user_id);
create policy "kb_shipping_information_update_own" on public.kb_shipping_information for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "kb_shipping_information_delete_own" on public.kb_shipping_information for delete using (auth.uid() = user_id);

-- 5) PAYMENT INFORMATION (one row per user) ---------------------------
create table if not exists public.kb_payment_information (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null unique references auth.users(id) on delete cascade,
  accepted_methods text,
  bank_details text,
  stripe_info text,
  paypal_info text,
  cod_enabled boolean default false,
  other_methods text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create unique index if not exists kb_payment_information_user_id_key on public.kb_payment_information (user_id);
alter table public.kb_payment_information enable row level security;
create policy "kb_payment_information_select_own" on public.kb_payment_information for select using (auth.uid() = user_id);
create policy "kb_payment_information_insert_own" on public.kb_payment_information for insert with check (auth.uid() = user_id);
create policy "kb_payment_information_update_own" on public.kb_payment_information for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "kb_payment_information_delete_own" on public.kb_payment_information for delete using (auth.uid() = user_id);

-- 6) REFUND & POLICY INFORMATION (one row per user) --------------------
create table if not exists public.kb_policies (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null unique references auth.users(id) on delete cascade,
  return_policy text,
  refund_policy text,
  exchange_policy text,
  warranty_policy text,
  cancellation_policy text,
  privacy_policy text,
  terms_of_service text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create unique index if not exists kb_policies_user_id_key on public.kb_policies (user_id);
alter table public.kb_policies enable row level security;
create policy "kb_policies_select_own" on public.kb_policies for select using (auth.uid() = user_id);
create policy "kb_policies_insert_own" on public.kb_policies for insert with check (auth.uid() = user_id);
create policy "kb_policies_update_own" on public.kb_policies for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "kb_policies_delete_own" on public.kb_policies for delete using (auth.uid() = user_id);

-- 7) BUSINESS RULES (one row per user) ----------------------------------
create table if not exists public.kb_business_rules (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null unique references auth.users(id) on delete cascade,
  min_order text,
  max_order text,
  delivery_areas text,
  office_hours text,
  holidays text,
  special_instructions text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create unique index if not exists kb_business_rules_user_id_key on public.kb_business_rules (user_id);
alter table public.kb_business_rules enable row level security;
create policy "kb_business_rules_select_own" on public.kb_business_rules for select using (auth.uid() = user_id);
create policy "kb_business_rules_insert_own" on public.kb_business_rules for insert with check (auth.uid() = user_id);
create policy "kb_business_rules_update_own" on public.kb_business_rules for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "kb_business_rules_delete_own" on public.kb_business_rules for delete using (auth.uid() = user_id);

-- 8) PRODUCTS — extend the existing table (module 8's data already lives here) --
alter table public.products add column if not exists short_description text;
alter table public.products add column if not exists currency text default 'LKR';
alter table public.products add column if not exists discount numeric;
alter table public.products add column if not exists sku text;
alter table public.products add column if not exists stock text;
alter table public.products add column if not exists keywords text;
alter table public.products add column if not exists image_url text;
alter table public.products add column if not exists features text;
alter table public.products add column if not exists benefits text;
alter table public.products add column if not exists warranty text;
alter table public.products add column if not exists status text default 'Active';
alter table public.products add column if not exists created_at timestamptz not null default now();
alter table public.products add column if not exists updated_at timestamptz not null default now();
-- Existing RLS policies on products (from supabase-rls-setup.sql) already cover these new columns.
