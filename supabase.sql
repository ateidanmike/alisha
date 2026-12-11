-- Run this once in Supabase: SQL Editor → New query → paste → Run.
create table if not exists public.records (
  id          text primary key,
  reg_no      text not null unique,
  company     text default '',
  status      text not null,
  pending     text default '',
  remarks     text default '',
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

alter table public.records enable row level security;

-- No sign-in: anyone with the site can look up, add, edit and delete.
create policy "public read"   on public.records for select using (true);
create policy "public insert" on public.records for insert with check (true);
create policy "public update" on public.records for update using (true) with check (true);
create policy "public delete" on public.records for delete using (true);

-- Live updates across open tabs
alter publication supabase_realtime add table public.records;

-- Starter record
insert into public.records (id, reg_no, status, pending, remarks)
values ('PVT-PQ1EJKJD', 'PVT-PQ1EJKJD', 'APPROVED', 'Printing', 'Printing and Signing')
on conflict (id) do nothing;
