-- ChessPulse Supabase Free-Plan Schema (Profiles + Games + Row Level Security)
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  username text,
  bio text default '',
  country text default '🇮🇳',
  avatar_url text default '',
  elo_bullet int default 1200,
  elo_blitz int default 1200,
  elo_rapid int default 1200,
  elo_puzzles int default 1200,
  games_played int default 0,
  wins int default 0,
  losses int default 0,
  draws int default 0,
  coins int default 100,
  xp int default 140,
  favorite_opening text default '',
  playing_style text default 'Balanced',
  updated_at timestamptz default now()
);

create table if not exists public.games (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  white_name text,
  black_name text,
  result text,
  reason text,
  time_control text,
  category text,
  variant text default 'standard',
  eco text,
  opening text,
  pgn text,
  played_at timestamptz default now()
);

create index if not exists idx_games_user_played on public.games (user_id, played_at desc);

alter table public.profiles enable row level security;
alter table public.games enable row level security;

create policy "Users manage own profile" on public.profiles
  for all using (auth.uid() = id) with check (auth.uid() = id);

create policy "Users manage own games" on public.games
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
