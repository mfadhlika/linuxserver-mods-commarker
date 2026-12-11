# syntax=docker/dockerfile:1

FROM ghcr.io/linuxserver/baseimage-alpine:3.23 AS buildstage


RUN \
    echo "**** install commarker ****" && \
    apk add --no-cache \
    python3 \
    py3-pip \
    py3-opencv && \
    mkdir -p /root-layer/ && \
    pip install --no-dependencies --target /root-layer "https://github.com/mfadhlika/commarker/archive/refs/heads/main.zip"

# copy local files
COPY root/ /root-layer/

## Single layer deployed image ##
FROM scratch

LABEL maintainer="mfadhlika"

# Add files from buildstage
COPY --from=buildstage /root-layer/ /
