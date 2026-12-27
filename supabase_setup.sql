-- Run this SQL once in Supabase Dashboard > SQL Editor.
-- This table stores one encrypted-in-transit JSON backup per authenticated user.
create table if not exists public.shopledger_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.shopledger_state enable row level security;
drop policy if exists "Users can read own ShopLedger backup" on public.shopledger_state;
create policy "Users can read own ShopLedger backup"
on public.shopledger_state for select
using (auth.uid() = user_id);
drop policy if exists "Users can insert own ShopLedger backup" on public.shopledger_state;
create policy "Users can insert own ShopLedger backup"
on public.shopledger_state for insert
with check (auth.uid() = user_id);
drop policy if exists "Users can update own ShopLedger backup" on public.shopledger_state;
create policy "Users can update own ShopLedger backup"
on public.shopledger_state for update
using (auth.uid() = user_id)
with check (auth.uid() = user_id);
