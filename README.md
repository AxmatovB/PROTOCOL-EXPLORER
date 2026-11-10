# Protocol Explorer — statik sayt (toliq clone)

Bu https://protocol-explorer-alpha.vercel.app saytining toliq statik nusxasi.
Vite bilan qurilgan SPA (single-page app). Hamma narsa tayyor build — hech narsa
kompilyatsiya qilish shart emas, fayllarni serverga qoyish kifoya.

## Papka tuzilishi
- index.html                asosiy sahifa
- assets/                   JS, CSS, shriftlar (woff2), til chunklari (ru, en, es, de, zh, ja, ...)
- favicon.*, icon-*.png     ikonka
- apple-touch-icon.png
- site.webmanifest, robots.txt

## Tez sinab korish (local)
    python3 -m http.server 8080
    # keyin: http://localhost:8080
yoki:
    npx serve .

## Nginx serverga qoyish
1. Fayllarni serverga kochiring:  /var/www/protocol-explorer
2. nginx.conf namunasini oling (shu papkada), server_name va root ni ozgartiring.
3. sudo nginx -t && sudo systemctl reload nginx

## Apache (.htaccess) — agar kerak bolsa
    RewriteEngine On
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteRule ^ index.html [L]

## Muhim
- Fayllar domen ildizidan (/) beriladi. Kichik papkada xizmat qilsangiz,
  index.html dagi /assets/ yollarini moslashtirish kerak boladi.
