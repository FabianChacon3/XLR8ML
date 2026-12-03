FROM debian:trixie-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl gcc libc6-dev make python3 ghdl-mcode iverilog \
    && rm -rf /var/lib/apt/lists/*

ARG TARGETARCH
RUN set -eu; \
    case "$TARGETARCH" in \
        amd64) arch=x64; checksum=aaaa8060c914851a3e5ee1ba82cc3d6f80972f90638a05c6e823a37557a33758 ;; \
        arm64) arch=arm64; checksum=4e60e2a54c16385e4e2476d08240f857495d5a61609d97e1ee49f72875a6ec1e ;; \
        *) echo "Unsupported architecture: $TARGETARCH" >&2; exit 1 ;; \
    esac; \
    version=15.2.0-1; \
    url="https://github.com/xpack-dev-tools/riscv-none-elf-gcc-xpack/releases/download/v${version}"; \
    curl -fsSL --retry 3 "$url/xpack-riscv-none-elf-gcc-$version-linux-$arch.tar.gz" -o /tmp/riscv.tar.gz; \
    echo "$checksum  /tmp/riscv.tar.gz" | sha256sum -c -; \
    mkdir -p /opt/riscv; \
    tar -xzf /tmp/riscv.tar.gz --strip-components=1 -C /opt/riscv; \
    rm /tmp/riscv.tar.gz; \
    for executable in /opt/riscv/bin/riscv-none-elf-*; do \
        name="${executable##*/riscv-none-elf-}"; \
        ln -s "$executable" "/usr/local/bin/riscv64-unknown-elf-$name"; \
    done

WORKDIR /workspace
CMD ["bash"]
