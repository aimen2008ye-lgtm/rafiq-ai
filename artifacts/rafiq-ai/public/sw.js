// Service Worker for Rafiq AI – PWA & Full Offline Mode
// إصدار ذاكرة التخزين المؤقت
const STATIC_CACHE_NAME = 'rafiq-ai-static-v7';
const DYNAMIC_CACHE_NAME = 'rafiq-ai-dynamic-v7';

// الأصول الأساسية المطلوب تحميلها مسبقاً للعمل بدون إنترنت
const PRECACHE_ASSETS = [
  '/',
  '/index.html',
  '/manifest.webmanifest',
  '/manifest.json',
  '/favicon.svg',
  '/icon.svg',
  '/icon-192.png',
  '/icon-512.png',
];

// 1. مرحلة التثبيت: حفظ الأصول الأساسية
self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(STATIC_CACHE_NAME).then((cache) => {
      console.log('[Rafiq SW] Precaching app shell and core assets...');
      return cache.addAll(PRECACHE_ASSETS);
    }).then(() => self.skipWaiting())
  );
});

// 2. مرحلة التنشيط: حذف النسخ القديمة واستلام التحكم فوراً
self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys().then((keys) => {
      return Promise.all(
        keys.map((key) => {
          if (key !== STATIC_CACHE_NAME && key !== DYNAMIC_CACHE_NAME) {
            console.log('[Rafiq SW] Removing old cache:', key);
            return caches.delete(key);
          }
        })
      );
    }).then(() => self.clients.claim())
  );
});

// 3. معالجة طلبات الشبكة (Fetch) باستراتيجيات ذكية
self.addEventListener('fetch', (event) => {
  const request = event.request;
  const url = new URL(request.url);

  // تجاهل الطلبات غير المدعومة (مثل غير GET أو ملحقات المتصفح)
  if (request.method !== 'GET') {
    return;
  }
  if (!url.protocol.startsWith('http')) {
    return;
  }

  // أ. معالجة طلبات التنقل بين الصفحات (SPA Navigation Requests):
  // إذا طلب المستخدم أي مسار مثل /practice أو /lessons أو /audio أثناء عدم الاتصال بالإنترنت
  // نخدم له index.html المخبأة ليعمل تطبيق React الكامل محلياً بدون إنترنت!
  if (request.mode === 'navigate') {
    event.respondWith(
      fetch(request).catch(() => {
        return caches.match('/index.html').then((cached) => {
          return cached || caches.match('/');
        });
      })
    );
    return;
  }

  // ب. معالجة طلبات الـ API (المناهج والتمارين والصوتيات):
  // استراتيجية Network-First مع السقوط الآمن في الكاش المحلي
  if (url.pathname.startsWith('/api/')) {
    event.respondWith(
      fetch(request)
        .then((networkResponse) => {
          // إذا نجح الاتصال، نقوم بحفظ نسخة محدثة في الكاش الديناميكي
          if (networkResponse && networkResponse.status === 200) {
            const responseToCache = networkResponse.clone();
            caches.open(DYNAMIC_CACHE_NAME).then((cache) => {
              cache.put(request, responseToCache);
            });
          }
          return networkResponse;
        })
        .catch(() => {
          // إذا انقطع الإنترنت، نبحث عن النتيجة المخزنة مسبقاً في الكاش
          return caches.match(request).then((cachedResponse) => {
            if (cachedResponse) {
              return cachedResponse;
            }
            // استجابة احتياطية لمعلومات offline في حالة عدم توفر الكاش
            return new Response(
              JSON.stringify({
                offline: true,
                message: 'أنت في وضع عدم الاتصال بالإنترنت حالياً.',
              }),
              {
                headers: { 'Content-Type': 'application/json' },
                status: 200,
              }
            );
          });
        })
    );
    return;
  }

  // ج. معالجة الأصول الثابتة (JS, CSS, Images, Fonts):
  // استراتيجية Stale-While-Revalidate (خدمة الكاش فوراً وتحديثه بالخلفية)
  event.respondWith(
    caches.match(request).then((cachedResponse) => {
      const fetchPromise = fetch(request).then((networkResponse) => {
        if (networkResponse && networkResponse.status === 200) {
          const responseToCache = networkResponse.clone();
          caches.open(STATIC_CACHE_NAME).then((cache) => {
            cache.put(request, responseToCache);
          });
        }
        return networkResponse;
      }).catch(() => {
        // فشل الشبكة - تم تقديم الكاش بالفعل
      });

      return cachedResponse || fetchPromise;
    })
  );
});
