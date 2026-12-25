# Keep the existing proxy generator while patching the HTTP server underneath it.
FROM nginxproxy/nginx-proxy:1.11.6-alpine@sha256:99376e95c8754547213d411222a2c4dca046d974e753ae2a1c9aef09b2c03364 AS proxy
FROM nginx:1.31.11-alpine@sha256:25a0ee122bb000ec1286aa01f6dd34c8e01fb1a2c730e723398c513093cdc2c8

RUN apk add --no-cache bash openssl
COPY --from=proxy /usr/local/bin/docker-gen /usr/local/bin/forego /usr/local/bin/
COPY --from=proxy /etc/nginx/ /etc/nginx/
COPY --from=proxy /usr/share/nginx/html/ /usr/share/nginx/html/
COPY --from=proxy /app/ /app/
ENV NGINX_PROXY_VERSION=1.11.6 \
    DOCKER_GEN_VERSION=0.17.2 \
    DOCKER_HOST=unix:///tmp/docker.sock
WORKDIR /app
ENTRYPOINT ["/app/docker-entrypoint.sh"]
CMD ["forego", "start", "-r"]
