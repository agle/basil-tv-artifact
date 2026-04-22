
# basil-tv artifact

This reproducibility package is publicly available at
[github.com/UQ-PAC/basil-tv-artifact](https://github.com/UQ-PAC/basil-tv-artifact).

It has been tested on a debian x86_64 machine, and an ubuntu 25 x86_64 with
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

## Scripts

We provide scripts to automate the process of running the container,

1. To run the initial test

```
time podman run -e JOBS="$JOBS" -e TIMEOUT="$TIMEOUT" -v ./out:/home/opam/out:Z,U -it ghcr.io/uq-pac/basil-tv-artifact:latest bash scripts/run.sh basilbench/conds/conds.gtirb 
```

2. To run the main experiment

```
time podman run -e JOBS="$JOBS" -e TIMEOUT="$TIMEOUT" -v ./out:/home/opam/out:Z,U -it ghcr.io/uq-pac/basil-tv-artifact:latest bash scripts/runnow.sh
```

Both of these emit output to the folder 'out', and start and leave the container running.

Below we provide instructions for manually running the experiemnts, and their expected output.


## Starting the container

We start the container with a long running process in the background, this must
be done once, before any of the subsequent commands. The scripts
`./preverify.sh` and `runexperiemnt.sh` and `start-container.sh` do this
automatically.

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

The output can then be found in `out` and copied to host as above or inspected
by entering the container, this contains the following files:

- `out/table.csv` --- summary table with
columns corresponding to those in the paper  (this is output by the script)
- `out/basilbenchcondscondsgtirb/summary.csv` --- row summary table corresponding to this benchmark
- `out/basilbenchcondscondsgtirb/tv_veri_result.csv` --- result of every
smt query
- `out/basilbenchcondscondsgtirb/*.smt2` --- all the verification tasks
emitted by the translation validator


This will output the results to the directory `./out`, and leave the container running once it returns.
To stop the container run the command

The output of the command (and stored in) `preverify-output.log` should contain the following:

(the warnings are due to a bug in the scala runtime with jdk25 and can be safely ignored)

```
WARNING: A terminally deprecated method in sun.misc.Unsafe has been called
WARNING: sun.misc.Unsafe::objectFieldOffset has been called by scala.runtime.LazyVals$ (file:/home/opam/BASIL/out/assembly.dest/out.jar)
WARNING: Please consider reporting this to the maintainers of class scala.runtime.LazyVals$
WARNING: sun.misc.Unsafe::objectFieldOffset will be removed in a future release
[INFO]   Basil
         Version: (unknown version)
         Commit:  (unknown commit)
[INFO]   [!] Loading Program
[INFO]   [!] Using ELF data from GTIRB: basilbench/conds/conds.gtirb
[INFO]   [!] Inserting PC-tracking requires/ensures
[INFO]   [!] Typecheck Passed
[INFO]   [!] Removing external function calls
[INFO]   [!] Stripping Unreachable
[INFO]   [!] Removed 17 functions (1 remaining)
[INFO]   [!] Removed unreachable blocks
[INFO]   [!] Typecheck Passed
[INFO]   tv-eval-marker: before-stmt-count=47
[INFO]   tv-eval-marker: before-guard-total-count=2
[INFO]   tv-eval-marker: before-guard-simple-count=0
[INFO]   tv-eval-marker: before-guard-complex-unique-count=2
[INFO]   tv-eval-marker: before-guard-complex-HasFlagRegisters-count=2
[INFO]   Splitting main_4196260 into 1 elements
[INFO]   Generating TV for : $Parameters$main_4196260$split-1
[INFO]   Write query out/basilbenchcondscondsgtirb/$Parameters$main_4196260$split-1.smt2
[INFO]   Splitting main_4196260 into 1 elements
[INFO]   Generating TV for : $AssumeCallPreserved$main_4196260$split-1
[INFO]   Write query out/basilbenchcondscondsgtirb/$AssumeCallPreserved$main_4196260$split-1.smt2
[INFO]   Splitting main_4196260 into 1 elements
[INFO]   Generating TV for : $simplifyCFG$main_4196260$split-1
[INFO]   Write query out/basilbenchcondscondsgtirb/$simplifyCFG$main_4196260$split-1.smt2
[INFO]   Splitting main_4196260 into 1 elements
[INFO]   Generating TV for : $DSA$main_4196260$split-1
[INFO]   Write query out/basilbenchcondscondsgtirb/$DSA$main_4196260$split-1.smt2
[INFO]   Splitting main_4196260 into 1 elements
[INFO]   Generating TV for : $CopyProp$main_4196260$split-1
[INFO]   Write query out/basilbenchcondscondsgtirb/$CopyProp$main_4196260$split-1.smt2
Map(main_4196260 -> Map(ZF_1:bv1 -> booltobv1(eq(bvadd(var2_4196264_bv64_2:bv64, 0xfffffffffff45aef:bv64), 0x0:bv64))), indirect_call_launchpad -> Map())
[INFO]   Splitting main_4196260 into 1 elements
[INFO]   Generating TV for : $GuardCleanup$main_4196260$split-1
[INFO]   Write query out/basilbenchcondscondsgtirb/$GuardCleanup$main_4196260$split-1.smt2
[INFO]   tv-eval-marker: after-guard-total-count=2
[INFO]   tv-eval-marker: after-guard-simple-count=2
[INFO]   tv-eval-marker: after-guard-complex-unique-count=0
List()
[INFO]   tv-eval-marker: after-stmt-count=40
[INFO]   [!] Simplify :: Writing simplification validation
[INFO]   [!] Stripping Unreachable
[INFO]   [!] Removed 1 functions (1 remaining)
[INFO]   [!] Translating to Boogie
[INFO]   [!] Typecheck Passed
[INFO]   Writing output

real	0m1.473s
user	0m5.581s
sys	0m0.298s
Running verification...out/basilbenchcondscondsgtirb/tv_veri_result.csv with 16 parallel solvers
file,sizebytes,outcome,time
out/basilbenchcondscondsgtirb/$GuardCleanup$main_4196260$split-1.smt2,19032,unsat,.031865695
out/basilbenchcondscondsgtirb/$simplifyCFG$main_4196260$split-1.smt2,53551,unsat,.037252777
out/basilbenchcondscondsgtirb/$CopyProp$main_4196260$split-1.smt2,41288,unsat,.038730180
out/basilbenchcondscondsgtirb/$DSA$main_4196260$split-1.smt2,58012,unsat,.042213374
out/basilbenchcondscondsgtirb/$Parameters$main_4196260$split-1.smt2,52308,unsat,.043521658
out/basilbenchcondscondsgtirb/$AssumeCallPreserved$main_4196260$split-1.smt2,53695,unsat,.047114405

  +-----------------------------+------+-----------+----------+------+------------+-------+-----+---+-------+-----------------+---------------+-----------+----------------+------------+-------------+--------+-----------
                            case stmts. stmts after reduction% guards simp guards% queries unsat sat unknown    total time (h)        mean (s)  median (s)       stddev (s)     5th% (s)     95th% (s) procs TO procs unsat
  +-----------------------------+------+-----------+----------+------+------------+-------+-----+---+-------+-----------------+---------------+-----------+----------------+------------+-------------+--------+-----------
R0 out/basilbenchcondscondsgtirb     47          40         14      2          100       6     6   0       0 6.68605802778e-05 0.0401163481667 0.040471777 0.00535091079235 0.0332124655 0.04621621825        0           1

FG assertions:
simplified to true / simplified to false / total
4               / 0                / 4

________________________________________________________
Executed in    1.77 secs      fish           external
   usr time   54.15 millis    1.40 millis   52.75 millis
   sys time   15.44 millis    0.15 millis   15.29 millis
```


### Exploring Container Contents

The container can be inspected interactively with the following command:

```
podman exec -it basil-tv-artifact bash
```

Now the script can be invoked manually on a specific file:

```
bash scripts/run.sh basilbench/conds/conds.gtirb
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


1. Enter an interactive shell:

```bash
user@host$ podman exec -it basil-tv-artifact bash
```

2. Reduce timeout

```bash
opam@container$ export TIMEOUT=10m
```

Optionally set number of threads via `JOBS` environment variable, but by default the number of cores available is used.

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

### Stopping the container

Once the experiments are finished the container can be stopped and removed with

```
podman kill basil-tv-artifact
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


