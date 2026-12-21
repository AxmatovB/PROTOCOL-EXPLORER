<p align="center">
  <b>Oʻzbekcha</b> · <a href="README.ru.md">Русский</a>
</p>

<p align="center">
  <img src="docs/images/banner.png" alt="Protocol Explorer — internet protokollari paketma-paket" width="100%">
</p>

<p align="center">
  <b>Protocol Explorer</b> — tarmoq protokollarini jonli animatsiya va baytma-bayt paket tahlili orqali oʻrgatuvchi veb-ilova.<br>
  Bu repozitoriy ilovaning tayyor statik nusxasi: oʻzbekcha tarjima tuzatilgan, Docker va Nginx bilan bir buyruqda ishga tushadi.
</p>

<p align="center">
  <img alt="license MIT" src="https://img.shields.io/badge/license-MIT-0a78f5">
  <img alt="39 protokol" src="https://img.shields.io/badge/protokollar-39-4f7cff">
  <img alt="22 til" src="https://img.shields.io/badge/tillar-22-4f7cff">
  <img alt="Docker" src="https://img.shields.io/badge/Docker-nginx%3A1.31--alpine-2496ED?logo=docker&logoColor=white">
  <img alt="Port" src="https://img.shields.io/badge/port-2025-555">
</p>

<p align="center">
  <a href="#loyiha-haqida">Loyiha haqida</a> ·
  <a href="#imkoniyatlar">Imkoniyatlar</a> ·
  <a href="#skrinshotlar">Skrinshotlar</a> ·
  <a href="#tez-boshlash">Tez boshlash</a> ·
  <a href="#ishga-tushirish-usullari">Ishga tushirish</a> ·
  <a href="#sozlash">Sozlash</a> ·
  <a href="#qanday-ishlaydi">Qanday ishlaydi</a> ·
  <a href="#tekshiruv">Tekshiruv</a> ·
  <a href="#loyiha-tuzilishi">Tuzilish</a> ·
  <a href="#fayllarni-yangilash">Yangilash</a> ·
  <a href="#muammolar-va-yechimlar">Muammolar</a> ·
  <a href="#litsenziya">Litsenziya</a>
</p>

---

## Loyiha haqida

**Protocol Explorer** — internetdagi protokollar (HTTP, DNS, TCP, TLS, SSH, Wi-Fi, VPN va boshqalar) qanday ishlashini koʻrsatadigan interaktiv qoʻllanma. Har bir protokol qadamlarga boʻlingan: ekranda paketlar qurilmalar orasida harakatlanadi, istalgan paketni ochib, uning har bir baytini izohi bilan koʻrish mumkin.

| | |
|---|---|
| **Ilova muallifi** | [Dilum Sanjaya](https://x.com/DilumSanjaya) |
| **Asl sayt** | <https://protocol-explorer-alpha.vercel.app> |
| **Bu repozitoriy** | Ilovaning build qilingan (tayyor) nusxasi + oʻzbekcha tarjima + Docker/Nginx sozlamalari |
| **Manba kod** | Bu repoda yoʻq: faqat Vite bilan yigʻilgan natija (`app/` papkasi) bor |

### Bu nusxada nimalar qilingan

- **Oʻzbekcha tarjima toʻldirildi.** Ilgari 599 ta matn inglizcha yoki yarim inglizcha qolgan edi, ular tarjima qilindi. Butun tarjimada `oʻ`/`gʻ` va tutuq belgisi (`ʼ`) yagona, toʻgʻri koʻrinishga keltirildi.
- **Docker obrazi `.git` papkasini ochib bermaydi.** Avvalgi `Dockerfile` hamma narsani (`COPY . .`) koʻchirardi, natijada `/.git/config` va butun git tarixi brauzerdan yuklab olinardi. Endi obrazga faqat `app/` papkasi tushadi.
- **Nginx IPv6 boʻlmagan serverda ham ishga tushadi.** `listen [::]:2025;` qatori IPv6 oʻchirilgan muhitda nginxʼni toʻxtatib qoʻyardi.
- **Kesh toʻgʻri sozlandi.** Nomida xesh bor fayllar (`assets/`) bir yilga keshlanadi, `index.html` esa har safar tekshiriladi, shu sabab yangilanish darhol koʻrinadi. Ikki marta yuborilayotgan `Cache-Control` sarlavhasi olib tashlandi.
- **Xavfsizlik sarlavhalari qoʻshildi:** `X-Content-Type-Options`, `X-Frame-Options`, `Referrer-Policy`, nginx versiyasi yashirildi.
- **Mavjud boʻlmagan fayllarga havolalar olib tashlandi:** manifestdagi `icon-maskable-512.png` va `robots.txt` dagi `sitemap.xml`.
- **`.webmanifest` toʻgʻri MIME turi bilan beriladi** (`application/manifest+json`).
- **Fayllar papkalarga ajratildi:** sayt `app/` da, Nginx sozlamasi `docker/` da, skriptlar `scripts/` da, hujjatlar `docs/` da ([batafsil](docs/STRUCTURE.md)).
- **Docker healthcheck, `PORT` oʻzgaruvchisi va avtomatik tekshiruv skripti** (`scripts/smoke-test.sh`) qoʻshildi.

## Imkoniyatlar

- **39 ta protokol**, mavzular boʻyicha guruhlangan:
  - *Veb va media:* HTTP, HTTPS, WebSocket, WebRTC, SIP, RTSP, RTMP, QUIC
  - *Transport va marshrutlash:* TCP, UDP, IP, BGP, IPv6
  - *Nomlar va xizmatlar:* DNS, DNS over HTTPS, DNSSEC, DHCP, ICMP, IGMP, NTP
  - *Lokal tarmoq va Wi-Fi:* Ethernet, PPPoE, Wi-Fi (WPA2), WPA3, RADIUS (802.1X), Captive Portal
  - *Pochta va fayllar:* SMTP, POP3, IMAP, FTP, SMB
  - *Xavfsizlik, proksi va VPN:* SSH, TLS/SSL, HTTP Proxy, SOCKS5, Reverse Proxy, WireGuard, IPsec
  - *Sanoat tarmogʻi:* Modbus
- **Ikki koʻrinish:** tarmoq sxemasi (paketlar qurilmalar orasida harakatlanadi) va ketma-ketlik diagrammasi (sequence diagram).
- **Paket inspektori:** har bir paketning sarlavhalari va maydonlari baytma-bayt, hex koʻrinishda va izohlar bilan.
- **22 til:** English, Español, Português, Français, Italiano, Deutsch, Nederlands, Polski, Türkçe, Bahasa Indonesia, Tiếng Việt, Ελληνικά, Українська, Русский, 简体中文, 繁體中文, 日本語, 한국어, हिन्दी, العربية, עברית va **Oʻzbekcha**. Arabcha va ivritda sahifa oʻngdan chapga yoziladi.
- **Yorugʻ va qorongʻi mavzu**, telefon va planshet uchun moslashuvchan dizayn.
- **Qidiruv** (`Ctrl` + `K`) protokollar va qadamlar boʻyicha.
- **Toʻliq klaviatura bilan boshqarish** (pastdagi jadval).
- **Serversiz ishlaydi:** hech qanday backend, maʼlumotlar bazasi yoki API kerak emas. Sozlamalar brauzerning `localStorage` xotirasida saqlanadi.

### Klaviatura tugmalari

Ilova ichida `?` tugmasini bossangiz, shu roʻyxat ekranda ham chiqadi.

| Tugma | Vazifasi |
|---|---|
| `Space` | Ijro / pauza |
| `→` / `←` | Keyingi / oldingi qadam |
| `S` | Paketlarni bittadan koʻrsatish |
| `1` – `9` | 1–9-qadamga oʻtish |
| `[` / `]` | Sekinroq / tezroq |
| `Esc` | Umumiy koʻrinishga qaytish (inspektor ochiq boʻlsa, uni yopadi) |
| `V` | Tarmoq yoki ketma-ketlik koʻrinishi |
| `D` | Faqat diagramma |
| `L` | Protokollar roʻyxatini koʻrsatish / yashirish |
| `F` | Toʻliq ekran |
| `T` | Yorugʻ yoki qorongʻi mavzu |
| `Ctrl` + `K` yoki `/` | Protokol va qadamlarni qidirish |
| `N` / `P` | Keyingi / oldingi protokol |
| `?` | Tugmalar roʻyxati |

macOSʼda `Ctrl` oʻrniga `⌘`. Oʻngdan chapga yoziladigan tillarda strelkalar teskari ishlaydi.

## Skrinshotlar

Quyidagi rasmlar shu repodagi Docker obrazini ishga tushirib, Playwright (Chromium) bilan olingan.

<table>
  <tr>
    <td width="50%"><img src="docs/images/01-bosh-sahifa.png" alt="Bosh sahifa: HTTP protokoli, oʻzbekcha"><br><sub><b>Bosh sahifa</b> — HTTP protokoli, oʻzbek tilida</sub></td>
    <td width="50%"><img src="docs/images/02-paket-tahlili.png" alt="TLS Client Hello paketining baytma-bayt tahlili"><br><sub><b>Paket inspektori</b> — TLS Client Hello baytma-bayt</sub></td>
  </tr>
  <tr>
    <td width="50%"><img src="docs/images/03-qorongi-rejim.png" alt="Qorongʻi mavzu, DNS protokoli"><br><sub><b>Qorongʻi mavzu</b> — DNS soʻrovi</sub></td>
    <td width="50%"><img src="docs/images/04-ketma-ketlik.png" alt="SSH protokoli ketma-ketlik diagrammasida"><br><sub><b>Ketma-ketlik koʻrinishi</b> — SSH ulanishi</sub></td>
  </tr>
</table>

<p align="center">
  <img src="docs/images/05-mobil.png" alt="Telefon ekranida koʻrinishi" width="300"><br>
  <sub><b>Telefonda</b> — 390×844 ekran</sub>
</p>

## Tez boshlash

Kompyuteringizda [Docker](https://docs.docker.com/get-docker/) oʻrnatilgan boʻlsa:

```bash
git clone https://github.com/AxmatovB/PROTOCOL-EXPLORER.git
cd PROTOCOL-EXPLORER
docker compose up -d --build
```

Brauzerda oching: **http://localhost:2025**

Tilni oʻzbekchaga oʻtkazish uchun yuqori paneldagi til tanlagichdan **Oʻzbekcha** ni tanlang. Tanlov keyingi safar ham eslab qolinadi.

Toʻxtatish:

```bash
docker compose down
```

## Ishga tushirish usullari

Sayt toʻliq statik, shuning uchun uni istalgan veb-server bera oladi. Faqat bitta shart bor: mavjud boʻlmagan yoʻllar `index.html` ga qaytarilishi kerak (SPA fallback).

### 1. Docker Compose (tavsiya etiladi)

```bash
docker compose up -d --build           # 2025-portda
PORT=8080 docker compose up -d --build # boshqa portda
docker compose ps                      # holati "healthy" boʻlishi kerak
docker compose logs -f                 # nginx loglari
```

### 2. Faqat Docker

```bash
docker build -t protocol-explorer .
docker run -d --name protocol-explorer --restart unless-stopped -p 2025:2025 protocol-explorer
```

### 3. Lokal sinov (Dockerʼsiz)

Tezda koʻrib chiqish uchun:

```bash
python3 -m http.server 8080 -d app
# yoki
npx serve -s app -l 8080
```

Keyin http://localhost:8080 ni oching. `python3 -m http.server` SPA fallback qilmaydi, shuning uchun bosh sahifadan boshqa manzilni toʻgʻridan-toʻgʻri ochsangiz 404 chiqadi. Ishchi server uchun Nginx yoki Dockerʼdan foydalaning.

### 4. Oʻz Nginx serveringizda

```bash
sudo mkdir -p /var/www/protocol-explorer
sudo cp -r app/. /var/www/protocol-explorer/
```

Keyin `docker/nginx.conf` ni `/etc/nginx/conf.d/protocol-explorer.conf` ga koʻchiring va `server { ... }` ichida quyidagilarni oʻzgartiring:

```nginx
listen 80;                           # yoki 443 ssl
server_name explorer.example.uz;     # oʻz domeningiz
root /var/www/protocol-explorer;
```

Fayl boshidagi `map $uri $pe_cache_control { ... }` bloki ham `server` dan oldin, oʻsha faylda qolishi kerak. Tekshirib, qayta yuklang:

```bash
sudo nginx -t && sudo systemctl reload nginx
```

### 5. Apache

`.htaccess` faylini sayt papkasiga qoʻying (`mod_rewrite` va `mod_headers` yoqilgan boʻlishi kerak):

```apache
RewriteEngine On
RewriteCond %{REQUEST_FILENAME} !-f
RewriteCond %{REQUEST_FILENAME} !-d
RewriteRule ^ index.html [L]

AddType application/manifest+json .webmanifest

<IfModule mod_headers.c>
  <FilesMatch "\.html$">
    Header set Cache-Control "no-cache"
  </FilesMatch>
</IfModule>
```

Bu Apache sozlamasi shu repoda sinab koʻrilmagan.

## Sozlash

### Port

| Qayerda | Nima oʻzgartiriladi |
|---|---|
| Hostdagi port | `PORT=8080 docker compose up -d` yoki `docker run -p 8080:2025 ...` |
| Konteyner ichidagi port | `docker/nginx.conf` dagi `listen 2025;`, `Dockerfile` dagi `EXPOSE 2025` va `HEALTHCHECK` manzili, `docker-compose.yml` dagi `:2025` |

Odatda faqat hostdagi portni oʻzgartirish kifoya.

### IPv6

`docker/nginx.conf` da `# listen [::]:2025;` qatori izohga olingan. Serveringizda IPv6 yoqilgan boʻlsa va sayt IPv6 orqali ham ochilishi kerak boʻlsa, boshidagi `#` ni olib tashlang.

### Kesh qoidalari

| Fayllar | `Cache-Control` | Sababi |
|---|---|---|
| `/assets/*` | `public, max-age=31536000, immutable` | Nomida xesh bor, mazmuni oʻzgarsa nomi ham oʻzgaradi |
| `*.png`, `*.ico`, `*.svg`, `*.webmanifest`, `*.txt` | `public, max-age=86400` | Ikonkalar va manifest kamdan-kam oʻzgaradi |
| Qolganlari (`index.html` va boshqalar) | `no-cache` | Yangi versiya darhol koʻrinishi uchun |

### Xavfsizlik

- Javoblarga `X-Content-Type-Options: nosniff`, `X-Frame-Options: DENY`, `Referrer-Policy: strict-origin-when-cross-origin` qoʻshiladi.
- `server_tokens off;` nginx versiyasini yashiradi.
- Nuqta bilan boshlanadigan yashirin fayllar (`.git`, `.env` va hokazo) 404 qaytaradi.
- `index.html` ichida Content-Security-Policy bor. U inline skriptga SHA-256 xeshi orqali ruxsat beradi, shuning uchun `app/index.html` dagi mavzu skriptini oʻzgartirsangiz, CSP dagi xeshni ham yangilash kerak.
- HTTPSʼni sertifikat bilan oldingi qatlamda (masalan, asosiy Nginx yoki Caddy reverse proxy) yoqish tavsiya etiladi.

### Kichik papkada joylash

Ilova domen ildiziga (`/`) moʻljallab yigʻilgan: fayllar `/assets/...` kabi absolyut yoʻllar bilan chaqiriladi. `https://example.uz/explorer/` kabi kichik papkada ishlatish uchun ilovani qayta build qilish kerak, manba kod esa bu repoda yoʻq. Eng oson yoʻl: alohida subdomen (`explorer.example.uz`) yoki alohida port.

## Qanday ishlaydi

```text
Brauzer ──► Nginx (:2025, root = app/)
              ├─ /assets/*         → fayl bor boʻlsa beriladi, boʻlmasa 404
              ├─ /site.webmanifest → application/manifest+json
              ├─ /.git, /.env ...  → 404
              └─ boshqa har qanday yoʻl → fayl bor boʻlsa oʻzi, boʻlmasa index.html
```

1. Brauzer `index.html` ni oladi. Undagi kichik inline skript saqlangan mavzuni (yorugʻ/qorongʻi) sahifa chizilishidan oldin qoʻllaydi.
2. Asosiy JavaScript (`app/assets/index-*.js`) va CSS yuklanadi. Barcha protokollar, qadamlar va paketlar maʼlumoti shu fayl ichida.
3. Inglizchadan boshqa til tanlansa, faqat oʻsha tilning fayli (masalan, `app/assets/uz-*.js`) yuklanadi. U inglizcha matnlarni tarjimaga almashtiradi, tarjimasi topilmagan matn inglizcha qoladi.
4. Shriftlar (Iosevka) kerakli alifbo uchungina yuklanadi: lotin, kirill, yunon yoki vyetnam.
5. Foydalanuvchi sozlamalari `localStorage` da saqlanadi:

| Kalit | Nima saqlanadi |
|---|---|
| `protocol-explorer:lang` | Til kodi (`uz`, `ru`, `en` ...) |
| `protocol-explorer:theme` | Mavzu |
| `protocol-explorer:view` | Tarmoq yoki ketma-ketlik koʻrinishi |
| `protocol-explorer:speed` | Animatsiya tezligi |
| `protocol-explorer:list` | Protokollar roʻyxati ochiq yoki yopiq |
| `protocol-explorer:focus` | Faqat diagramma rejimi |

Hammasini asl holatga qaytarish uchun brauzer konsolida: `localStorage.clear()`.

## Tekshiruv

`scripts/smoke-test.sh` Docker obrazini quradi, vaqtinchalik konteyner ochadi va asosiy narsalarni tekshiradi: sahifalar ochilishi, `index.html` dagi barcha havolalar, manifest ikonkalari, `.git` va server fayllari yopiqligi, kesh va xavfsizlik sarlavhalari. Oxirida konteynerni oʻchiradi.

```bash
sh scripts/smoke-test.sh
PORT=8080 sh scripts/smoke-test.sh   # 2025-port band boʻlsa
```

Shu repoda ishga tushirilgandagi haqiqiy natija:

```text
OK    200  /  (bosh sahifa)
OK    200  /index.html  (index.html)
OK    200  /site.webmanifest  (PWA manifest)
OK    200  /favicon.svg  (ikonka)
OK    200  /robots.txt  (robots.txt)
OK    200  /ixtiyoriy/yol  (SPA yo'li index.html ga qaytadi)
OK    404  /.git/config  (.git yopiq)
OK    /Dockerfile  (Dockerfile serverda yo'q)
OK    /nginx.conf  (nginx.conf serverda yo'q)
OK    /docker/nginx.conf  (docker/nginx.conf serverda yo'q)
OK    /README.md  (README serverda yo'q)
OK    404  /assets/yoq-fayl.js  (yo'q asset 404 beradi)
OK    200  /assets/index-6bwMe1X5.js  (index.html ichidagi havola)
OK    200  /assets/index-CwjpA-vk.css  (index.html ichidagi havola)
OK    200  /icon-192.png  (manifest ikonkasi)
OK    200  /icon-512.png  (manifest ikonkasi)
OK    /assets/ uchun uzoq kesh
OK    index.html uchun no-cache
OK    manifest turi to'g'ri
OK    xavfsizlik sarlavhalari
Hammasi joyida
```

Biror tekshiruv oʻtmasa, skript `XATO` qatorini chiqaradi va 1 kodi bilan tugaydi, shuning uchun uni CIʼda ham ishlatish mumkin.

Bundan tashqari, brauzerda (Playwright, Chromium) tekshirildi: 22 tilning har biri yuklanadi, oʻzbek tilida 39 protokolning hammasi va ulardagi 231 qadam ochib chiqildi. Konsolda xato, sahifa xatosi yoki 400 va undan yuqori javob boʻlmadi.

## Loyiha tuzilishi

```text
PROTOCOL-EXPLORER/
├── app/                    # Saytning oʻzi: shu papka veb-server ildizi boʻladi
│   ├── index.html          #   kirish sahifasi (CSP, meta, mavzu skripti)
│   ├── assets/             #   Vite yigʻgan JS, CSS, shriftlar, 21 ta tarjima (nomida xesh bor)
│   ├── favicon.*, icon-*.png, apple-touch-icon.png
│   ├── site.webmanifest    #   PWA manifest
│   └── robots.txt
├── docker/
│   └── nginx.conf          # SPA fallback, kesh, xavfsizlik sarlavhalari, gzip
├── scripts/
│   ├── smoke-test.sh       # obrazni quradi va saytni avtomatik tekshiradi
│   └── banner/             # README bannerining manbasi (HTML) va PNG yaratuvchi skript
├── docs/
│   ├── STRUCTURE.md        # har bir papka va qismlar qanday ishlashi haqida batafsil
│   └── images/             # banner va skrinshotlar
├── Dockerfile              # nginx:1.31-alpine, faqat app/ ni oladi
├── docker-compose.yml      # bitta servis, PORT oʻzgaruvchisi bilan
├── .dockerignore           # build kontekstiga faqat app/ va docker/nginx.conf
├── LICENSE
├── README.md               # oʻzbekcha
└── README.ru.md            # ruscha
```

Har bir papka nima uchun kerakligi va ular bir-biri bilan qanday bogʻlanishi [docs/STRUCTURE.md](docs/STRUCTURE.md) da yozilgan.

## Fayllarni yangilash

**Tarjimani tuzatish.** Oʻzbekcha matnlar `app/assets/uz-*.js` faylida, `strings` obyektida `"inglizcha matn": "oʻzbekcha matn"` koʻrinishida turadi. `app/assets/` dagi fayllar bir yilga `immutable` keshlanadi, shuning uchun faylni oʻzgartirgandan keyin:

1. Faylga yangi nom bering. Masalan, mazmunidan 8 belgili xesh olish:
   ```bash
   python3 -c "import hashlib,base64,sys;print(base64.urlsafe_b64encode(hashlib.sha256(open(sys.argv[1],'rb').read()).digest())[:8].decode())" app/assets/uz-tPaG9Rml.js
   ```
2. Eski nomni hamma joyda yangisiga almashtiring. `uz-*.js` nomi `app/assets/index-*.js` ichida keltirilgan, shuning uchun u fayl ham oʻzgaradi: unga ham yangi nom berib, `app/index.html` dagi havolani yangilang.
3. Tekshiring: `node --check app/assets/uz-YANGI.js` va `sh scripts/smoke-test.sh`.

Agar nom oʻzgartirilmasa, ilgari saytga kirgan foydalanuvchilar eski faylni keshdan koʻrishda davom etadi.

**Bannerni qayta yaratish:**

Banner `scripts/banner/banner.html` sahifasidan olinadi: fonidagi piksel toʻlqinlar canvasʼda chiziladi, shrift va koʻk rang ilovaning oʻzidan (Iosevka, `#0a78f5`). Matnni oʻsha faylda oʻzgartirib, PNGʼni qayta yarating:

```bash
npm i -D playwright && npx playwright install chromium
node scripts/banner/render.mjs   # docs/images/banner.png ni yozadi
```

## Muammolar va yechimlar

| Belgi | Sababi va yechimi |
|---|---|
| `nginx: [emerg] socket() [::]:2025 failed (97: Address family not supported by protocol)` | Serverda IPv6 oʻchirilgan, lekin `listen [::]:2025;` yoqilgan. Bu qatorni izohda qoldiring. |
| `Bind for 0.0.0.0:2025 failed: port is already allocated` | Port band. `PORT=8080 docker compose up -d` bilan boshqa portda ishga tushiring. |
| Sahifa oq, hech narsa chiqmayapti | Brauzer konsolini (`F12`) oching. Odatda `/assets/...` fayli 404 beradi: veb-server ildizi `app/` papkasi ekanini, hamma fayl koʻchirilganini va sayt domen ildizida ochilayotganini tekshiring. `index.html` tahrirlangan boʻlsa, CSP xeshi mos kelmay qolgan boʻlishi mumkin. |
| Biror manzilni toʻgʻridan-toʻgʻri ochganda 404 | Serverda SPA fallback yoʻq. Nginxʼda `try_files $uri $uri/ /index.html;`, Apacheʼda yuqoridagi `.htaccess` kerak. |
| Oʻzgarish saytda koʻrinmayapti | `index.html` keshlanmaydi, lekin `assets/` fayllari keshlanadi. Asset fayliga yangi nom bering (yuqoriga qarang) yoki `Ctrl` + `Shift` + `R` bosing. |
| Til oʻzbekchaga oʻtmayapti | Konsolda `localStorage.setItem('protocol-explorer:lang','uz'); location.reload()`. |
| Ayrim matnlar inglizcha | Bular asosan atamalar va nomlar (TCP, SYN, Wi-Fi ...) yoki tarjima faylida yoʻq matn. Tarjimasi topilmagan matn inglizcha koʻrsatiladi. |
| Konteyner `unhealthy` | `docker compose logs` ni koʻring. Healthcheck konteyner ichida `http://127.0.0.1:2025/` ni tekshiradi. |

## Litsenziya

Bu repozitoriyda ikki xil egalikdagi fayllar bor:

- **Protocol Explorer ilovasi** (`app/` papkasi: `index.html`, `assets/`, ikonkalar, `site.webmanifest`, `robots.txt`) — muallifi **Dilum Sanjaya**. Bu fayllar uchun ochiq litsenziya topilmadi, shuning uchun ular MIT litsenziyasiga kirmaydi va barcha huquqlar muallifda qoladi. Ilovani jamoat oldida joylash yoki tarqatishdan oldin muallifdan ruxsat soʻrash tavsiya etiladi.
- **Shu repoga qoʻshilgan fayllar** (`Dockerfile`, `docker-compose.yml`, `.dockerignore`, `docker/`, `scripts/`, `docs/`, `README.md`, `README.ru.md`) — [MIT litsenziyasi](LICENSE) ostida, © 2026 Axmatov Boburjon.

Batafsil: [LICENSE](LICENSE).
