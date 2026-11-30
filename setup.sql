-- รันใน Supabase → SQL Editor (รันซ้ำได้) — ถ้าไม่ทำ เว็บจะเก็บเด็คในเบราว์เซอร์และดึงการ์ดจาก API แทน
create table if not exists public.decks (
  id          text primary key,
  data        jsonb not null,
  updated_at  timestamptz not null default now()
);

alter table public.decks enable row level security;

-- อ่าน/เขียน/ลบ ได้เฉพาะคนที่ล็อกอิน (เด็คส่วนตัว)
drop policy if exists "auth read" on public.decks;
create policy "auth read" on public.decks
  for select to authenticated using (true);
drop policy if exists "auth insert" on public.decks;
create policy "auth insert" on public.decks
  for insert to authenticated with check (true);
drop policy if exists "auth update" on public.decks;
create policy "auth update" on public.decks
  for update to authenticated using (true) with check (true);
drop policy if exists "auth delete" on public.decks;
create policy "auth delete" on public.decks
  for delete to authenticated using (true);

-- ---------- ฐานข้อมูลการ์ด (การ์ดที่มีในเกม Alysion) ----------
-- เว็บจะโหลดการ์ดจากตารางนี้ก่อน ถ้าว่างหรือยังไม่สร้าง จะดึงจาก API ของ digimoncard.io แทน
create table if not exists public.card_sets (
  code        text primary key,               -- เช่น BT1, ST2
  note        text,
  added_at    timestamptz not null default now()
);

create table if not exists public.cards (
  id          text primary key,               -- รหัสการ์ด เช่น BT3-031
  set_code    text not null,                  -- เช่น BT3
  source      text not null default 'api',    -- 'api' = ดึงจาก digimoncard.io, 'manual' = กรอกเอง (การ์ดเฉพาะในเกม)
  data        jsonb not null,
  updated_at  timestamptz not null default now()
);
create index if not exists cards_set_code_idx on public.cards (set_code);

alter table public.card_sets enable row level security;
alter table public.cards enable row level security;

-- ข้อมูลการ์ดเป็นข้อมูลสาธารณะ ใครก็อ่านได้ / แก้ได้เฉพาะคนที่ล็อกอิน
drop policy if exists "public read" on public.card_sets;
create policy "public read" on public.card_sets for select using (true);
drop policy if exists "auth write" on public.card_sets;
create policy "auth write" on public.card_sets for all to authenticated using (true) with check (true);
drop policy if exists "public read" on public.cards;
create policy "public read" on public.cards for select using (true);
drop policy if exists "auth write" on public.cards;
create policy "auth write" on public.cards for all to authenticated using (true) with check (true);

-- สิทธิ์ระดับตาราง (โปรเจกต์ Supabase ใหม่ๆ ไม่ให้สิทธิ์ anon/authenticated อัตโนมัติ) — RLS ข้างบนยังคุมอีกชั้น
grant select on public.cards, public.card_sets to anon, authenticated;
grant insert, update, delete on public.cards, public.card_sets to authenticated;
grant select, insert, update, delete on public.decks to authenticated;
grant select on public.decks to anon;  -- ให้เว็บเช็กว่ามีตารางได้ตอนยังไม่ล็อกอิน (RLS ไม่คืนแถวให้ anon)
