# Stage 1: Build the static site with Hugo
FROM ghcr.io/gohugoio/hugo:v0.157.0@sha256:7891d7636d357b582576ebb5cdfc990bf514827a6389aec624b12c2126d6127a AS builder

COPY --chown=hugo:hugo . /project
RUN hugo --minify --noBuildLock

# Stage 2: Serve with NGINX
FROM nginx:1.31-alpine@sha256:25a0ee122bb000ec1286aa01f6dd34c8e01fb1a2c730e723398c513093cdc2c8

COPY --from=builder /project/public/ /var/www/html/
COPY --from=builder /project/configs/nginx.conf /etc/nginx/

EXPOSE 80
