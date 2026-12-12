# Small image published by the self test of docker-publish.yml.
FROM alpine:3.25.0@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc
ARG VERSION=dev
ENV APP_VERSION=$VERSION
USER nobody
CMD ["sh", "-c", "echo github-pipelines test image $APP_VERSION"]
