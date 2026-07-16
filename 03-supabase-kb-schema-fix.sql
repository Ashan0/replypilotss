-- ============================================================
-- ReplyPilot — AI Knowledge Base schema fix migration
-- Adds missing KB table columns, enforces single-row unique keys,
-- and ensures RLS + policies for all KB modules.
-- Run this in the Supabase SQL editor.
-- ============================================================

-- 1) COMPANY INFORMATION --------------------------------------
create table if not exists public.kb_company_information (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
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
alter table public.kb_company_information add column if not exists user_id uuid;
alter table public.kb_company_information add column if not exists business_name text;
alter table public.kb_company_information add column if not exists business_category text;
alter table public.kb_company_information add column if not exists description text;
alter table public.kb_company_information add column if not exists about_us text;
alter table public.kb_company_information add column if not exists website text;
alter table public.kb_company_information add column if not exists email text;
alter table public.kb_company_information add column if not exists phone text;
alter table public.kb_company_information add column if not exists address text;
alter table public.kb_company_information add column if not exists working_hours text;
alter table public.kb_company_information add column if not exists timezone text;
alter table public.kb_company_information add column if not exists social_facebook text;
alter table public.kb_company_information add column if not exists social_instagram text;
alter table public.kb_company_information add column if not exists social_whatsapp text;
alter table public.kb_company_information add column if not exists social_other text;
alter table public.kb_company_information add column if not exists created_at timestamptz not null default now();
alter table public.kb_company_information add column if not exists updated_at timestamptz not null default now();

create unique index if not exists kb_company_information_user_id_key on public.kb_company_information (user_id);

alter table public.kb_company_information add constraint if not exists kb_company_information_user_id_fkey foreign key (user_id) references auth.users(id) on delete cascade;

alter table public.kb_company_information enable row level security;

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_company_information_select_own') THEN
    EXECUTE 'CREATE POLICY "kb_company_information_select_own" ON public.kb_company_information FOR SELECT USING (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_company_information_insert_own') THEN
    EXECUTE 'CREATE POLICY "kb_company_information_insert_own" ON public.kb_company_information FOR INSERT WITH CHECK (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_company_information_update_own') THEN
    EXECUTE 'CREATE POLICY "kb_company_information_update_own" ON public.kb_company_information FOR UPDATE USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_company_information_delete_own') THEN
    EXECUTE 'CREATE POLICY "kb_company_information_delete_own" ON public.kb_company_information FOR DELETE USING (auth.uid() = user_id)';
  END IF;
END$$;

-- 2) SERVICES ---------------------------------------------------
create table if not exists public.kb_services (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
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
alter table public.kb_services add column if not exists user_id uuid;
alter table public.kb_services add column if not exists name text;
alter table public.kb_services add column if not exists category text;
alter table public.kb_services add column if not exists description text;
alter table public.kb_services add column if not exists price numeric;
alter table public.kb_services add column if not exists duration text;
alter table public.kb_services add column if not exists availability text;
alter table public.kb_services add column if not exists requirements text;
alter table public.kb_services add column if not exists created_at timestamptz not null default now();
alter table public.kb_services add column if not exists updated_at timestamptz not null default now();

alter table public.kb_services add constraint if not exists kb_services_user_id_fkey foreign key (user_id) references auth.users(id) on delete cascade;

alter table public.kb_services enable row level security;

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_services_select_own') THEN
    EXECUTE 'CREATE POLICY "kb_services_select_own" ON public.kb_services FOR SELECT USING (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_services_insert_own') THEN
    EXECUTE 'CREATE POLICY "kb_services_insert_own" ON public.kb_services FOR INSERT WITH CHECK (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_services_update_own') THEN
    EXECUTE 'CREATE POLICY "kb_services_update_own" ON public.kb_services FOR UPDATE USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_services_delete_own') THEN
    EXECUTE 'CREATE POLICY "kb_services_delete_own" ON public.kb_services FOR DELETE USING (auth.uid() = user_id)';
  END IF;
END$$;

-- 3) FAQ --------------------------------------------------------
create table if not exists public.kb_faqs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
  question text not null,
  answer text not null,
  category text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.kb_faqs add column if not exists user_id uuid;
alter table public.kb_faqs add column if not exists question text;
alter table public.kb_faqs add column if not exists answer text;
alter table public.kb_faqs add column if not exists category text;
alter table public.kb_faqs add column if not exists created_at timestamptz not null default now();
alter table public.kb_faqs add column if not exists updated_at timestamptz not null default now();

alter table public.kb_faqs add constraint if not exists kb_faqs_user_id_fkey foreign key (user_id) references auth.users(id) on delete cascade;

alter table public.kb_faqs enable row level security;

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_faqs_select_own') THEN
    EXECUTE 'CREATE POLICY "kb_faqs_select_own" ON public.kb_faqs FOR SELECT USING (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_faqs_insert_own') THEN
    EXECUTE 'CREATE POLICY "kb_faqs_insert_own" ON public.kb_faqs FOR INSERT WITH CHECK (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_faqs_update_own') THEN
    EXECUTE 'CREATE POLICY "kb_faqs_update_own" ON public.kb_faqs FOR UPDATE USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_faqs_delete_own') THEN
    EXECUTE 'CREATE POLICY "kb_faqs_delete_own" ON public.kb_faqs FOR DELETE USING (auth.uid() = user_id)';
  END IF;
END$$;

-- 4) SHIPPING INFORMATION --------------------------------------
create table if not exists public.kb_shipping_information (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
  methods text,
  delivery_time text,
  shipping_cost text,
  countries text,
  tracking_info text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.kb_shipping_information add column if not exists user_id uuid;
alter table public.kb_shipping_information add column if not exists methods text;
alter table public.kb_shipping_information add column if not exists delivery_time text;
alter table public.kb_shipping_information add column if not exists shipping_cost text;
alter table public.kb_shipping_information add column if not exists countries text;
alter table public.kb_shipping_information add column if not exists tracking_info text;
alter table public.kb_shipping_information add column if not exists created_at timestamptz not null default now();
alter table public.kb_shipping_information add column if not exists updated_at timestamptz not null default now();

create unique index if not exists kb_shipping_information_user_id_key on public.kb_shipping_information (user_id);
alter table public.kb_shipping_information add constraint if not exists kb_shipping_information_user_id_fkey foreign key (user_id) references auth.users(id) on delete cascade;

alter table public.kb_shipping_information enable row level security;

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_shipping_information_select_own') THEN
    EXECUTE 'CREATE POLICY "kb_shipping_information_select_own" ON public.kb_shipping_information FOR SELECT USING (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_shipping_information_insert_own') THEN
    EXECUTE 'CREATE POLICY "kb_shipping_information_insert_own" ON public.kb_shipping_information FOR INSERT WITH CHECK (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_shipping_information_update_own') THEN
    EXECUTE 'CREATE POLICY "kb_shipping_information_update_own" ON public.kb_shipping_information FOR UPDATE USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_shipping_information_delete_own') THEN
    EXECUTE 'CREATE POLICY "kb_shipping_information_delete_own" ON public.kb_shipping_information FOR DELETE USING (auth.uid() = user_id)';
  END IF;
END$$;

-- 5) PAYMENT INFORMATION ---------------------------------------
create table if not exists public.kb_payment_information (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
  accepted_methods text,
  bank_details text,
  stripe_info text,
  paypal_info text,
  cod_enabled boolean default false,
  other_methods text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.kb_payment_information add column if not exists user_id uuid;
alter table public.kb_payment_information add column if not exists accepted_methods text;
alter table public.kb_payment_information add column if not exists bank_details text;
alter table public.kb_payment_information add column if not exists stripe_info text;
alter table public.kb_payment_information add column if not exists paypal_info text;
alter table public.kb_payment_information add column if not exists cod_enabled boolean default false;
alter table public.kb_payment_information add column if not exists other_methods text;
alter table public.kb_payment_information add column if not exists created_at timestamptz not null default now();
alter table public.kb_payment_information add column if not exists updated_at timestamptz not null default now();

create unique index if not exists kb_payment_information_user_id_key on public.kb_payment_information (user_id);
alter table public.kb_payment_information add constraint if not exists kb_payment_information_user_id_fkey foreign key (user_id) references auth.users(id) on delete cascade;

alter table public.kb_payment_information enable row level security;

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_payment_information_select_own') THEN
    EXECUTE 'CREATE POLICY "kb_payment_information_select_own" ON public.kb_payment_information FOR SELECT USING (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_payment_information_insert_own') THEN
    EXECUTE 'CREATE POLICY "kb_payment_information_insert_own" ON public.kb_payment_information FOR INSERT WITH CHECK (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_payment_information_update_own') THEN
    EXECUTE 'CREATE POLICY "kb_payment_information_update_own" ON public.kb_payment_information FOR UPDATE USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_payment_information_delete_own') THEN
    EXECUTE 'CREATE POLICY "kb_payment_information_delete_own" ON public.kb_payment_information FOR DELETE USING (auth.uid() = user_id)';
  END IF;
END$$;

-- 6) REFUND & POLICY INFORMATION --------------------------------
create table if not exists public.kb_policies (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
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
alter table public.kb_policies add column if not exists user_id uuid;
alter table public.kb_policies add column if not exists return_policy text;
alter table public.kb_policies add column if not exists refund_policy text;
alter table public.kb_policies add column if not exists exchange_policy text;
alter table public.kb_policies add column if not exists warranty_policy text;
alter table public.kb_policies add column if not exists cancellation_policy text;
alter table public.kb_policies add column if not exists privacy_policy text;
alter table public.kb_policies add column if not exists terms_of_service text;
alter table public.kb_policies add column if not exists created_at timestamptz not null default now();
alter table public.kb_policies add column if not exists updated_at timestamptz not null default now();

create unique index if not exists kb_policies_user_id_key on public.kb_policies (user_id);
alter table public.kb_policies add constraint if not exists kb_policies_user_id_fkey foreign key (user_id) references auth.users(id) on delete cascade;

alter table public.kb_policies enable row level security;

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_policies_select_own') THEN
    EXECUTE 'CREATE POLICY "kb_policies_select_own" ON public.kb_policies FOR SELECT USING (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_policies_insert_own') THEN
    EXECUTE 'CREATE POLICY "kb_policies_insert_own" ON public.kb_policies FOR INSERT WITH CHECK (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_policies_update_own') THEN
    EXECUTE 'CREATE POLICY "kb_policies_update_own" ON public.kb_policies FOR UPDATE USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_policies_delete_own') THEN
    EXECUTE 'CREATE POLICY "kb_policies_delete_own" ON public.kb_policies FOR DELETE USING (auth.uid() = user_id)';
  END IF;
END$$;

-- 7) BUSINESS RULES ---------------------------------------------
create table if not exists public.kb_business_rules (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
  min_order text,
  max_order text,
  delivery_areas text,
  office_hours text,
  holidays text,
  special_instructions text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.kb_business_rules add column if not exists user_id uuid;
alter table public.kb_business_rules add column if not exists min_order text;
alter table public.kb_business_rules add column if not exists max_order text;
alter table public.kb_business_rules add column if not exists delivery_areas text;
alter table public.kb_business_rules add column if not exists office_hours text;
alter table public.kb_business_rules add column if not exists holidays text;
alter table public.kb_business_rules add column if not exists special_instructions text;
alter table public.kb_business_rules add column if not exists created_at timestamptz not null default now();
alter table public.kb_business_rules add column if not exists updated_at timestamptz not null default now();

create unique index if not exists kb_business_rules_user_id_key on public.kb_business_rules (user_id);
alter table public.kb_business_rules add constraint if not exists kb_business_rules_user_id_fkey foreign key (user_id) references auth.users(id) on delete cascade;

alter table public.kb_business_rules enable row level security;

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_business_rules_select_own') THEN
    EXECUTE 'CREATE POLICY "kb_business_rules_select_own" ON public.kb_business_rules FOR SELECT USING (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_business_rules_insert_own') THEN
    EXECUTE 'CREATE POLICY "kb_business_rules_insert_own" ON public.kb_business_rules FOR INSERT WITH CHECK (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_business_rules_update_own') THEN
    EXECUTE 'CREATE POLICY "kb_business_rules_update_own" ON public.kb_business_rules FOR UPDATE USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'kb_business_rules_delete_own') THEN
    EXECUTE 'CREATE POLICY "kb_business_rules_delete_own" ON public.kb_business_rules FOR DELETE USING (auth.uid() = user_id)';
  END IF;
END$$;

-- 8) PRODUCTS ----------------------------------------------------
create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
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
alter table public.products add column if not exists user_id uuid;
alter table public.products add column if not exists title text;
alter table public.products add column if not exists category text;
alter table public.products add column if not exists description text;
alter table public.products add column if not exists price numeric;
alter table public.products add column if not exists currency text default 'LKR';
alter table public.products add column if not exists short_description text;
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

alter table public.products add constraint if not exists products_user_id_fkey foreign key (user_id) references auth.users(id) on delete cascade;

alter table public.products enable row level security;

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'products_select_own') THEN
    EXECUTE 'CREATE POLICY "products_select_own" ON public.products FOR SELECT USING (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'products_insert_own') THEN
    EXECUTE 'CREATE POLICY "products_insert_own" ON public.products FOR INSERT WITH CHECK (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'products_update_own') THEN
    EXECUTE 'CREATE POLICY "products_update_own" ON public.products FOR UPDATE USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id)';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE polname = 'products_delete_own') THEN
    EXECUTE 'CREATE POLICY "products_delete_own" ON public.products FOR DELETE USING (auth.uid() = user_id)';
  END IF;
END$$;
