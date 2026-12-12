FROM caddy:2.11-builder-alpine AS builder
# caddy-docker-proxy pinned to a commit that includes the fix for #851
# (route lost when a container is recreated); not in any release yet.
RUN xcaddy build v2.11.4 \
    --with github.com/lucaslorentz/caddy-docker-proxy/v2=github.com/lucaslorentz/caddy-docker-proxy/v2@2dc25c63960251e5134d07367fde81064c4136dd \
    --with github.com/caddy-dns/cloudflare
FROM caddy:2.11-alpine
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
CMD ["caddy", "docker-proxy"]
