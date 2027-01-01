create extension if not exists pgcrypto;
create table if not exists public.products (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 sku text not null unique,
 category text not null default 'General',
 stock integer not null default 0 check(stock>=0),
 price numeric(12,2) not null default 0 check(price>=0),
 reorder integer not null default 0 check(reorder>=0),
 unit text not null default 'units',
 created_at timestamptz not null default now()
);
alter table public.products enable row level security;
-- The Netlify Function uses the service-role key server-side. Never expose it in browser code.
