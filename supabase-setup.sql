-- Tripline database setup. Paste all of this into Supabase > SQL Editor and press Run.
create table if not exists public.profiles (
  id uuid primary key references auth.users on delete cascade,
  handle text unique not null check (handle ~ '^[a-z0-9._]{3,20}$'),
  friends uuid[] not null default '{}',
  updated_at timestamptz not null default now()
);
create table if not exists public.trips (
  id text primary key,
  owner uuid not null default auth.uid() references auth.users on delete cascade,
  shared boolean not null default false,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
alter table public.trips enable row level security;

grant select on public.profiles, public.trips to anon, authenticated;
grant insert, update on public.profiles to authenticated;
grant insert, update, delete on public.trips to authenticated;

create policy "profiles are readable" on public.profiles for select using (true);
create policy "create own profile" on public.profiles for insert with check (auth.uid() = id);
create policy "update own profile" on public.profiles for update using (auth.uid() = id);

create policy "read shared or own trips" on public.trips for select using (shared or auth.uid() = owner);
create policy "create own trips" on public.trips for insert with check (auth.uid() = owner);
create policy "update own trips" on public.trips for update using (auth.uid() = owner);
create policy "delete own trips" on public.trips for delete using (auth.uid() = owner);

insert into storage.buckets (id, name, public) values ('photos', 'photos', true) on conflict (id) do nothing;
create policy "photos are public" on storage.objects for select using (bucket_id = 'photos');
create policy "upload to own folder" on storage.objects for insert to authenticated
  with check (bucket_id = 'photos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "delete own photos" on storage.objects for delete to authenticated
  using (bucket_id = 'photos' and (storage.foldername(name))[1] = auth.uid()::text);
