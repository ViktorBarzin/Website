# Stage 1: Build the static site with Hugo
FROM ghcr.io/gohugoio/hugo:v0.172.4@sha256:5d6760b0ab7b8b88b4af9a833301b08e8205a3380b277334dfefb8c769041cf6 AS builder

COPY --chown=hugo:hugo . /project
RUN hugo --minify --noBuildLock

# Stage 2: Serve with NGINX
FROM nginx:1.30-alpine@sha256:83cc137be6094da4a311e2882a048eb15d463ff06250f4c05dd611d27468bdce

COPY --from=builder /project/public/ /var/www/html/
COPY --from=builder /project/configs/nginx.conf /etc/nginx/

EXPOSE 80
