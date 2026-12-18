FROM nginx:1.31-alpine

# Nginx sozlamasi
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Faqat saytning o'z fayllari nusxalanadi: .git, README, Docker fayllari va
# docs/ veb-serverga tushmaydi (ilgari "COPY ." bilan .git ochiq qolardi)
COPY index.html favicon.ico favicon.svg apple-touch-icon.png icon-192.png icon-512.png \
     robots.txt site.webmanifest /usr/share/nginx/html/
COPY assets /usr/share/nginx/html/assets

# Fayllarni hamma o'qiy oladigan qilish
RUN chmod -R a+rX /usr/share/nginx/html

EXPOSE 2025

# Konteyner holatini tekshirish: sahifa 200 qaytarsa "healthy"
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD wget -q -O /dev/null http://127.0.0.1:2025/ || exit 1

CMD ["nginx", "-g", "daemon off;"]
