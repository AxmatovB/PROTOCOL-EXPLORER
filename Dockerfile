FROM nginx:alpine

# Maxsus Nginx konfiguratsiyasini nusxalash
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Sayt fayllarini nginx html papkasiga nusxalash
COPY . /usr/share/nginx/html

# Keraksiz fayllarni konteynerdan olib tashlash va ruxsatlarni to'g'rilash
RUN rm -f /usr/share/nginx/html/Dockerfile \
          /usr/share/nginx/html/docker-compose.yml \
          /usr/share/nginx/html/nginx.conf \
          /usr/share/nginx/html/README.md && \
    chmod -R a+rX /usr/share/nginx/html

# 2025-portni ochish
EXPOSE 2025

# Nginxni ishga tushirish
CMD ["nginx", "-g", "daemon off;"]
