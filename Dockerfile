FROM alpine:3.24

# Install base
RUN apk add --no-cache python3 git bash

# Install build tools
RUN apk add --no-cache make cmake ccache ninja

# Install compilers
RUN apk add --no-cache gcc g++ gcc-arm-none-eabi g++-arm-none-eabi clang clang-extra-tools \
        compiler-rt lld llvm

# Install protobuf
RUN apk add --no-cache protobuf protobuf-dev py3-protobuf py3-grpcio py3-setuptools

# Install other dependencies
RUN apk add --no-cache gtest-dev boost-dev nlohmann-json openssl-dev openssl-libs-static

# Install CI tools: checks, coverage, the web and browser tests, and Docker for building images
RUN apk add --no-cache pre-commit gcovr nodejs npm chromium \
        docker-cli docker-cli-buildx docker-cli-compose

# Install ctcache, which caches clang-tidy's results: run /opt/ctcache/clang-tidy in its place
RUN git clone --quiet --depth 1 --branch 1.2.0 https://github.com/matus-chochlik/ctcache /opt/ctcache \
        && rm -rf /opt/ctcache/.git
