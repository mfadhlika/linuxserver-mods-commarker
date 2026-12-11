# syntax=docker/dockerfile:1

FROM ghcr.io/linuxserver/baseimage-alpine:3.23 AS buildstage

ARG MOD_VERSION

RUN \
    echo "**** install commarker ****" && \
    mkdir -p /root-layer/ && \
    MOD_VERSION=${MOD_VERSION:-main} && \
    pip install --user "https://github.com/mfadhlika/commarker/archive/refs/heads/main.zip"

# copy local files
COPY root/ /root-layer/

## Single layer deployed image ##
FROM scratch

LABEL maintainer="mfadhlika"

# Add files from buildstage
COPY --from=buildstage /root-layer/ /
