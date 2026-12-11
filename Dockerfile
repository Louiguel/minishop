# Image non privilégiée (utilisateur nginx, UID 101), version fixée
FROM nginxinc/nginx-unprivileged:1.31.7-alpine3.24

# Correctifs de sécurité Alpine publiés après l'image de base (relevés par Trivy),
# puis retour immédiat à l'utilisateur non privilégié.
USER root
RUN apk upgrade --no-cache
USER 101

COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY index.html contact.html /usr/share/nginx/html/
COPY css /usr/share/nginx/html/css
COPY images /usr/share/nginx/html/images

EXPOSE 8080

# 127.0.0.1 et non localhost : sous Alpine, localhost résout en ::1 alors que nginx écoute en IPv4
HEALTHCHECK --interval=30s --timeout=3s \
  CMD ["wget", "-q", "--spider", "http://127.0.0.1:8080/healthz"]
