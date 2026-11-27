# syntax=docker/dockerfile:1
# La vitrina no usa datos de servidor: se prerenderiza (nuxi generate) y se sirve estatica.
FROM node:24-alpine@sha256:116b800c3754b440ee0aa3ed2f20f5bf3d99a554bfd9adeea09ea8017f6e85f5 AS base
RUN corepack enable
WORKDIR /app

FROM base AS deps
COPY package.json pnpm-lock.yaml ./
RUN --mount=type=cache,id=pnpm,target=/root/.local/share/pnpm/store \
    pnpm install --frozen-lockfile --ignore-scripts

FROM base AS build
COPY --from=deps /app/node_modules ./node_modules
COPY . .
ENV NUXT_TELEMETRY_DISABLED=1
RUN pnpm exec nuxi generate .playground

# Servidor estatico: busybox httpd (busybox-extras de Alpine, ~0,5 MB). Caddy no cabe: su binario solo pesa 49 MB.
FROM alpine:3.24@sha256:f59abe656b692d901e184be3445e084786602108599d2a51d229c0f5a48c71bf AS httpd
RUN apk add --no-cache busybox-extras

FROM alpine:3.24@sha256:f59abe656b692d901e184be3445e084786602108599d2a51d229c0f5a48c71bf
COPY --from=httpd /bin/busybox-extras /bin/busybox-extras
COPY --from=build /app/.playground/.output/public /srv
COPY docker/httpd.conf /etc/httpd.conf
USER 10001:10001
EXPOSE 3400
HEALTHCHECK --interval=15s --timeout=3s --start-period=5s --retries=5 \
  CMD ["wget", "-q", "-O", "/dev/null", "http://127.0.0.1:3400/"]
CMD ["busybox-extras", "httpd", "-f", "-v", "-p", "3400", "-h", "/srv", "-c", "/etc/httpd.conf"]
