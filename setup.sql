-- รันใน Supabase → SQL Editor ครั้งเดียว
create table if not exists public.recipes (
  id          text primary key,
  data        jsonb not null,
  updated_at  timestamptz not null default now()
);

alter table public.recipes enable row level security;

-- ใครก็อ่านได้ (เปิดเว็บดูสูตรได้โดยไม่ต้องล็อกอิน)
create policy "public read" on public.recipes
  for select using (true);

-- เพิ่ม/แก้/ลบ ได้เฉพาะคนที่ล็อกอิน
create policy "auth insert" on public.recipes
  for insert to authenticated with check (true);
create policy "auth update" on public.recipes
  for update to authenticated using (true) with check (true);
create policy "auth delete" on public.recipes
  for delete to authenticated using (true);
