-- A.Hamza Traders cloud backup table
-- Run this once in Supabase Dashboard > SQL Editor > New query > Run.
create table if not exists public.aht_business_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.aht_business_data enable row level security;

drop policy if exists "Users can read own AHT data" on public.aht_business_data;
create policy "Users can read own AHT data"
on public.aht_business_data for select
to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can insert own AHT data" on public.aht_business_data;
create policy "Users can insert own AHT data"
on public.aht_business_data for insert
to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Users can update own AHT data" on public.aht_business_data;
create policy "Users can update own AHT data"
on public.aht_business_data for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);
