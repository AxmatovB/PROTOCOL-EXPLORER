# Loyiha tuzilishi

[README](../README.md) · [Papkalar](#papkalar) · [Soʻrov yoʻli](#soʻrov-yoʻli) · [Ilova ichida](#ilova-ichida) · [Docker obrazi](#docker-obrazi) · [Tekshiruv](#tekshiruv) · [Nimani qayerda oʻzgartirish](#nimani-qayerda-oʻzgartirish)

Repozitoriy ikki qismdan iborat:

1. **`app/`** — Protocol Explorer ilovasining tayyor (build qilingan) nusxasi. Muallifi Dilum Sanjaya. Manba kod bu repoda yoʻq, shuning uchun bu papkadagi fayllar qoʻlda qayta yigʻilmaydi, faqat veb-server orqali beriladi.
2. **Qolgan hamma narsa** — ilovani ishga tushirish, tekshirish va hujjatlash uchun qoʻshilgan fayllar: Docker, Nginx sozlamasi, skriptlar va hujjatlar.

Bu ajratish natijasida veb-serverga faqat `app/` tushadi, `.git`, README yoki sozlama fayllari brauzerdan ochilmaydi.

## Papkalar

| Papka / fayl | Vazifasi |
|---|---|
| `app/` | Veb-server ildizi. Ichidagi yoʻllar (`/assets/...`, `/favicon.svg`, `/site.webmanifest`) shu papkaga nisbatan absolyut, shuning uchun `app/` domenning `/` manziliga qoʻyilishi kerak. |
| `app/index.html` | Kirish sahifasi: meta teglar, Content-Security-Policy, mavzuni oldindan qoʻllaydigan kichik inline skript, asosiy JS va CSS havolalari. |
| `app/assets/index-*.js` | Ilovaning butun kodi va 39 protokolning maʼlumoti: qadamlar, paketlar, baytlar va inglizcha matnlar. |
| `app/assets/index-*.css` | Uslublar, yorugʻ va qorongʻi mavzu ranglari. |
| `app/assets/<til>-*.js` | 21 ta tarjima fayli (`uz`, `ru`, `de` ...). Har biri inglizcha matnni tarjimaga almashtiradigan lugʻat. |
| `app/assets/shared-*.js` | Tarjima fayllari umumiy ishlatadigan yordamchi kod. |
| `app/assets/iosevka-*.woff2` | Iosevka shrifti: lotin, kirill, yunon va vyetnam alifbolari uchun alohida fayllar. |
| `app/*.png`, `app/*.ico`, `app/favicon.svg` | Brauzer va telefon ikonkalari. |
| `app/site.webmanifest`, `app/robots.txt` | PWA manifest va qidiruv tizimlari uchun qoida. |
| `docker/nginx.conf` | Nginx sozlamasi: SPA fallback, kesh qoidalari, xavfsizlik sarlavhalari, gzip, yashirin fayllarga 404. Obrazda `/etc/nginx/conf.d/default.conf` boʻladi. |
| `Dockerfile` | `nginx:1.31-alpine` asosida obraz: `docker/nginx.conf` va `app/` ni koʻchiradi, `2025`-portni ochadi, healthcheck qoʻshadi. |
| `docker-compose.yml` | Bitta `protocol-explorer` servisi. Tashqi port `PORT` oʻzgaruvchisi bilan oʻzgaradi (standart `2025`). |
| `.dockerignore` | Build kontekstiga faqat `app/` va `docker/nginx.conf` yuboriladi. |
| `scripts/smoke-test.sh` | Obrazni quradi, vaqtinchalik konteyner ochadi va saytni tekshiradi. |
| `scripts/banner/banner.html` | README bannerining manbasi: piksel toʻlqinli fon (canvas) va ustidagi panel. |
| `scripts/banner/render.mjs` | `banner.html` ni Playwright bilan ochib, `docs/images/banner.png` ni 2x oʻlchamda saqlaydi. |
| `docs/images/` | Banner va README skrinshotlari. |
| `docs/STRUCTURE.md` | Shu fayl. |
| `README.md`, `README.ru.md` | Oʻzbekcha va ruscha qoʻllanma. |
| `LICENSE` | MIT, faqat `app/` dan tashqaridagi fayllar uchun. |

## Soʻrov yoʻli

```text
Brauzer
  │  GET /
  ▼
Nginx (konteynerda :2025, root = app/)
  ├─ /assets/*            → fayl bor boʻlsa beriladi (kesh 1 yil, immutable), yoʻq boʻlsa 404
  ├─ /site.webmanifest    → application/manifest+json
  ├─ /.git, /.env ...     → 404
  └─ boshqa yoʻllar       → fayl bor boʻlsa oʻzi, yoʻq boʻlsa index.html (SPA)
```

Har bir javobga `X-Content-Type-Options`, `X-Frame-Options`, `Referrer-Policy` va `Cache-Control` sarlavhalari qoʻshiladi. `index.html` `no-cache` bilan beriladi, shuning uchun yangi versiya darhol koʻrinadi.

## Ilova ichida

1. `index.html` dagi inline skript `localStorage` dan mavzuni oʻqib, sahifa chizilishidan oldin qoʻllaydi. Shu sabab qorongʻi mavzuda oq "chaqnash" boʻlmaydi.
2. `assets/index-*.js` yuklanadi va interfeysni quradi: protokollar roʻyxati, tarmoq sxemasi yoki ketma-ketlik diagrammasi, paket inspektori.
3. Tanlangan til inglizcha boʻlmasa, faqat oʻsha tilning fayli dinamik `import()` bilan yuklanadi. Tarjimasi topilmagan matn inglizcha qoladi.
4. Kerakli alifbo shrifti CSS `unicode-range` orqali faqat kerak boʻlganda yuklanadi.
5. Sozlamalar `localStorage` da saqlanadi: `protocol-explorer:lang`, `:theme`, `:view`, `:speed`, `:list`, `:focus`.

Ilova serversiz ishlaydi: API, maʼlumotlar bazasi yoki tashqi soʻrov yoʻq.

## Docker obrazi

```text
Dockerfile
  FROM nginx:1.31-alpine
  COPY docker/nginx.conf → /etc/nginx/conf.d/default.conf
  COPY app/              → /usr/share/nginx/html/
  EXPOSE 2025
  HEALTHCHECK wget http://127.0.0.1:2025/
```

`docker compose up -d --build` obrazni quradi va konteynerni `PORT` (standart `2025`) portida ochadi. `docker compose ps` da holat `healthy` boʻlishi kerak.

## Tekshiruv

`sh scripts/smoke-test.sh` quyidagilarni tekshiradi:

- `/`, `/index.html`, manifest, ikonka, `robots.txt` va SPA yoʻli 200 qaytaradi;
- `/.git/config` va yoʻq asset 404 qaytaradi;
- `Dockerfile`, `nginx.conf`, `docker/nginx.conf`, `README.md` mazmuni serverdan koʻrinmaydi;
- `index.html` dagi har bir `/assets/` havolasi va manifestdagi har bir ikonka mavjud;
- kesh, manifest turi va xavfsizlik sarlavhalari toʻgʻri.

Biror tekshiruv oʻtmasa, skript `XATO` qatorini chiqaradi va 1 kodi bilan tugaydi.

## Nimani qayerda oʻzgartirish

| Vazifa | Qayerda |
|---|---|
| Tashqi port | `PORT=8080 docker compose up -d` |
| IPv6 | `docker/nginx.conf` dagi `# listen [::]:2025;` qatori |
| Kesh muddati | `docker/nginx.conf` boshidagi `map $uri $pe_cache_control` |
| Oʻzbekcha tarjima | `app/assets/uz-*.js`. Keyin faylga yangi nom berib, havolalarni yangilash kerak (README, "Fayllarni yangilash" boʻlimi). |
| Banner | `scripts/banner/banner.html`, keyin `node scripts/banner/render.mjs` |
| Skrinshotlar | `docs/images/` |
