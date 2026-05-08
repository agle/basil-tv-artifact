
# basil-tv artifact

This reproducibility package is publicly available at
[github.com/UQ-PAC/basil-tv-artifact](https://github.com/UQ-PAC/basil-tv-artifact).

It has been tested on a debian, ubuntu 25 and fedora x86_64 machine,
podman and docker, respectively, on a machine with a 13th Gen Intel(R) Core(TM)
i5-13600H.

The following instructions use `podman`, all commands should also be compatible with
the `docker` invocation in place of `podman`.

If your system only has `docker`, consider using `alias podman=docker` to allow
copy-pasting the commands below.

The host shell used throughout is `bash`.

## Importing Image

```
podman image load -i basil-tv-artifact-image.tar.gz
```

## Running Container


1. To run the initial test to make sure the demo is working

```
export TASK=basilbench/conds/conds.gtirb ; time podman run -e JOBS="$JOBS" -e TIMEOUT="$TIMEOUT" -v ./out:/home/opam/out:Z,U,rw -it  \
  ghcr.io/uq-pac/basil-tv-artifact:latest bash scripts/run.sh $TASK
```

The jobs evironment variable corresponds to the number of concurrent TV queries
to solve. It is generally recommended to limit jobs to 1 or 2, as each job
already runs a portfolio of 3 solvers.

Timeout defaults to "1m" meaning 1m, this could be reduced to 10s to reduce total time.

- Check that the results have appeard in the directory out/
- It should output the following table:

      +----+-------------------------------+---------+-----------------+----------+------------------+-----------------+----------------+--------------+
      |    | prog                          |   stmts |   Delta stmt. % |   guards |   simp. guards % | result U,S,TO   | procs U,S,TO   |   time (min) |
      |----+-------------------------------+---------+-----------------+----------+------------------+-----------------+----------------+--------------|
      |  0 | out/basilbenchcondscondsgtirb |      46 |        -71.7391 |        2 |              100 | (4, 0, 0)       | (1, 0, 0)      |    0.0837277 |
      +----+-------------------------------+---------+-----------------+----------+------------------+-----------------+----------------+--------------+

The out folder on the host should contain the following files:

- `out/basilbenchcondscondsgtirb/summary.csv` --- row summary table corresponding to this benchmark
- `out/basilbenchcondscondsgtirb/tv_veri_result.csv` --- result of every
smt query
- `out/basilbenchcondscondsgtirb/*.smt2` --- all the verification tasks
emitted by the translation validator


2. Run an individual benchmark

An individual benchmark can be run by replacing the TASK variable in the above
command with one of the below:

  basilbench/9base-6/cat/cat.gtirb
  basilbench/9base-6/strings/strings.gtirb
  basilbench/9base-6/date/date.gtirb
  basilbench/gzip/gzip_O0.gtirb
  basilbench/gzip/gzip.gtirb
  basilbench/cntlm-noduk/cntlm-noduk.gtirb
  basilbench/cntlm-noduk/cntlm-noduk_O0.gtirb


2. To run all the benchmarks

```
time podman run -e JOBS="$JOBS" -e TIMEOUT="$TIMEOUT" -v ./out:/home/opam/out:Z,U,rw -it ghcr.io/uq-pac/basil-tv-artifact:latest bash scripts/runnow.sh
```

This can take a substantial amount of time (multiple hours)

3. Run the solver comparison

```
time podman run -e JOBS="$JOBS" -e TIMEOUT="$TIMEOUT" -v ./out:/home/opam/out:Z,U,rw -it ghcr.io/uq-pac/basil-tv-artifact:latest bash scripts/benchpress.sh
open our/
```

This can take a substantial amount of time (multiple hours)

Both of these emit output to the folder 'out'.

### Exploring Container Contents

The container can be inspected interactively with the following command:

```bash
podman run -v ./out:/home/opam/out:Z,U -it  \
  ghcr.io/uq-pac/basil-tv-artifact:latest bash
```

Now the script can be invoked manually on a specific file:

```
(env) opam@d5a03f21c22c:~$ bash scripts/run.sh basilbench/conds/conds.gtirb
```

## Complete results reproduction

The main experiment is started with the script `scripts/runnow.sh` in the
container. From a shell on the host system (i.e. not an interactive shell in
the container), the script can be run via:


```bash
time podman exec basil-tv-artifact bash scripts/runnow.sh | tee -a experiment-output.log
podman cp basil-tv-artifact:/home/opam/out .
```

This will run in the container in the foreground, it is a very long-running
process. By default it uses the maximum number of threads available, but will
likely take more than **24 hours** to complete, with 8 threads on a modern computer.

Internally, what this script does is:

1. Run basil on all the benchmark binaries (`$dirname` will have a name of the
   format `out/<benchmark name>`)
  - Dump the final IL output in the file `$dirname-output.il`
  - Dump all the SMT queries in `$dirname/*.smt2`
  - Dump intermediate IL files in `$dirname/*.il`
2. Run the post-processor and SMT solver on each `.smt` file and collect results in
   `$dirname/tv_veri_results.csv`. This takes a substantial amount of time.

### Configuring the number of jobs/timeout

By default the number of jobs used is set to the number of cores available (the result of `nproc`).
The timeout defaults to 60 minutes. These can be configured with the `JOBS` and `TIMEOUT` environment variables:

```
time podman exec -e JOBS=2 -e TIMEOUT=60m basil-tv-artifact bash scripts/runnow.sh | tee -a experiment-output.log
```


`TIMEOUT` is passed to the command `timeout` which supports the following
format:

> DURATION is a floating point number with an optional suffix:
> 's' for seconds (the default), 'm' for minutes, 'h' for hours or 'd' for days.
> A duration of 0 disables the associated timeout.

Example:

## Short partial peproduction

We can run each benchmark program individually to run a subset of the benchmark
in a shorter timeframe.

(!) if a process is interrupted with ctrl-c / sigint it may leave smt solver
processes around, it is a good idea to run `pkill cvc5 & pkill z3 & pkill
tv-sanity` in the container to clean these up between runs.

3. Run the desired benchmarks, the gtirb files correspond to each row of the table in order:

(run inside the container at home directory)

```
# cat -O2 (~6 min with 16 jobs)
time bash scripts/run.sh basilbench/9base-6/cat/cat.gtirb

# strings -O2 (~6 min with 16 jobs)
time bash scripts/run.sh basilbench/9base-6/strings/strings.gtirb

# date -O2
time bash scripts/run.sh basilbench/9base-6/date/date.gtirb

# gzip -O0
time bash scripts/run.sh basilbench/gzip/gzip_O0.gtirb

# gzip -O2
time bash scripts/run.sh basilbench/gzip/gzip.gtirb

# cntlm -O0
time bash scripts/run.sh basilbench/cntlm-noduk/cntlm-noduk_O0.gtirb

# cntlm -O2
time bash scripts/run.sh basilbench/cntlm-noduk/cntlm-noduk.gtirb
```

4. (optionally) build aggregate table

(run inside the container at home directory)

```
tblproc $(ls out/basilbenchbase-*/ -d)
```

# Source Layout


The container can be inspected with the following:


```
time podman run -v ./out:/home/opam/out:Z,U -it ghcr.io/uq-pac/basil-tv-artifact:latest bash
```

Inside we have:

```bash
opam@79a5e5547cfe:~$ ls -1
BASIL             # BASIL decompiler source code
basilbench        # Benchmark binaries
scripts           # Benchmark scripts
tblproc           # Benchmark scripts
plots             # Benchmark scripts
tv-sanity         # Interactive TV effect solver process
```


The source code for the paper's main contribution is located under the
directory `BASIL/src/main/scala/ir/transforms/validate`. Notably
`BASIL/src/main/scala/ir/transforms/validate/SimplifyPipeline.scala` contains
the validated transform pipeline and invariant extraction code. Some
documentation of this can be found under `BASIL/docs/src/development/tv`.

The container has the followign files:


- BASIL : basil source code (includes translation validator at path
`BASIL/src/main/scala/ir/transforms/validate/`)
- basilbench : pre-disassembled benchmark programs (the `.gtirb` files) and their sources
- scripts : experiment scripts
- out : the results of running the experiments, with a subfolder per benchmark,
  il file output, .smt TV proofs, and .csv result tables
- tv-sanity: post-processing of SMT file and run interactive queries to
  simplify traces, before final SMT solver run

To run the tool on a specific example from inside the container we can use the
`run.sh` script (from inside the container) and provide it a gtirb file.


# Reproducing from public source code

This reproducibility package is publicly available at
[github.com/UQ-PAC/basil-tv-artifact](https://github.com/UQ-PAC/basil-tv-artifact).

The `Containerfile` builds an image containing the following dependencies:

- smt solvers cvc5 and z3
- java, scala toolchain bootstrapped by mill
- basil source code, copied from git submodules of translation validation
branch [github.com/uq-pac/basil](https://github.com/UQ-PAC/BASIL/tree/tv-redo)
- pre-compiles and ddisasm lifted benchmark programs available at
[https://github.com/agle/basilbench](https://github.com/agle/basilbench)
- ocaml, and smt and result processing scripts

The image can be built with:

```
git clone --recurse-submodules https://github.com/UQ-PAC/basil-tv-artifact.git
cd basil-tv-artifact
podman build . -t ghcr.io/uq-pac/basil-tv-artifact:latest
```

The above instructions can then be used to run benchmark tasks

### Benchmarks

Benchmark programs are located in `./basilbench`, these are pre-compiled and
lifted. The compiler and disassembly toolchain is not included in the main
artifact.

To compile and lift new benchmarks from c source code, [the script
here](https://github.com/agle/cross-docker-scripts) can be used, this pulls a
separate docker container which includes cross-compilers linux-elf aarch64
(basil's only supported input) and ddisasm.

---


## Starting the container

You can start the container and leave it running, and use opam exec (rather than podman run),
for example if mounting out/ does not work

```bash
podman run -d --rm --name basil-tv-artifact ghcr.io/uq-pac/basil-tv-artifact:latest infinity
```

```bash
mkdir out
podman run -it ghcr.io/uq-pac/basil-tv-artifact:latest /bin/bash
```


If the output is something along the lines of:

```
Error: creating container storage: the container name "basil-tv-artifact" is already in use by <sha>. You have to remove that container to be able to r
euse that name: that name is already in use, or use --replace to instruct Podman to do so.
```

The container is already running and nothing needs to be done.

(!) subsequent commands expect the container to have the name
    `basil-tv-artifact` as set above

## Initial smoke test

Assuming the container has been started as above, the following commands run
the basil decompiler and translation validator on the trivial example in Figure
2.

```bash
time podman exec basil-tv-artifact bash scripts/run.sh basilbench/conds/conds.gtirb | tee -a preverify-output.log
podman cp basil-tv-artifact:/home/opam/out .
```


### Stopping the container

Once the experiments are finished the container can be stopped and removed with

```
podman kill basil-tv-artifact
```


## Assembly sizes

   gtirb-pprinter basilbench/9base-6/cat/cat.gtirb > basilbench/9base-6/cat/cat.gtirb.asm
   gtirb-pprinter basilbench/9base-6/strings/strings.gtirb > basilbench/9base-6/strings/strings.gtirb.asm
   gtirb-pprinter basilbench/9base-6/date/date.gtirb > basilbench/9base-6/date/date.gtirb.asm
   gtirb-pprinter basilbench/gzip/gzip_O0.gtirb > basilbench/gzip/gzip_O0.gtirb.asm
   gtirb-pprinter basilbench/gzip/gzip.gtirb > basilbench/gzip/gzip.gtirb.asm
   gtirb-pprinter basilbench/cntlm-noduk/cntlm-noduk.gtirb > basilbench/cntlm-noduk/cntlm-noduk.gtirb.asm
   gtirb-pprinter basilbench/cntlm-noduk/cntlm-noduk_O0.gtirb > basilbench/cntlm-noduk/cntlm-noduk_O0.gtirb.asm



