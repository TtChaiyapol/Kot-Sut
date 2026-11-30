// ใส่ค่าจาก Supabase → Project Settings → API (ไม่บังคับ)
// ปล่อยว่าง หรือยังไม่ได้สร้างตาราง decks = เก็บเด็คในเบราว์เซอร์เครื่องนี้
// anon key เปิดเผยได้ ปลอดภัยเพราะมี Row Level Security (ดู setup.sql)
window.APP_CONFIG = {
  SUPABASE_URL: "https://ofhmlxmpqskhvvbcruuf.supabase.co",
  SUPABASE_ANON_KEY: "sb_publishable_Mh9pcV_zBN2lepiR0Dif5Q_5RzR-72k",
  // ชุดการ์ดที่มีในเกม Digimon Alysion — เพิ่มเมื่อเกมออกชุดใหม่
  ALYSION_SETS: ["BT1", "BT2", "BT3", "BT4", "ST1", "ST2", "ST3", "ST4", "ST5", "ST6"]
};
