# Small image published by the self test of docker-publish.yml.
FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
# The published image still ships a BusyBox affected by CVE-2026-124747; drop once the base has 1.38.0-r12.
RUN apk upgrade --no-cache busybox busybox-binsh ssl_client
ARG VERSION=dev
ENV APP_VERSION=$VERSION
USER nobody
CMD ["sh", "-c", "echo github-pipelines test image $APP_VERSION"]
