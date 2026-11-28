-- ========================================================
-- AniQuest Supabase Schema
-- Run this in the Supabase Dashboard -> SQL Editor -> New query
-- ========================================================

create table if not exists public.anime_diary (
  id uuid default gen_random_uuid() primary key,
  title text not null,
  status text not null check (status in ('to-watch', 'completed')),
  rating integer check (rating >= 1 and rating <= 10),
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Enable Row Level Security (RLS)
alter table public.anime_diary enable row level security;

-- Allow anonymous read access
create policy "Allow public read access"
  on public.anime_diary
  for select
  using (true);

-- Allow anonymous insert access
create policy "Allow public insert"
  on public.anime_diary
  for insert
  with check (true);

-- Allow anonymous update access
create policy "Allow public update"
  on public.anime_diary
  for update
  using (true);

-- Allow anonymous delete access
create policy "Allow public delete"
  on public.anime_diary
  for delete
  using (true);
