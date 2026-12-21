<p align="center">
  <a href="README.md">Oʻzbekcha</a> · <b>Русский</b>
</p>

<p align="center">
  <img src="docs/images/banner.png" alt="Protocol Explorer — интернет-протоколы пакет за пакетом" width="100%">
</p>

<p align="center">
  <b>Protocol Explorer</b> — веб-приложение, которое объясняет сетевые протоколы с помощью живой анимации и побайтового разбора пакетов.<br>
  Этот репозиторий — готовая статическая копия приложения: узбекский перевод исправлен, запуск через Docker и Nginx одной командой.
</p>

<p align="center">
  <img alt="license MIT" src="https://img.shields.io/badge/license-MIT-0a78f5">
  <img alt="39 протоколов" src="https://img.shields.io/badge/%D0%BF%D1%80%D0%BE%D1%82%D0%BE%D0%BA%D0%BE%D0%BB%D1%8B-39-4f7cff">
  <img alt="22 языка" src="https://img.shields.io/badge/%D1%8F%D0%B7%D1%8B%D0%BA%D0%B8-22-4f7cff">
  <img alt="Docker" src="https://img.shields.io/badge/Docker-nginx%3A1.31--alpine-2496ED?logo=docker&logoColor=white">
  <img alt="Port" src="https://img.shields.io/badge/port-2025-555">
</p>

<p align="center">
  <a href="#о-проекте">О проекте</a> ·
  <a href="#возможности">Возможности</a> ·
  <a href="#скриншоты">Скриншоты</a> ·
  <a href="#быстрый-старт">Быстрый старт</a> ·
  <a href="#способы-запуска">Запуск</a> ·
  <a href="#настройка">Настройка</a> ·
  <a href="#как-это-работает">Как работает</a> ·
  <a href="#проверка">Проверка</a> ·
  <a href="#структура-проекта">Структура</a> ·
  <a href="#обновление-файлов">Обновление</a> ·
  <a href="#проблемы-и-решения">Проблемы</a> ·
  <a href="#лицензия">Лицензия</a>
</p>

---

## О проекте

**Protocol Explorer** — интерактивное пособие о том, как работают интернет-протоколы (HTTP, DNS, TCP, TLS, SSH, Wi-Fi, VPN и другие). Каждый протокол разбит на шаги: пакеты движутся между устройствами на экране, любой пакет можно открыть и посмотреть каждый его байт с пояснением.

| | |
|---|---|
| **Автор приложения** | [Dilum Sanjaya](https://x.com/DilumSanjaya) |
| **Оригинальный сайт** | <https://protocol-explorer-alpha.vercel.app> |
| **Этот репозиторий** | Собранная (готовая) копия приложения + узбекский перевод + настройки Docker/Nginx |
| **Исходный код** | Отсутствует: здесь только результат сборки Vite (папка `app/`) |

### Что сделано в этой копии

- **Дополнен узбекский перевод.** 599 строк оставались на английском или были переведены наполовину, теперь они переведены. Буквы `oʻ`/`gʻ` и знак `ʼ` приведены к единому правильному виду.
- **Docker-образ не открывает папку `.git`.** Старый `Dockerfile` копировал всё подряд (`COPY . .`), поэтому `/.git/config` и вся история git скачивались из браузера. Теперь в образ попадает только папка `app/`.
- **Файлы разложены по папкам:** сайт в `app/`, настройка Nginx в `docker/`, скрипты в `scripts/`, документация в `docs/` ([подробнее](docs/STRUCTURE.md), на узбекском).
- **Nginx запускается на сервере без IPv6.** Строка `listen [::]:2025;` останавливала nginx, если IPv6 отключён.
- **Исправлено кэширование.** Файлы с хешем в имени (`assets/`) кэшируются на год, а `index.html` проверяется при каждом запросе, поэтому обновления видны сразу. Убран дублирующийся заголовок `Cache-Control`.
- **Добавлены заголовки безопасности:** `X-Content-Type-Options`, `X-Frame-Options`, `Referrer-Policy`, версия nginx скрыта.
- **Убраны ссылки на несуществующие файлы:** `icon-maskable-512.png` в манифесте и `sitemap.xml` в `robots.txt`.
- **`.webmanifest` отдаётся с правильным MIME-типом** (`application/manifest+json`).
- **Добавлены healthcheck, переменная `PORT` и скрипт автоматической проверки** (`scripts/smoke-test.sh`).

## Возможности

- **39 протоколов**, сгруппированных по темам:
  - *Веб и медиа:* HTTP, HTTPS, WebSocket, WebRTC, SIP, RTSP, RTMP, QUIC
  - *Транспорт и маршрутизация:* TCP, UDP, IP, BGP, IPv6
  - *Имена и службы:* DNS, DNS over HTTPS, DNSSEC, DHCP, ICMP, IGMP, NTP
  - *Локальная сеть и Wi-Fi:* Ethernet, PPPoE, Wi-Fi (WPA2), WPA3, RADIUS (802.1X), Captive Portal
  - *Почта и файлы:* SMTP, POP3, IMAP, FTP, SMB
  - *Безопасность, прокси и VPN:* SSH, TLS/SSL, HTTP Proxy, SOCKS5, Reverse Proxy, WireGuard, IPsec
  - *Промышленные сети:* Modbus
- **Два вида:** схема сети (пакеты движутся между устройствами) и диаграмма последовательности (sequence diagram).
- **Инспектор пакетов:** заголовки и поля каждого пакета побайтно, в hex и с пояснениями.
- **22 языка:** English, Español, Português, Français, Italiano, Deutsch, Nederlands, Polski, Türkçe, Bahasa Indonesia, Tiếng Việt, Ελληνικά, Українська, Русский, 简体中文, 繁體中文, 日本語, 한국어, हिन्दी, العربية, עברית и **Oʻzbekcha**. На арабском и иврите страница пишется справа налево.
- **Светлая и тёмная тема**, адаптивный дизайн для телефона и планшета.
- **Поиск** (`Ctrl` + `K`) по протоколам и шагам.
- **Полное управление с клавиатуры** (таблица ниже).
- **Работает без сервера:** не нужен ни backend, ни база данных, ни API. Настройки хранятся в `localStorage` браузера.

### Горячие клавиши

Если нажать `?` в приложении, этот список появится и на экране.

| Клавиша | Действие |
|---|---|
| `Space` | Воспроизведение / пауза |
| `→` / `←` | Следующий / предыдущий шаг |
| `S` | Показывать пакеты по одному |
| `1` – `9` | Перейти к шагу 1–9 |
| `[` / `]` | Медленнее / быстрее |
| `Esc` | Вернуться к обзору (если открыт инспектор, закрывает его) |
| `V` | Схема сети или диаграмма последовательности |
| `D` | Только диаграмма |
| `L` | Показать / скрыть список протоколов |
| `F` | Полноэкранный режим |
| `T` | Светлая или тёмная тема |
| `Ctrl` + `K` или `/` | Поиск протоколов и шагов |
| `N` / `P` | Следующий / предыдущий протокол |
| `?` | Список клавиш |

На macOS вместо `Ctrl` — `⌘`. В языках с письмом справа налево стрелки работают наоборот.

## Скриншоты

Снимки сделаны с помощью Playwright (Chromium) на Docker-образе из этого репозитория, интерфейс на узбекском.

<table>
  <tr>
    <td width="50%"><img src="docs/images/01-bosh-sahifa.png" alt="Главная страница: протокол HTTP"><br><sub><b>Главная страница</b> — протокол HTTP</sub></td>
    <td width="50%"><img src="docs/images/02-paket-tahlili.png" alt="Побайтовый разбор пакета TLS Client Hello"><br><sub><b>Инспектор пакетов</b> — TLS Client Hello побайтно</sub></td>
  </tr>
  <tr>
    <td width="50%"><img src="docs/images/03-qorongi-rejim.png" alt="Тёмная тема, протокол DNS"><br><sub><b>Тёмная тема</b> — DNS-запрос</sub></td>
    <td width="50%"><img src="docs/images/04-ketma-ketlik.png" alt="SSH на диаграмме последовательности"><br><sub><b>Диаграмма последовательности</b> — подключение SSH</sub></td>
  </tr>
</table>

<p align="center">
  <img src="docs/images/05-mobil.png" alt="Вид на телефоне" width="300"><br>
  <sub><b>На телефоне</b> — экран 390×844</sub>
</p>

## Быстрый старт

Если на компьютере установлен [Docker](https://docs.docker.com/get-docker/):

```bash
git clone https://github.com/AxmatovB/PROTOCOL-EXPLORER.git
cd PROTOCOL-EXPLORER
docker compose up -d --build
```

Откройте в браузере: **http://localhost:2025**

Язык меняется в переключателе на верхней панели. Выбор запоминается.

Остановить:

```bash
docker compose down
```

## Способы запуска

Сайт полностью статический, его может отдавать любой веб-сервер. Условие одно: несуществующие пути должны возвращать `index.html` (SPA fallback). Корнем веб-сервера должна быть папка `app/`.

### 1. Docker Compose (рекомендуется)

```bash
docker compose up -d --build           # на порту 2025
PORT=8080 docker compose up -d --build # на другом порту
docker compose ps                      # статус должен быть "healthy"
docker compose logs -f                 # логи nginx
```

### 2. Только Docker

```bash
docker build -t protocol-explorer .
docker run -d --name protocol-explorer --restart unless-stopped -p 2025:2025 protocol-explorer
```

### 3. Локальная проверка (без Docker)

Для быстрого просмотра:

```bash
python3 -m http.server 8080 -d app
# или
npx serve -s app -l 8080
```

Затем откройте http://localhost:8080. `python3 -m http.server` не делает SPA fallback, поэтому прямой переход на любой адрес, кроме главной, вернёт 404. Для рабочего сервера используйте Nginx или Docker.

### 4. На своём сервере с Nginx

```bash
sudo mkdir -p /var/www/protocol-explorer
sudo cp -r app/. /var/www/protocol-explorer/
```

Затем скопируйте `docker/nginx.conf` в `/etc/nginx/conf.d/protocol-explorer.conf` и измените внутри `server { ... }`:

```nginx
listen 80;                           # или 443 ssl
server_name explorer.example.uz;     # ваш домен
root /var/www/protocol-explorer;
```

Блок `map $uri $pe_cache_control { ... }` в начале файла должен остаться в том же файле перед `server`. Проверьте и перезагрузите:

```bash
sudo nginx -t && sudo systemctl reload nginx
```

### 5. Apache

Положите `.htaccess` в папку сайта (нужны `mod_rewrite` и `mod_headers`):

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

Эта настройка Apache в репозитории не проверялась.

## Настройка

### Порт

| Где | Что менять |
|---|---|
| Порт на хосте | `PORT=8080 docker compose up -d` или `docker run -p 8080:2025 ...` |
| Порт внутри контейнера | `listen 2025;` в `docker/nginx.conf`, `EXPOSE 2025` и адрес `HEALTHCHECK` в `Dockerfile`, `:2025` в `docker-compose.yml` |

Обычно достаточно поменять только порт на хосте.

### IPv6

В `docker/nginx.conf` строка `# listen [::]:2025;` закомментирована. Если на сервере включён IPv6 и сайт должен открываться по IPv6, уберите `#` в начале строки.

### Правила кэширования

| Файлы | `Cache-Control` | Почему |
|---|---|---|
| `/assets/*` | `public, max-age=31536000, immutable` | В имени есть хеш, при изменении содержимого меняется и имя |
| `*.png`, `*.ico`, `*.svg`, `*.webmanifest`, `*.txt` | `public, max-age=86400` | Иконки и манифест меняются редко |
| Остальное (`index.html` и т. д.) | `no-cache` | Чтобы новая версия была видна сразу |

### Безопасность

- К ответам добавляются `X-Content-Type-Options: nosniff`, `X-Frame-Options: DENY`, `Referrer-Policy: strict-origin-when-cross-origin`.
- `server_tokens off;` скрывает версию nginx.
- Скрытые файлы, начинающиеся с точки (`.git`, `.env` и т. д.), возвращают 404.
- В `index.html` есть Content-Security-Policy. Она разрешает inline-скрипт по его SHA-256 хешу, поэтому при изменении скрипта темы в `app/index.html` нужно обновить хеш в CSP.
- HTTPS с сертификатом рекомендуется включать на внешнем уровне (например, основной Nginx или reverse proxy Caddy).

### Размещение в подпапке

Приложение собрано под корень домена (`/`): файлы подключаются по абсолютным путям вида `/assets/...`. Для работы в подпапке вроде `https://example.uz/explorer/` приложение нужно пересобрать, а исходного кода в репозитории нет. Проще всего использовать отдельный поддомен (`explorer.example.uz`) или отдельный порт.

## Как это работает

```text
Браузер ──► Nginx (:2025, root = app/)
              ├─ /assets/*         → файл отдаётся, если есть, иначе 404
              ├─ /site.webmanifest → application/manifest+json
              ├─ /.git, /.env ...  → 404
              └─ любой другой путь → сам файл, если есть, иначе index.html
```

1. Браузер получает `index.html`. Небольшой inline-скрипт применяет сохранённую тему (светлую/тёмную) до отрисовки страницы.
2. Загружаются основной JavaScript (`app/assets/index-*.js`) и CSS. Все данные о протоколах, шагах и пакетах находятся в этом файле.
3. Если выбран не английский язык, загружается только файл этого языка (например, `app/assets/uz-*.js`). Он заменяет английский текст переводом, строки без перевода остаются на английском.
4. Шрифт Iosevka загружается только для нужного алфавита: латиница, кириллица, греческий или вьетнамский.
5. Настройки пользователя хранятся в `localStorage`:

| Ключ | Что хранится |
|---|---|
| `protocol-explorer:lang` | Код языка (`uz`, `ru`, `en` ...) |
| `protocol-explorer:theme` | Тема |
| `protocol-explorer:view` | Схема сети или диаграмма последовательности |
| `protocol-explorer:speed` | Скорость анимации |
| `protocol-explorer:list` | Список протоколов открыт или скрыт |
| `protocol-explorer:focus` | Режим «только диаграмма» |

Чтобы сбросить всё, выполните в консоли браузера: `localStorage.clear()`.

## Проверка

`scripts/smoke-test.sh` собирает Docker-образ, запускает временный контейнер и проверяет главное: открываются ли страницы, все ссылки из `index.html`, иконки из манифеста, закрыты ли `.git` и служебные файлы, заголовки кэша и безопасности. В конце контейнер удаляется.

```bash
sh scripts/smoke-test.sh
PORT=8080 sh scripts/smoke-test.sh   # если порт 2025 занят
```

Реальный вывод на этом репозитории (сообщения скрипта на узбекском):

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

Если какая-то проверка не прошла, скрипт выводит строку `XATO` и завершается с кодом 1, поэтому его можно использовать и в CI.

Кроме того, проверено в браузере (Playwright, Chromium): загружается каждый из 22 языков, на узбекском открыты все 39 протоколов и все 231 шаг в них. Ошибок в консоли, ошибок страницы и ответов с кодом 400 и выше не было.

## Структура проекта

```text
PROTOCOL-EXPLORER/
├── app/                    # Сам сайт: эта папка — корень веб-сервера
│   ├── index.html          #   входная страница (CSP, meta, скрипт темы)
│   ├── assets/             #   JS, CSS, шрифты и 21 файл перевода от Vite (с хешем в имени)
│   ├── favicon.*, icon-*.png, apple-touch-icon.png
│   ├── site.webmanifest    #   PWA-манифест
│   └── robots.txt
├── docker/
│   └── nginx.conf          # SPA fallback, кэш, заголовки безопасности, gzip
├── scripts/
│   ├── smoke-test.sh       # собирает образ и автоматически проверяет сайт
│   └── banner/             # исходник баннера README (HTML) и скрипт, создающий PNG
├── docs/
│   ├── STRUCTURE.md        # подробно о каждой папке (на узбекском)
│   └── images/             # баннер и скриншоты
├── Dockerfile              # nginx:1.31-alpine, берёт только app/
├── docker-compose.yml      # один сервис, переменная PORT
├── .dockerignore           # в контекст сборки попадают только app/ и docker/nginx.conf
├── LICENSE
├── README.md               # на узбекском
└── README.ru.md            # на русском
```

## Обновление файлов

**Исправление перевода.** Узбекские строки находятся в `app/assets/uz-*.js`, в объекте `strings`, в виде `"английский текст": "узбекский текст"`. Файлы в `app/assets/` кэшируются как `immutable` на год, поэтому после изменения файла:

1. Дайте файлу новое имя. Например, 8-символьный хеш от содержимого:
   ```bash
   python3 -c "import hashlib,base64,sys;print(base64.urlsafe_b64encode(hashlib.sha256(open(sys.argv[1],'rb').read()).digest())[:8].decode())" app/assets/uz-tPaG9Rml.js
   ```
2. Замените старое имя новым везде. Имя `uz-*.js` указано внутри `app/assets/index-*.js`, поэтому этот файл тоже меняется: переименуйте и его и обновите ссылку в `app/index.html`.
3. Проверьте: `node --check app/assets/uz-НОВЫЙ.js` и `sh scripts/smoke-test.sh`.

Если не переименовать файл, пользователи, уже заходившие на сайт, продолжат видеть старую версию из кэша.

**Пересоздание баннера.** Баннер берётся со страницы `scripts/banner/banner.html`: пиксельные волны на фоне рисуются в canvas, шрифт и синий цвет взяты из самого приложения (Iosevka, `#0a78f5`). Измените текст в этом файле и создайте PNG заново:

```bash
npm i -D playwright && npx playwright install chromium
node scripts/banner/render.mjs   # записывает docs/images/banner.png
```

## Проблемы и решения

| Симптом | Причина и решение |
|---|---|
| `nginx: [emerg] socket() [::]:2025 failed (97: Address family not supported by protocol)` | На сервере отключён IPv6, а `listen [::]:2025;` включён. Оставьте эту строку закомментированной. |
| `Bind for 0.0.0.0:2025 failed: port is already allocated` | Порт занят. Запустите на другом порту: `PORT=8080 docker compose up -d`. |
| Белая страница, ничего не отображается | Откройте консоль браузера (`F12`). Обычно файл `/assets/...` возвращает 404: проверьте, что корень веб-сервера — папка `app/`, все файлы скопированы и сайт открывается в корне домена. Если редактировался `index.html`, мог не совпасть хеш в CSP. |
| 404 при прямом открытии адреса | На сервере нет SPA fallback. В Nginx нужен `try_files $uri $uri/ /index.html;`, в Apache — `.htaccess` выше. |
| Изменения не видны на сайте | `index.html` не кэшируется, а файлы `assets/` кэшируются. Переименуйте файл (см. выше) или нажмите `Ctrl` + `Shift` + `R`. |
| Язык не переключается на узбекский | В консоли: `localStorage.setItem('protocol-explorer:lang','uz'); location.reload()`. |
| Часть текста на английском | В основном это термины и названия (TCP, SYN, Wi-Fi ...) или строки, которых нет в файле перевода. Непереведённый текст показывается на английском. |
| Контейнер `unhealthy` | Посмотрите `docker compose logs`. Healthcheck проверяет `http://127.0.0.1:2025/` внутри контейнера. |

## Лицензия

В репозитории файлы двух разных владельцев:

- **Приложение Protocol Explorer** (папка `app/`: `index.html`, `assets/`, иконки, `site.webmanifest`, `robots.txt`) — автор **Dilum Sanjaya**. Открытой лицензии для этих файлов не найдено, поэтому они не входят в лицензию MIT, и все права остаются за автором. Перед публичным размещением или распространением приложения рекомендуется получить разрешение автора.
- **Файлы, добавленные в этот репозиторий** (`Dockerfile`, `docker-compose.yml`, `.dockerignore`, `docker/`, `scripts/`, `docs/`, `README.md`, `README.ru.md`) — под [лицензией MIT](LICENSE), © 2026 Axmatov Boburjon.

Подробнее: [LICENSE](LICENSE).
