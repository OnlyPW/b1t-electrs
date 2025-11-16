FROM rust:1.75-bullseye

RUN apt-get update && apt-get install -y --no-install-recommends \
    clang cmake build-essential pkg-config && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . /app

RUN cargo build --release --bin electrs

VOLUME ["/data"]

EXPOSE 3000 50001

ENTRYPOINT ["/app/target/release/electrs"]
CMD ["-vvvv", "--jsonrpc-import", "--daemon-rpc-addr", "host.docker.internal:8332", "--cookie", "user:changeme", "--http-addr", "0.0.0.0:3000", "--electrum-rpc-addr", "0.0.0.0:50001", "--db-dir", "/data"]