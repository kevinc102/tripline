-- Tripline reviews. Paste all of this into Supabase > SQL Editor and press Run. Safe to run twice.
create table if not exists public.reviews (
  trip_id text not null references public.trips(id) on delete cascade,
  author uuid not null default auth.uid() references auth.users on delete cascade,
  rating int not null check (rating between 1 and 5),
  body text not null default '' check (char_length(body) <= 1000),
  created_at timestamptz not null default now(),
  primary key (trip_id, author)
);
alter table public.reviews enable row level security;
grant select on public.reviews to anon, authenticated;
grant insert, update, delete on public.reviews to authenticated;

drop policy if exists "reviews are readable" on public.reviews;
drop policy if exists "review shared trips of others" on public.reviews;
drop policy if exists "update own review" on public.reviews;
drop policy if exists "delete own review" on public.reviews;
create policy "reviews are readable" on public.reviews for select using (true);
create policy "review shared trips of others" on public.reviews for insert with check (
  auth.uid() = author and exists (select 1 from public.trips t where t.id = trip_id and t.shared and t.owner <> auth.uid()));
create policy "update own review" on public.reviews for update using (auth.uid() = author) with check (auth.uid() = author);
create policy "delete own review" on public.reviews for delete using (auth.uid() = author);
