# Stage 1: Build the static site with Hugo
FROM ghcr.io/gohugoio/hugo:v0.157.0@sha256:7891d7636d357b582576ebb5cdfc990bf514827a6389aec624b12c2126d6127a AS builder

COPY --chown=hugo:hugo . /project
RUN hugo --minify --noBuildLock

# Stage 2: Serve with NGINX
FROM nginx:1.30-alpine@sha256:83cc137be6094da4a311e2882a048eb15d463ff06250f4c05dd611d27468bdce

COPY --from=builder /project/public/ /var/www/html/
COPY --from=builder /project/configs/nginx.conf /etc/nginx/

EXPOSE 80
