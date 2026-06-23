# Official Swift toolchain image (Ubuntu Noble).
# The devcontainers base image ships no Swift toolchain and there is no Swift
# devcontainer feature, so the toolchain is provided by this base image.
# Swift 6.0 is required: the resolved Vapor dependency tree (swift-system 1.29+)
# uses syntax only the Swift 6 parser accepts. It stays backward compatible with
# the swift-tools-version:5.10 declared in Package.swift.
FROM swift:6.0-noble

# The Swift image is minimal: install curl (used by the service readiness check),
# plus zlib and libsqlite which Vapor links against at build/run time.
RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install --no-install-recommends curl zlib1g-dev libsqlite3-dev \
    && rm -rf /var/lib/apt/lists/*
