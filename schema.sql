-- À exécuter uniquement dans le nouveau projet Supabase LYNN.
create table public.orders (
 id uuid primary key default gen_random_uuid(),
 created_at timestamptz not null default now(),
 customer_name text not null check (length(trim(customer_name)) between 1 and 80),
 phone text not null check (length(trim(phone)) between 1 and 24),
 address text not null check (length(trim(address)) between 1 and 150),
 baobab_qty integer not null check (baobab_qty between 0 and 99),
 bissap_qty integer not null check (bissap_qty between 0 and 99),
 total_fcfa integer generated always as (baobab_qty * 2500 + bissap_qty * 2000) stored,
 status text not null default 'pending' check (status in ('pending','confirmed','delivered','cancelled')),
 check (baobab_qty + bissap_qty > 0)
);
alter table public.orders enable row level security;
revoke all on public.orders from anon, authenticated;
grant insert (customer_name,phone,address,baobab_qty,bissap_qty) on public.orders to anon, authenticated;
create policy "Public order submission" on public.orders for insert to anon, authenticated with check (status = 'pending');
-- Administrative access is via Supabase dashboard until authenticated admin UI is configured.
