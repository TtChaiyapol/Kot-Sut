# 🍳 สมุดสูตรอาหาร

เว็บบันทึกสูตรอาหาร — หน้าเว็บโฮสต์ฟรีบน **GitHub Pages**, ข้อมูลเก็บฟรีบน **Supabase**

| ไฟล์ | หน้าที่ |
|---|---|
| `index.html` | ตัวเว็บ (ค้นหา, แท็ก, เพิ่ม/แก้/ลบ, จับเวลา, พิมพ์, login) |
| `config.js` | ใส่ URL + anon key ของ Supabase |
| `setup.sql` | สร้างตาราง + สิทธิ์ (รันครั้งเดียว) |
| `recipes.js` | สูตรตั้งต้น / ใช้ตอนโหมดออฟไลน์ |

## 1) ตั้งค่า Supabase (ฟรี)
1. สมัคร https://supabase.com → **New project**
2. **SQL Editor** → วางเนื้อหา `setup.sql` → Run
3. **Authentication → Users → Add user** → สร้างอีเมล/รหัสผ่านของเรา (ติ๊ก Auto Confirm)
4. **Authentication → Sign In / Providers** → ปิด *Allow new users to sign up* (กันคนอื่นสมัครมาแก้สูตร)
5. **Project Settings → API** → copy `Project URL` และ `anon public key` ไปใส่ `config.js`

## 2) Deploy ขึ้น GitHub Pages
```bash
git init && git add . && git commit -m "init recipe book"
git branch -M main
git remote add origin https://github.com/<username>/recipe-book.git
git push -u origin main
```
Repo → **Settings → Pages** → Branch `main` / `(root)` → Save
เว็บจะอยู่ที่ `https://<username>.github.io/recipe-book/`

## 3) ใช้งาน
- เปิดเว็บ → **🔐 เข้าสู่ระบบ** → กด **นำเข้าสูตรจาก recipes.js** (ครั้งแรก)
- คนทั่วไปเปิดดูได้ แต่เพิ่ม/แก้/ลบได้เฉพาะตอนล็อกอิน
- ทุกเครื่องเห็นข้อมูลเดียวกันทันที

> anon key ใส่ใน repo public ได้ ปลอดภัยเพราะมี Row Level Security คุมสิทธิ์
> ⚠️ Supabase free tier จะ **pause โปรเจกต์ถ้าไม่มีการใช้งาน 7 วัน** — กด Restore ใน dashboard ได้ ข้อมูลไม่หาย
