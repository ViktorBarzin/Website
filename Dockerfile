# Stage 1: Build the static site with Hugo
FROM ghcr.io/gohugoio/hugo:v0.174.0@sha256:c42268812f02da6500283ca4969a4eb93fe95a640a97765aa578e003cc0e3b40 AS builder

COPY --chown=hugo:hugo . /project
RUN hugo --minify --noBuildLock

# Stage 2: Serve with NGINX
FROM nginx:1.31-alpine@sha256:25a0ee122bb000ec1286aa01f6dd34c8e01fb1a2c730e723398c513093cdc2c8

COPY --from=builder /project/public/ /var/www/html/
COPY --from=builder /project/configs/nginx.conf /etc/nginx/

EXPOSE 80
