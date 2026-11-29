// ใส่ค่าจาก Supabase → Project Settings → API
// ปล่อยว่าง = โหมดออฟไลน์ (เก็บในเบราว์เซอร์เครื่องเดียว)
// anon key เปิดเผยได้ ปลอดภัยเพราะมี Row Level Security (ดู setup.sql)
window.APP_CONFIG = {
  SUPABASE_URL: "https://ofhmlxmpqskhvvbcruuf.supabase.co",        // เช่น "https://abcdxyz.supabase.co"
  SUPABASE_ANON_KEY: "sb_publishable_Mh9pcV_zBN2lepiR0Dif5Q_5RzR-72k"    // เช่น "eyJhbGciOi..."
};
