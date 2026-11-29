-- Akaun Ejen: jalankan sekali dalam Supabase > SQL Editor > New query > Run

-- 1. Jadual data (order, produk, tetapan, bayaran)
create table if not exists public.docs (
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  col        text not null,
  id         text not null,
  data       jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, col, id)
);

-- Benarkan app (pengguna log masuk) guna jadual ini melalui Data API
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.docs to authenticated;

-- 2. Setiap pengguna hanya nampak data sendiri
alter table public.docs enable row level security;
drop policy if exists "docs milik sendiri" on public.docs;
create policy "docs milik sendiri" on public.docs
  for all to authenticated
  using (user_id = auth.uid())
  with check (user_id = auth.uid());

-- 3. Kemas kini terus antara phone dan PC
do $$ begin
  alter publication supabase_realtime add table public.docs;
exception when duplicate_object then null; end $$;

-- 4. Simpanan resit (private)
insert into storage.buckets (id, name, public)
values ('resit', 'resit', false)
on conflict (id) do nothing;

drop policy if exists "resit baca sendiri" on storage.objects;
create policy "resit baca sendiri" on storage.objects
  for select to authenticated
  using (bucket_id = 'resit' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "resit muat naik sendiri" on storage.objects;
create policy "resit muat naik sendiri" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'resit' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "resit padam sendiri" on storage.objects;
create policy "resit padam sendiri" on storage.objects
  for delete to authenticated
  using (bucket_id = 'resit' and (storage.foldername(name))[1] = auth.uid()::text);
