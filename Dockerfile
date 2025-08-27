FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies
RUN apt-get update && \
    apt-get install -y git build-essential cmake libuv1-dev libssl-dev libhwloc-dev && \
    rm -rf /var/lib/apt/lists/*

# Clone xmrig source
RUN git clone https://github.com/xmrig/xmrig.git /xmrig

# Build
WORKDIR /xmrig
RUN mkdir build && cd build && cmake .. && make -j$(nproc)

# Run
CMD ["./build/xmrig"]
