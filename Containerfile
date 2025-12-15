FROM ocaml/opam:ubuntu-24.04-ocaml-4.14
RUN sudo apt-get install cvc5 z3 pkg-config libgmp-dev python3 -y
RUN opam install z3 dune && eval $(opam env)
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
