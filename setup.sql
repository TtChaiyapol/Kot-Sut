-- รันใน Supabase → SQL Editor ครั้งเดียว (ไม่บังคับ — ถ้าไม่ทำ เว็บจะเก็บเด็คในเบราว์เซอร์แทน)
create table if not exists public.decks (
  id          text primary key,
  data        jsonb not null,
  updated_at  timestamptz not null default now()
);

alter table public.decks enable row level security;

-- อ่าน/เขียน/ลบ ได้เฉพาะคนที่ล็อกอิน (เด็คส่วนตัว)
create policy "auth read" on public.decks
  for select to authenticated using (true);
create policy "auth insert" on public.decks
  for insert to authenticated with check (true);
create policy "auth update" on public.decks
  for update to authenticated using (true) with check (true);
create policy "auth delete" on public.decks
  for delete to authenticated using (true);
