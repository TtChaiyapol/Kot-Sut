# 🃏 Digimon Deck Builder

เว็บจัดเด็ค Digimon Card Game / Digimon Alysion ไว้ใช้เอง — หน้าเว็บไฟล์เดียว โฮสต์ฟรีบน **GitHub Pages**

| ไฟล์ | หน้าที่ |
|---|---|
| `index.html` | ตัวเว็บ (ค้นหาการ์ด, กรองสี/ประเภท/เลเวล/ชุด, จัดเด็ค, เทียบคอลเลกชัน, import/export) |
| `config.js` | ชุดการ์ดที่มีใน Alysion + ค่า Supabase (ไม่บังคับ) |
| `setup.sql` | สร้างตาราง `decks` ใน Supabase ถ้าอยาก sync เด็คข้ามเครื่อง |

## ข้อมูลการ์ดมาจากไหน
ดึงสดจาก public API ของ [DigimonCard.io](https://digimoncard.io) (`/api-public/search`) ตอนเปิดเว็บ
รูปการ์ดโหลดจาก `images.digimoncard.io` — ถ้ารูปไม่ขึ้น จะแสดงเป็นกล่องสีพร้อมชื่อแทน

ข้อจำกัด: เป็นข้อมูลการ์ด TCG ตัวจริง — การ์ด/ลายที่มีเฉพาะในเกม Alysion (เช่นรหัส SD) จะไม่มี
ตัวกรอง "ชุดที่มีใน Alysion" ใช้รายการ `ALYSION_SETS` ใน `config.js` (แก้ได้)

## ใช้งาน
- คลิกการ์ด = เพิ่มลงเด็ค, คลิกขวา = ลด, ปุ่ม **i** = ดูเอฟเฟกต์
- กติกา: รหัสเดียวกันไม่เกิน 4 ใบ, Main 50, Digi-Egg ไม่เกิน 5
- **📦 คอลเลกชัน** → เลือก `cards.csv` (คอลัมน์ `name`, `count`) → เว็บจะบอกว่าแต่ละเด็คขาดใบไหน (เทียบตามชื่อ)
- **Export/Import** ใช้รูปแบบบรรทัดละใบ `4 Imperialdramon Dragon Mode BT3-031`

## เก็บเด็คที่ไหน
- ค่าเริ่มต้น: localStorage ของเบราว์เซอร์ (เห็นแค่เครื่องนี้)
- ถ้าอยาก sync: รัน `setup.sql` ใน Supabase → สร้าง user ใน Authentication → ใส่ URL/anon key ใน `config.js` → กด 🔐 เข้าสู่ระบบในเว็บ

## รันในเครื่อง
ต้องเปิดผ่าน http server (ไม่ใช่ดับเบิลคลิกไฟล์) เช่น `jwebserver -p 8080 -d .` แล้วเปิด http://127.0.0.1:8080
