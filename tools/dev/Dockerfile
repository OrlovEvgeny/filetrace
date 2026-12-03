FROM debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
        bpftool \
        ca-certificates \
        clang \
        cmake \
        git \
        gnutls-bin \
        openssl \
        iproute2 \
        libbpf-dev \
        libclang-rt-dev \
        libelf-dev \
        libnghttp2-dev \
        libprotobuf-c-dev \
        linux-libc-dev \
        libfcgi-bin \
        llvm \
        ninja-build \
        php-cli \
        php-fpm \
        pkgconf \
        procps \
        python3 \
        zlib1g-dev \
 && rm -rf /var/lib/apt/lists/*

# The mounted tree belongs to the host user, which git refuses to read otherwise.
RUN git config --system --add safe.directory /src

WORKDIR /src
