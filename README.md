# Nginx404
A tiny nginx-based image built to respond with HTTP 404 for any request, without logging and without a response body.

Use this as a **fallback service** (for example, behind Traefik) so unmatched routes still hit middleware (e.g., abuse/IP checks) and return a clean 404.

## How to use it

### Docker run
```bash
docker run --rm -p 8080:80 nginx404
```

### Docker Compose
```yaml
services:
  nginx404:
    image: nginx404
    restart: unless-stopped
```

### Traefik fallback example
```yaml
labels:
  - "traefik.http.routers.fallback.rule=PathPrefix(`/`)"
  - "traefik.http.routers.fallback.priority=1"
  - "traefik.http.routers.fallback.entrypoints=websecure,websecureEx"
  - "traefik.http.routers.fallback.service=nginx404"
  - "traefik.http.services.nginx404.loadbalancer.server.port=80"
```