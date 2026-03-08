-- Copy and paste this into your Supabase SQL Editor
-- This will create the necessary tables and RLS policies

create table if not exists public.categories (
  id uuid default gen_random_uuid() primary key,
  name text not null,
  icon text not null,
  color text not null,
  user_id uuid references auth.users(id) on delete cascade
);

create table if not exists public.expenses (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references auth.users(id) on delete cascade not null,
  amount numeric not null,
  description text,
  category_id uuid references public.categories(id) on delete set null,
  date timestamp with time zone default now() not null
);

-- RLS (Row Level Security)
alter table public.categories enable row level security;
alter table public.expenses enable row level security;

-- Policies for Categories
create policy "Users can see their own categories" on public.categories
  for select using (auth.uid() = user_id or user_id is null);

create policy "Users can insert their own categories" on public.categories
  for insert with check (auth.uid() = user_id);

-- Policies for Expenses
create policy "Users can see their own expenses" on public.expenses
  for select using (auth.uid() = user_id);

create policy "Users can insert their own expenses" on public.expenses
  for insert with check (auth.uid() = user_id);

create policy "Users can update their own expenses" on public.expenses
  for update using (auth.uid() = user_id);

create policy "Users can delete their own expenses" on public.expenses
  for delete using (auth.uid() = user_id);

-- Initial Categories
insert into public.categories (name, icon, color) values
  ('Food', 'utensils', '#FF9500'),
  ('Transport', 'car', '#007AFF'),
  ('Shopping', 'shopping-bag', '#FF2D55'),
  ('Entertainment', 'film', '#5856D6'),
  ('Health', 'heart', '#4CD964'),
  ('Utilities', 'zap', '#FFCC00'),
  ('Other', 'grid', '#8E8E93')
on conflict do nothing;
