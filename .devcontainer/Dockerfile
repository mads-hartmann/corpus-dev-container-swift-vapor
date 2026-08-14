FROM mcr.microsoft.com/devcontainers/base:ubuntu-22.04

ARG SWIFT_VERSION=5.10.1

RUN apt-get update \
    && export DEBIAN_FRONTEND=noninteractive \
    && apt-get install -y --no-install-recommends \
        binutils \
        ca-certificates \
        curl \
        libc6-dev \
        libcurl4-openssl-dev \
        libedit2 \
        libgcc-11-dev \
        libpython3.10 \
        libsqlite3-0 \
        libstdc++-11-dev \
        libxml2-dev \
        libz3-dev \
        pkg-config \
        tzdata \
        unzip \
        zlib1g-dev \
    && architecture="$(dpkg --print-architecture)" \
    && case "$architecture" in \
        amd64) swift_platform="ubuntu2204"; swift_suffix="ubuntu22.04" ;; \
        arm64) swift_platform="ubuntu2204-aarch64"; swift_suffix="ubuntu22.04-aarch64" ;; \
        *) echo "Unsupported architecture: $architecture" >&2; exit 1 ;; \
    esac \
    && swift_archive="swift-${SWIFT_VERSION}-RELEASE-${swift_suffix}.tar.gz" \
    && curl -fsSL "https://download.swift.org/swift-${SWIFT_VERSION}-release/${swift_platform}/swift-${SWIFT_VERSION}-RELEASE/${swift_archive}" -o "/tmp/${swift_archive}" \
    && tar -xzf "/tmp/${swift_archive}" -C /opt \
    && mv "/opt/swift-${SWIFT_VERSION}-RELEASE-${swift_suffix}" /opt/swift \
    && rm -f "/tmp/${swift_archive}" \
    && rm -rf /var/lib/apt/lists/*

ENV PATH="/opt/swift/usr/bin:${PATH}"
