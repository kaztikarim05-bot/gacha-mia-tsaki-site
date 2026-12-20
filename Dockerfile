FROM nginx:alpine
RUN apk add --no-cache unzip
COPY gacha-mia-tsaki-site.zip /tmp/site.zip
RUN rm -rf /usr/share/nginx/html/* \
    && unzip -q /tmp/site.zip -d /usr/share/nginx/html \
    && rm -f /usr/share/nginx/html/Dockerfile /usr/share/nginx/html/nginx.conf /usr/share/nginx/html/README.md /tmp/site.zip \
    && printf 'server {\n    listen 8080;\n    server_name _;\n    root /usr/share/nginx/html;\n    index index.html;\n    location / {\n        try_files $uri $uri/ =404;\n    }\n}\n' > /etc/nginx/conf.d/default.conf
EXPOSE 8080
