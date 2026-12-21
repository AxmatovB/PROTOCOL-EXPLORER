FROM nginx:1.31-alpine

# Nginx sozlamasi
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf

# Faqat app/ papkasi (saytning o'zi) veb-serverga tushadi: .git, README,
# Docker fayllari va docs/ obrazga kirmaydi
COPY app/ /usr/share/nginx/html/

# Fayllarni hamma o'qiy oladigan qilish
RUN chmod -R a+rX /usr/share/nginx/html

EXPOSE 2025

# Konteyner holatini tekshirish: sahifa 200 qaytarsa "healthy"
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD wget -q -O /dev/null http://127.0.0.1:2025/ || exit 1

CMD ["nginx", "-g", "daemon off;"]
