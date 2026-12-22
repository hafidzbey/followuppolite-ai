-- 0001_init.sql — skema awal FollowUpPolite AI (integrasi Supabase + Better Auth).
--
-- Status: KODE INTEGRASI SIAP, BELUM LIVE. Tidak ada project Supabase yang
-- terhubung ke repo ini. Jalankan hanya setelah membuat project dan
-- membaca docs/SUPABASE.md.
--
-- Prinsip:
--   1. Better Auth memiliki tabel identitasnya (user, session, account,
--      verification) dari migrasinya sendiri. File ini tidak membuat
--      tabel user kedua; tabel bisnis merujuk user.id lewat owner_id.
--   2. RLS aktif default-deny di semua tabel, policy owner-only sebagai
--      pertahanan berlapis untuk akses client dengan JWT sub = user id.
--   3. Akses utama lewat server (service role melewati RLS), jadi
--      otorisasi owner WAJIB dicek di server pada setiap query.
--   4. Bucket Storage untuk file user = privat, akses signed URL dari
--      server setelah cek otorisasi.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id text primary key,
  display_name text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.calls (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  client_name text, transcript text, summary text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists calls_owner_idx
  on public.calls (owner_id, created_at desc);

create table if not exists public.action_items (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  call_id uuid references public.calls(id) on delete cascade, title text not null, assignee text, due_date date, done boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists action_items_owner_idx
  on public.action_items (owner_id, created_at desc);

create table if not exists public.followup_drafts (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  call_id uuid references public.calls(id) on delete cascade, subject text, body text not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists followup_drafts_owner_idx
  on public.followup_drafts (owner_id, created_at desc);

alter table public.profiles enable row level security;

create policy "profiles owner select" on public.profiles
  for select using (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner insert" on public.profiles
  for insert with check (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner update" on public.profiles
  for update using (id = (auth.jwt() ->> 'sub'))
  with check (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner delete" on public.profiles
  for delete using (id = (auth.jwt() ->> 'sub'));

alter table public.calls enable row level security;

create policy "calls owner select" on public.calls
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "calls owner insert" on public.calls
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "calls owner update" on public.calls
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "calls owner delete" on public.calls
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

alter table public.action_items enable row level security;

create policy "action_items owner select" on public.action_items
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "action_items owner insert" on public.action_items
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "action_items owner update" on public.action_items
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "action_items owner delete" on public.action_items
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

alter table public.followup_drafts enable row level security;

create policy "followup_drafts owner select" on public.followup_drafts
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "followup_drafts owner insert" on public.followup_drafts
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "followup_drafts owner update" on public.followup_drafts
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "followup_drafts owner delete" on public.followup_drafts
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

-- Tanpa JWT ber-klaim sub yang cocok, anon key polos tidak punya akses
-- (default-deny). Tabel Better Auth jangan diekspos ke anon/authenticated;
-- aktifkan RLS tanpa policy publik di tabel-tabel itu.
