FROM mcr.microsoft.com/devcontainers/base:ubuntu-22.04

ARG SWIFT_VERSION=5.10.1

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        binutils \
        clang \
        git \
        libcurl4-openssl-dev \
        libicu-dev \
        libssl-dev \
        pkg-config \
        tzdata \
        zlib1g-dev \
        ca-certificates \
        curl \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL "https://download.swift.org/swift-${SWIFT_VERSION}-release/ubuntu2204/swift-${SWIFT_VERSION}-RELEASE/swift-${SWIFT_VERSION}-RELEASE-ubuntu22.04.tar.gz" -o /tmp/swift.tar.gz \
    && tar -xzf /tmp/swift.tar.gz -C /opt \
    && ln -s "/opt/swift-${SWIFT_VERSION}-RELEASE-ubuntu22.04" /opt/swift \
    && rm /tmp/swift.tar.gz

ENV PATH="/opt/swift/usr/bin:${PATH}"
