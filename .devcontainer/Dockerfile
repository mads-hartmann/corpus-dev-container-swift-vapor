FROM mcr.microsoft.com/devcontainers/base:2.0.4-noble

ARG SWIFT_SIGNING_KEY=52BB7E3DE28A71BE22EC05FFEF80A866B47A981F
ARG SWIFT_BRANCH=swift-6.0.3-release
ARG SWIFT_VERSION=swift-6.0.3-RELEASE
ARG SWIFT_PLATFORM=ubuntu24.04

RUN export DEBIAN_FRONTEND=noninteractive && \
	apt-get update && \
	apt-get install -y --no-install-recommends \
		binutils \
		libcurl4-openssl-dev \
		libedit2 \
		libgcc-13-dev \
		libpython3-dev \
		libsqlite3-0 \
		libstdc++-13-dev \
		libxml2 \
		libxml2-dev \
		libncurses-dev \
		libz3-dev \
		pkg-config \
		tzdata \
		zlib1g-dev \
		curl \
		gnupg2 && \
	rm -rf /var/lib/apt/lists/*

RUN set -eux; \
	arch="$(dpkg --print-architecture)"; \
	case "$arch" in \
		amd64) suffix="" ;; \
		arm64) suffix="-aarch64" ;; \
		*) echo "Unsupported architecture: $arch" >&2; exit 1 ;; \
	esac; \
	swift_dir="https://download.swift.org/${SWIFT_BRANCH}/$(echo "${SWIFT_PLATFORM}" | tr -d .)${suffix}"; \
	swift_url="${swift_dir}/${SWIFT_VERSION}/${SWIFT_VERSION}-${SWIFT_PLATFORM}${suffix}.tar.gz"; \
	gnupghome="$(mktemp -d)"; \
	GNUPGHOME="$gnupghome" gpg --batch --keyserver keyserver.ubuntu.com --recv-keys "$SWIFT_SIGNING_KEY"; \
	curl -fsSL "$swift_url" -o /tmp/swift.tar.gz; \
	curl -fsSL "${swift_url}.sig" -o /tmp/swift.tar.gz.sig; \
	GNUPGHOME="$gnupghome" gpg --batch --verify /tmp/swift.tar.gz.sig /tmp/swift.tar.gz; \
	tar -xzf /tmp/swift.tar.gz --directory / --strip-components=1; \
	chmod -R o+r /usr/lib/swift; \
	rm -rf "$gnupghome" /tmp/swift.tar.gz /tmp/swift.tar.gz.sig

RUN swift --version
