FROM mcr.microsoft.com/devcontainers/base:ubuntu-22.04

ARG SWIFT_VERSION=5.10.1
ARG SWIFT_DOWNLOAD_PLATFORM=ubuntu2204
ARG SWIFT_ARCHIVE_PLATFORM=ubuntu22.04

RUN apt-get update \
    && export DEBIAN_FRONTEND=noninteractive \
    && apt-get install -y --no-install-recommends \
        binutils \
        ca-certificates \
        curl \
        gnupg \
        libcurl4-openssl-dev \
        libedit2 \
        libgcc-11-dev \
        libpython3.10 \
        libsqlite3-0 \
        libstdc++-11-dev \
        libxml2-dev \
        pkg-config \
        tzdata \
        unzip \
        zlib1g-dev \
    && curl -fsSL "https://download.swift.org/swift-${SWIFT_VERSION}-release/${SWIFT_DOWNLOAD_PLATFORM}/swift-${SWIFT_VERSION}-RELEASE/swift-${SWIFT_VERSION}-RELEASE-${SWIFT_ARCHIVE_PLATFORM}.tar.gz" -o /tmp/swift.tar.gz \
    && tar -xzf /tmp/swift.tar.gz -C / --strip-components=1 \
    && rm -f /tmp/swift.tar.gz \
    && rm -rf /var/lib/apt/lists/*
