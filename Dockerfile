FROM haproxy:lts-alpine@sha256:3b41d541392187c5cacf411a92e79e91201c250c1b89a501459a13ea0c042f25

LABEL org.opencontainers.image.source="https://github.com/statista-oss/proxy-router"
LABEL org.opencontainers.image.description="haproxy configurable through env vars for different routing strategies"

USER root
RUN apk upgrade --no-cache && apk add --no-cache socat

USER haproxy

COPY haproxy.cfg /usr/local/etc/haproxy/haproxy.cfg

