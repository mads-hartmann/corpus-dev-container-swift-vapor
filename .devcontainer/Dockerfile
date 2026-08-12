FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ARG SWIFT_VERSION=6.1.2

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        binutils \
        ca-certificates \
        clang \
        curl \
        git \
        libc6-dev \
        libcurl4-openssl-dev \
        libicu-dev \
        libncurses6 \
        libpython3.12 \
        libsqlite3-0 \
        libxml2 \
        libz3-4 \
        pkg-config \
        tzdata \
        unzip \
        && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL "https://download.swift.org/swift-${SWIFT_VERSION}-release/ubuntu2404/swift-${SWIFT_VERSION}-RELEASE/swift-${SWIFT_VERSION}-RELEASE-ubuntu24.04.tar.gz" \
    -o /tmp/swift.tar.gz \
    && tar -xzf /tmp/swift.tar.gz -C /opt \
    && ln -s "/opt/swift-${SWIFT_VERSION}-RELEASE-ubuntu24.04" /opt/swift \
    && rm /tmp/swift.tar.gz

ENV PATH="/opt/swift/usr/bin:${PATH}"
