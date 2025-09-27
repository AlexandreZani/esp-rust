FROM rust:1.90

RUN apt update
RUN apt install -y libgit2-dev

RUN cargo install espup@0.15.1 --locked

RUN espup install -v 1.90.0.0

ENV LIBCLANG_PATH="/usr/local/rustup/toolchains/esp/xtensa-esp32-elf-clang/esp-19.1.2_20250225/esp-clang/lib"
ENV PATH="/usr/local/rustup/toolchains/esp/xtensa-esp-elf/esp-14.2.0_20240906/xtensa-esp-elf/bin:$PATH"
