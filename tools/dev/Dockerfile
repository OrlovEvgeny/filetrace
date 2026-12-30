FROM debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979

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
