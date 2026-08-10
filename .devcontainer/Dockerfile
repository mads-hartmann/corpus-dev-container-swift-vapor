FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ARG SWIFT_VERSION=6.0.3

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        binutils \
        clang \
        curl \
        gnupg2 \
        libc6-dev \
        libcurl4-openssl-dev \
        libedit2 \
        libgcc-13-dev \
        libncurses-dev \
        libpython3.12 \
        libsqlite3-0 \
        libstdc++-13-dev \
        libxml2-dev \
        libz3-dev \
        pkg-config \
        tzdata \
        unzip \
        zlib1g-dev \
    && curl -fsSL "https://download.swift.org/swift-${SWIFT_VERSION}-release/ubuntu2404/swift-${SWIFT_VERSION}-RELEASE/swift-${SWIFT_VERSION}-RELEASE-ubuntu24.04.tar.gz" \
        | tar -xz -C /opt \
    && mv "/opt/swift-${SWIFT_VERSION}-RELEASE-ubuntu24.04" /opt/swift \
    && rm -rf /var/lib/apt/lists/*

ENV PATH="/opt/swift/usr/bin:${PATH}"
