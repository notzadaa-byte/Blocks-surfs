-- Blocks Surf online backend foundation (Supabase)
-- Run in Supabase SQL Editor. Enable Auth providers in Supabase before using login.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  nickname text not null check (char_length(nickname) between 1 and 16),
  selected_skin text not null default 'AZUL',
  coins bigint not null default 0 check (coins >= 0),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.best_scores (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  nickname text not null,
  mode text not null check (mode in ('classic','nocoin','lava','ghost','ghostnocoin')),
  distance integer not null check (distance >= 0),
  coins integer not null default 0 check (coins >= 0),
  created_at timestamptz not null default now()
);
create index if not exists best_scores_mode_distance_idx
  on public.best_scores(mode, distance desc, created_at asc);

create table if not exists public.rooms (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  owner_id uuid not null references auth.users(id) on delete cascade,
  team_size smallint not null check (team_size in (1,2,3,4)),
  status text not null default 'waiting' check (status in ('waiting','playing','closed')),
  mode text not null check (mode in ('classic','nocoin')),
  created_at timestamptz not null default now()
);

create table if not exists public.room_members (
  room_id uuid not null references public.rooms(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  team smallint not null default 1 check (team in (1,2)),
  joined_at timestamptz not null default now(),
  primary key(room_id,user_id)
);

create table if not exists public.inventory (
  user_id uuid not null references auth.users(id) on delete cascade,
  item_id text not null,
  item_type text not null check (item_type in ('skin','powerup')),
  unlocked_at timestamptz not null default now(),
  primary key(user_id,item_id)
);

alter table public.profiles enable row level security;
alter table public.best_scores enable row level security;
alter table public.rooms enable row level security;
alter table public.room_members enable row level security;
alter table public.inventory enable row level security;

drop policy if exists "profiles readable" on public.profiles;
create policy "profiles readable" on public.profiles for select using (true);
drop policy if exists "users create own profile" on public.profiles;
create policy "users create own profile" on public.profiles for insert to authenticated with check (auth.uid() = id);
drop policy if exists "users update own profile" on public.profiles;
create policy "users update own profile" on public.profiles for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);

drop policy if exists "scores publicly readable" on public.best_scores;
create policy "scores publicly readable" on public.best_scores for select using (true);
drop policy if exists "users submit own score" on public.best_scores;
create policy "users submit own score" on public.best_scores for insert to authenticated with check (auth.uid() = user_id);
-- Production score submissions must go through a server-side Edge Function that validates runs.
-- Do not expose the Supabase service_role key in the browser.

drop policy if exists "rooms readable" on public.rooms;
create policy "rooms readable" on public.rooms for select to authenticated using (true);
drop policy if exists "users create rooms" on public.rooms;
create policy "users create rooms" on public.rooms for insert to authenticated with check (auth.uid() = owner_id);
drop policy if exists "owners update rooms" on public.rooms;
create policy "owners update rooms" on public.rooms for update to authenticated using (auth.uid() = owner_id) with check (auth.uid() = owner_id);

drop policy if exists "members readable" on public.room_members;
create policy "members readable" on public.room_members for select to authenticated using (true);
drop policy if exists "users join as self" on public.room_members;
create policy "users join as self" on public.room_members for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "users leave as self" on public.room_members;
create policy "users leave as self" on public.room_members for delete to authenticated using (auth.uid() = user_id);

drop policy if exists "inventory readable by owner" on public.inventory;
create policy "inventory readable by owner" on public.inventory for select to authenticated using (auth.uid() = user_id);
drop policy if exists "inventory insert by owner" on public.inventory;
create policy "inventory insert by owner" on public.inventory for insert to authenticated with check (auth.uid() = user_id);
