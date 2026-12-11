# syntax=docker/dockerfile:1

## Single layer deployed image ##
FROM scratch

LABEL maintainer="mfadhlika"

# copy local files
COPY root/ /
