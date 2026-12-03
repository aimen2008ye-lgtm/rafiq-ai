# دليل النشر والاستضافة الإنتاجية – DEPLOYMENT.md

يهدف هذا الدليل إلى توفير إجراءات نشر المنصة على خادم سحابي حقيقي (VPS) بنظام Linux (Ubuntu/Debian) وربطها بالدومين الخاص وتفعيل شهادة الأمان HTTPS.

---

## 1. الخيار الموصى به: VPS منخفض التكلفة

نظراً لمحدودية الميزانية ومتطلبات النظام (Node.js + PostgreSQL + معالجة الذكاء الاصطناعي):
- **المواصفات الموصى بها:** 2 vCPU، 4 GB RAM، 40 GB SSD.
- **المزودات المقترحة:** Hetzner Cloud (حوالي 4-6 يورو شهرياً) أو Contabo أو DigitalOcean.

---

## 2. متطلبات الخادم (Server Setup)

```bash
# تحديث النظام وتثبيت الحزم الأساسية
sudo apt update && sudo apt upgrade -y
sudo apt install -y curl git build-essential nginx certbot python3-certbot-nginx

# تثبيت Node.js v22
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt install -y nodejs

# تثبيت pnpm و PM2
sudo npm install -g pnpm pm2

# تثبيت PostgreSQL 16/17
sudo apt install -y postgresql postgresql-contrib
```

---

## 3. إعداد قاعدة البيانات على الخادم

```bash
sudo -u postgres psql
CREATE DATABASE rafiq_ai;
CREATE USER rafiq_user WITH ENCRYPTED PASSWORD 'StrongProductionPassword2026!';
GRANT ALL PRIVILEGES ON DATABASE rafiq_ai TO rafiq_user;
\q
```

---

## 4. سحب الكود والبناء

```bash
cd /var/www
git clone <YOUR_GIT_REPO_URL> rafiq-ai
cd rafiq-ai

# إعداد ملف البيئة
cat << 'EOF' > artifacts/api-server/.env
PORT=3001
NODE_ENV=production
DATABASE_URL=postgresql://rafiq_user:StrongProductionPassword2026!@localhost:5432/rafiq_ai
JWT_SECRET=production-ultra-secure-random-jwt-key-32chars
GEMINI_API_KEY=<YOUR_OPTIONAL_GEMINI_API_KEY>
EOF

# تثبيت وبناء النظام بالكامل
pnpm install
cd lib/db && pnpm run push && cd ../..
pnpm run build
```

---

## 5. التشغيل الدائم بواسطة PM2

```bash
# تشغيل الخادم وإدارته
pm2 start artifacts/api-server/dist/index.mjs --name "rafiq-api" --node-args="--env-file=/var/www/rafiq-ai/artifacts/api-server/.env"

# تفعيل الإقلاع التلقائي مع السيرفر
pm2 startup
pm2 save
```

---

## 6. إعداد Nginx والدومين و SSL

أنشئ ملف الإعداد `/etc/nginx/sites-available/rafiq.ai`:

```nginx
server {
    server_name yourdomain.com www.yourdomain.com;

    client_max_body_size 25M;

    location / {
        proxy_pass http://127.0.0.1:3001;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
    }
}
```

تفعيل الموقع وشهادة SSL:
```bash
sudo ln -s /etc/nginx/sites-available/rafiq.ai /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx

# استخراج شهادة HTTPS مجانية صالحة عبر Let's Encrypt
sudo certbot --nginx -d yourdomain.com -d www.yourdomain.com
```

---

## 7. النسخ الاحتياطي التلقائي (Automated Backups)

أنشئ سكربت نسخة احتياطية يومية في `/opt/backup-rafiq.sh`:
```bash
#!/bin/bash
BACKUP_DIR="/var/backups/rafiq"
mkdir -p $BACKUP_DIR
pg_dump -U rafiq_user -h localhost rafiq_ai | gzip > "$BACKUP_DIR/rafiq_ai_$(date +%Y%m%d_%H%M%S).sql.gz"
find $BACKUP_DIR -type f -mtime +14 -delete
```
وضعه في الـ crontab ليعمل يومياً عند الساعة 3 فجراً:
```bash
0 3 * * * /opt/backup-rafiq.sh
```
