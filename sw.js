// ให้ติดตั้งเป็นแอปบนมือถือได้ (จำเป็นสำหรับเมนู "แชร์" เข้าแอป) — ไม่ได้แคชอะไร
self.addEventListener('install', () => self.skipWaiting());
self.addEventListener('activate', e => e.waitUntil(self.clients.claim()));
self.addEventListener('fetch', () => {});
