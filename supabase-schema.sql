-- Стартовая схема Supabase для 2К17.
-- Это заготовка для следующего этапа; не запускайте публичный доступ без настройки RLS.

create table if not exists worlds (
  id uuid primary key default gen_random_uuid(),
  name text not null default '2К17',
  game_date date not null default '2017-12-08',
  game_time text not null default '20:17',
  created_at timestamptz not null default now()
);

create table if not exists characters (
  id uuid primary key default gen_random_uuid(),
  world_id uuid not null references worlds(id) on delete cascade,
  slug text not null,
  display_name text not null,
  age int,
  profile jsonb not null default '{}'::jsonb,
  private_state jsonb not null default '{}'::jsonb,
  unique(world_id, slug)
);

create table if not exists relationships (
  world_id uuid not null references worlds(id) on delete cascade,
  character_a uuid not null references characters(id) on delete cascade,
  character_b uuid not null references characters(id) on delete cascade,
  score int not null default 0,
  state jsonb not null default '{}'::jsonb,
  primary key(world_id, character_a, character_b)
);

create table if not exists messages (
  id bigint generated always as identity primary key,
  world_id uuid not null references worlds(id) on delete cascade,
  conversation_key text not null,
  sender_slug text not null,
  body text not null,
  created_at timestamptz not null default now()
);

create table if not exists posts (
  id bigint generated always as identity primary key,
  world_id uuid not null references worlds(id) on delete cascade,
  author_slug text not null,
  body text not null,
  created_at timestamptz not null default now()
);

create table if not exists world_events (
  id bigint generated always as identity primary key,
  world_id uuid not null references worlds(id) on delete cascade,
  event_type text not null,
  payload jsonb not null default '{}'::jsonb,
  occurs_at timestamptz,
  created_at timestamptz not null default now()
);
