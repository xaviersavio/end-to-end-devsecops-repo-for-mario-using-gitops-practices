# Infinite Mario - static HTML5/JavaScript game served by NGINX.
# Uses the unprivileged NGINX image: runs as a non-root user and listens on 8080.
FROM nginxinc/nginx-unprivileged:1.27-alpine

# Build-time values (pass from CI with --build-arg; defaults used for local builds)
ARG VERSION=latest
ARG GIT_COMMIT=unknown
ARG BUILD_DATE=unknown

# Standard OCI image labels
LABEL org.opencontainers.image.title="mario" \
      org.opencontainers.image.description="Infinite Mario HTML5 game served by NGINX (DevSecOps/GitOps demo)" \
      org.opencontainers.image.authors="xaviersavio" \
      org.opencontainers.image.source="https://github.com/xaviersavio/end-to-end-devsecops-repo-for-mario-using-gitops-practices" \
      org.opencontainers.image.base.name="nginxinc/nginx-unprivileged:1.28-alpine" \
      org.opencontainers.image.version="${VERSION}" \
      org.opencontainers.image.revision="${GIT_COMMIT}" \
      org.opencontainers.image.created="${BUILD_DATE}"

# Copy the game (HTML, JS, images, sounds) into the NGINX web root
COPY --chown=nginx:nginx webapp/ /usr/share/nginx/html/

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1:8080/ >/dev/null || exit 1

# The base image already starts NGINX in the foreground; no CMD needed.
