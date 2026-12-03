// scripts/test_pwa_offline.mjs
// Verification of Stage 4: PWA (Progressive Web App) & Offline Mode

import http from 'http';

const BASE_URL = 'http://localhost:3001';

let passed = 0;
let failed = 0;

function assert(condition, message, details = '') {
  if (condition) {
    console.log(`  ✅ [PASS] ${message} ${details}`);
    passed++;
  } else {
    console.error(`  ❌ [FAIL] ${message} ${details}`);
    failed++;
  }
}

function fetchUrl(path) {
  return new Promise((resolve, reject) => {
    const url = new URL(path, BASE_URL);
    http.get(url, (res) => {
      let data = '';
      res.on('data', (chunk) => (data += chunk));
      res.on('end', () => {
        resolve({
          status: res.statusCode,
          headers: res.headers,
          body: data,
        });
      });
    }).on('error', reject);
  });
}

async function runPwaTests() {
  console.log('🧪 Testing Stage 4: PWA & Offline Readiness Features...\n');

  // --- 1. Manifest Webmanifest ---
  console.log('--- 1. Testing Web App Manifest (/manifest.webmanifest) ---');
  try {
    const res = await fetchUrl('/manifest.webmanifest');
    assert(res.status === 200, 'GET /manifest.webmanifest returns HTTP 200');
    const manifest = JSON.parse(res.body);
    assert(manifest.name === 'رفيق AI – رفيق الطالب اليمني', 'App name is "رفيق AI – رفيق الطالب اليمني"');
    assert(manifest.short_name === 'رفيق AI', 'Short name is "رفيق AI"');
    assert(manifest.display === 'standalone', 'Display mode is standalone');
    assert(manifest.theme_color === '#0284c7', 'Theme color is #0284c7 (Sky)');
    assert(manifest.background_color === '#0a192f', 'Background color is #0a192f');
    assert(manifest.start_url === '/', 'Start URL is "/"');
    assert(Array.isArray(manifest.icons) && manifest.icons.length >= 3, 'Includes at least 3 icon variants');
    assert(manifest.icons.some((i) => i.src.includes('192')), 'Includes 192x192 icon');
    assert(manifest.icons.some((i) => i.src.includes('512')), 'Includes 512x512 icon');
    assert(Array.isArray(manifest.shortcuts) && manifest.shortcuts.length >= 3, 'Includes PWA quick app shortcuts');
  } catch (err) {
    assert(false, 'Manifest validation failed', String(err));
  }

  // --- 2. Manifest JSON fallback ---
  console.log('\n--- 2. Testing Web App Manifest JSON fallback (/manifest.json) ---');
  try {
    const jsonRes = await fetchUrl('/manifest.json');
    assert(jsonRes.status === 200, 'GET /manifest.json returns HTTP 200');
    const manifestJson = JSON.parse(jsonRes.body);
    assert(manifestJson.name === 'رفيق AI – رفيق الطالب اليمني', 'Fallback JSON has valid name');
  } catch (err) {
    assert(false, 'Manifest JSON fallback failed', String(err));
  }

  // --- 3. Service Worker File & Strategies ---
  console.log('\n--- 3. Testing Service Worker (/sw.js) ---');
  try {
    const swRes = await fetchUrl('/sw.js');
    assert(swRes.status === 200, 'GET /sw.js returns HTTP 200 OK');
    const swContent = swRes.body;
    assert(swContent.includes('STATIC_CACHE_NAME') && swContent.includes('DYNAMIC_CACHE_NAME'), 'Defines static and dynamic cache versions');
    assert(swContent.includes("request.mode === 'navigate'"), 'Implements SPA navigation offline catch (offline route fallback to /index.html)');
    assert(swContent.includes("url.pathname.startsWith('/api/')"), 'Implements Network-First with Cache fallback for /api/');
    assert(swContent.includes('PRECACHE_ASSETS'), 'Precaches app shell and core assets');
    assert(swContent.includes('self.skipWaiting()'), 'Calls skipWaiting on install');
    assert(swContent.includes('self.clients.claim()'), 'Calls clients.claim on activate');
  } catch (err) {
    assert(false, 'Service worker validation failed', String(err));
  }

  // --- 4. App Icons & Graphic Assets ---
  console.log('\n--- 4. Testing PWA Icons & Visual Assets ---');
  try {
    const ico192 = await fetchUrl('/icon-192.png');
    assert(ico192.status === 200, 'GET /icon-192.png returns HTTP 200');

    const ico512 = await fetchUrl('/icon-512.png');
    assert(ico512.status === 200, 'GET /icon-512.png returns HTTP 200');

    const favSvg = await fetchUrl('/favicon.svg');
    assert(favSvg.status === 200, 'GET /favicon.svg returns HTTP 200');
    assert(favSvg.body.includes('<svg'), 'Favicon is valid SVG');

    const iconSvg = await fetchUrl('/icon.svg');
    assert(iconSvg.status === 200, 'GET /icon.svg returns HTTP 200');
  } catch (err) {
    assert(false, 'Icons validation failed', String(err));
  }

  // --- 5. Index.html PWA Meta Tags ---
  console.log('\n--- 5. Testing index.html PWA Integration ---');
  try {
    const htmlRes = await fetchUrl('/index.html');
    assert(htmlRes.status === 200, 'GET /index.html returns HTTP 200');
    const html = htmlRes.body;
    assert(html.includes('manifest.webmanifest'), 'Links to /manifest.webmanifest');
    assert(html.includes('theme-color') && html.includes('#0284c7'), 'Contains theme-color #0284c7 meta tag');
    assert(html.includes('mobile-web-app-capable'), 'Contains mobile-web-app-capable meta tag');
    assert(html.includes('apple-mobile-web-app-title'), 'Contains apple-mobile-web-app-title meta tag');
    assert(html.includes('apple-touch-icon'), 'Links apple-touch-icon');
  } catch (err) {
    assert(false, 'index.html meta validation failed', String(err));
  }

  console.log('\n======================================================');
  console.log(`PWA SUITE RESULTS: ${passed} passed, ${failed} failed.`);
  console.log('======================================================');

  if (failed > 0) process.exit(1);
}

runPwaTests().catch((err) => {
  console.error('Fatal error:', err);
  process.exit(1);
});
