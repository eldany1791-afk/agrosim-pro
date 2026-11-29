create table if not exists public.cultivation_profiles (
    user_id uuid primary key references auth.users (id) on delete cascade,
    crop_id text not null default 'tomate'
        check (crop_id in ('tomate', 'lechuga', 'papa', 'fresa')),
    week smallint not null default 1 check (week between 1 and 4),
    harvests integer not null default 0 check (harvests >= 0),
    irrigation smallint not null default 60 check (irrigation between 0 and 100),
    temperature smallint not null default 24 check (temperature between 5 and 40),
    humidity smallint not null default 68 check (humidity between 20 and 100),
    updated_at timestamptz not null default now()
);

alter table public.cultivation_profiles enable row level security;

revoke all on public.cultivation_profiles from anon;
grant select, insert, update on public.cultivation_profiles to authenticated;

drop policy if exists cultivation_profiles_select_own on public.cultivation_profiles;
create policy cultivation_profiles_select_own
    on public.cultivation_profiles
    for select
    to authenticated
    using (auth.uid() = user_id);

drop policy if exists cultivation_profiles_insert_own on public.cultivation_profiles;
create policy cultivation_profiles_insert_own
    on public.cultivation_profiles
    for insert
    to authenticated
    with check (auth.uid() = user_id);

drop policy if exists cultivation_profiles_update_own on public.cultivation_profiles;
create policy cultivation_profiles_update_own
    on public.cultivation_profiles
    for update
    to authenticated
    using (auth.uid() = user_id)
    with check (auth.uid() = user_id);
