// ใส่ค่าจาก Supabase → Project Settings → API
// ปล่อยว่าง = โหมดออฟไลน์ (เก็บในเบราว์เซอร์เครื่องเดียว)
// anon key เปิดเผยได้ ปลอดภัยเพราะมี Row Level Security (ดู setup.sql)
window.APP_CONFIG = {
  SUPABASE_URL: "",        // เช่น "https://abcdxyz.supabase.co"
  SUPABASE_ANON_KEY: ""    // เช่น "eyJhbGciOi..."
};
