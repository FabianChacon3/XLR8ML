FROM xlr8ml-dev:local
COPY --from=rv32i-spike:0d00c02 /opt/spike /opt/spike
ENV PATH="/opt/spike/bin:${PATH}"
RUN apt-get update && apt-get install -y --no-install-recommends \
      git ca-certificates python3-pip python3-venv g++ make device-tree-compiler && \
    rm -rf /var/lib/apt/lists/*
RUN python3 -m venv /opt/riscof-venv && \
    /opt/riscof-venv/bin/pip install --no-cache-dir "riscof==1.25.3"
ENV PATH="/opt/riscof-venv/bin:${PATH}"
RUN git clone --branch 3.9.1 --depth 1 https://github.com/riscv-non-isa/riscv-arch-test.git /opt/riscv-arch-test
WORKDIR /work
