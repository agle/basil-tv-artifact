
FROM debian:testing-backports

RUN apt-get update && apt-get install -y python3-mesonpy ninja-build meson libmpfr-dev libgmp-dev git gcc build-essential pkg-config cmake
COPY bitwuzla ./bitwuzla/
RUN bash -c 'cd bitwuzla && mkdir usr && ./configure.py --prefix=$(realpath usr) && cd build && meson compile && ninja install'
ENTRYPOINT ["bitwuzla/usr/bin/bitwuzla"]
