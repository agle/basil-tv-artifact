FROM ghcr.io/uq-pac/basil-tools-docker:flake-1bf2-619d3503 AS tools
COPY ./nix-compute-closure.py .
RUN echo 'export PATH=$(printf "%s/bin:" /nix/store/*-gnugrep-3.11 /nix/store/*-coreutils-9.7 /nix/store/*-findutils-4.10.0 /nix/store/*-python3-3.12.*):$PATH' > path.sh
RUN source ./path.sh && set -x && \
  echo \
    /nix/store/*-ddisasm* \
    /nix/store/*-aarch64-unknown-linux-gnu-gcc-* \
    /nix/store/*bash-interactive* > inputs.txt && \
  python3 nix-compute-closure.py $(cat inputs.txt) > keep.txt
USER 0
RUN source ./path.sh && echo "export PATH=\$PATH:$(printf ":%s/bin" $(cat inputs.txt))" > /tools-path.sh
RUN source ./path.sh && for d in /nix/store/*; do if ! grep $d keep.txt; then chmod -R +rwx $d && rm -rf $d; fi; done

FROM docker.io/ocaml/opam:ubuntu-24.04-ocaml-4.14
COPY --from=tools /nix /nix
COPY --from=tools /tools-path.sh .

RUN sudo apt-get install cvc5 z3 pkg-config libgmp-dev python3 -y
RUN opam install dune && eval $(opam env)
RUN sudo apt-get install liblapacke-dev libopenblas-dev zlib1g-dev -y
RUN sudo apt-get install bc -y
RUN sudo apt-get install openjdk-25-jre-headless -y
RUN opam install parsexp sexplib0 owl

COPY --chown=opam ./BASIL /home/opam/BASIL
COPY --chown=opam ./BASIL/.git /home/opam/BASIL/.git
RUN cd /home/opam/BASIL && ./mill assembly

COPY --chown=opam ./tv-sanity /home/opam/tv-sanity
RUN cd /home/opam/tv-sanity && eval $(opam env) && dune build --profile=release && dune install

COPY --chown=opam ./tblproc /home/opam/tblproc
RUN cd /home/opam/tblproc && eval $(opam env) && dune build --profile=release && dune install

COPY --chown=opam ./scripts /home/opam/scripts
COPY --chown=opam ./basilbench /home/opam/basilbench

RUN mkdir /home/opam/out
RUN echo "eval $(opam env)" >> /home/opam/.bashrc
RUN echo "source tools-path.sh" >> /home/opam/.bashrc
