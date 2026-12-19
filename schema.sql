-- Teamscore database
-- Plak dit hele bestand in Supabase > SQL Editor en klik op Run.

create table if not exists settings (
  id int primary key default 1 check (id = 1),
  team text not null default 'Mijn team',
  season text not null default 'Seizoen 2026/27'
);
insert into settings (id) values (1) on conflict do nothing;

-- E-mailadressen van wie mag invullen (de trainer)
create table if not exists trainers (
  email text primary key
);

create table if not exists players (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  nr int not null default 0,
  pos int not null default 2 check (pos between 0 and 3), -- 0 keeper, 1 verdediger, 2 middenvelder, 3 aanvaller
  created_at timestamptz not null default now()
);

create table if not exists matches (
  id uuid primary key default gen_random_uuid(),
  date date not null,
  opp text not null,
  home boolean not null default true,
  gf int,  -- goals voor ons
  ga int,  -- goals tegen
  motm uuid references players(id) on delete set null
);

create table if not exists stats (
  match_id uuid not null references matches(id) on delete cascade,
  player_id uuid not null references players(id) on delete cascade,
  min int not null default 90,
  g int not null default 0,
  a int not null default 0,
  r numeric(3,1) check (r between 1 and 10),
  yc int not null default 0,
  rc int not null default 0,
  primary key (match_id, player_id)
);

-- Is de ingelogde gebruiker een trainer?
create or replace function is_trainer() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from trainers where lower(email) = lower(auth.jwt() ->> 'email')
  );
$$;
grant execute on function is_trainer() to anon, authenticated;

-- Beveiliging: iedereen mag lezen, alleen trainers mogen schrijven
alter table settings enable row level security;
alter table trainers enable row level security;  -- geen policies: niet leesbaar via de app
alter table players  enable row level security;
alter table matches  enable row level security;
alter table stats    enable row level security;

do $$
declare t text;
begin
  foreach t in array array['settings','players','matches','stats'] loop
    execute format('drop policy if exists "iedereen leest" on %I', t);
    execute format('drop policy if exists "trainer schrijft" on %I', t);
    execute format('create policy "iedereen leest" on %I for select using (true)', t);
    execute format('create policy "trainer schrijft" on %I for all to authenticated using (is_trainer()) with check (is_trainer())', t);
  end loop;
end $$;

grant select on settings, players, matches, stats to anon, authenticated;
grant insert, update, delete on settings, players, matches, stats to authenticated;
