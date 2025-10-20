
## basil-tv artifact


### Pre-verification

Run the following command:

```
./preverify.sh
```

This runs the basil decompiler and translation validator on the trivial example in Figure 2.

This will output the results to the directory `./out`, and leave the container running once it returns.
To stop the container run the command

```
./stop-container.sh
```

Running `./preverify.sh` should produce output very close to the following:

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
[INFO]   Generating TV for : Parameters-main_4196260-split-1
[INFO]   Write query out-basilbenchcondscondsgtirb/Parameters-main_4196260-split-1.smt2
[INFO]   Splitting main_4196260 into 1 elements
[INFO]   Generating TV for : AssumeCallPreserved-main_4196260-split-1
[INFO]   Write query out-basilbenchcondscondsgtirb/AssumeCallPreserved-main_4196260-split-1.smt2
[INFO]   Splitting main_4196260 into 1 elements
[INFO]   Generating TV for : simplifyCFG-main_4196260-split-1
[INFO]   Write query out-basilbenchcondscondsgtirb/simplifyCFG-main_4196260-split-1.smt2
[INFO]   Splitting main_4196260 into 1 elements
[INFO]   Generating TV for : DSA-main_4196260-split-1
[INFO]   Write query out-basilbenchcondscondsgtirb/DSA-main_4196260-split-1.smt2
[INFO]   Splitting main_4196260 into 1 elements
[INFO]   Generating TV for : CopyProp-main_4196260-split-1
[INFO]   Write query out-basilbenchcondscondsgtirb/CopyProp-main_4196260-split-1.smt2
Map(main_4196260 -> Map(ZF_1:bv1 -> booltobv1(eq(bvadd(var2_4196264_bv64_2:bv64, 0xfffffffffff45aef:bv64), 0x0:bv64))), indirect_call_launchpad -> Map())
[INFO]   Splitting main_4196260 into 1 elements
[INFO]   Generating TV for : GuardCleanup-main_4196260-split-1
[INFO]   Write query out-basilbenchcondscondsgtirb/GuardCleanup-main_4196260-split-1.smt2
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
Running verification...out/basilbenchcondscondsgtirb/tv_veri_result.csv with 16 parallel solvers
file,sizebytes,outcome,time
out-basilbenchcondscondsgtirb/GuardCleanup-main_4196260-split-1.smt2,19032,unsat,.026823545
out-basilbenchcondscondsgtirb/CopyProp-main_4196260-split-1.smt2,41288,unsat,.027572245
out-basilbenchcondscondsgtirb/AssumeCallPreserved-main_4196260-split-1.smt2,53695,unsat,.030595699
out-basilbenchcondscondsgtirb/Parameters-main_4196260-split-1.smt2,52308,unsat,.031242306
out-basilbenchcondscondsgtirb/DSA-main_4196260-split-1.smt2,58012,unsat,.035950483
out-basilbenchcondscondsgtirb/simplifyCFG-main_4196260-split-1.smt2,53551,unsat,.037967760

  +-----------------------------+------+-----------+----------+------+------------+-------+-----+---+-------+-----------------+---------------+------------+----------------+----------+-------------+---------------
                            case stmts. stmts after reduction% guards simp guards% queries unsat sat unknown    total time (h)        mean (s)   median (s)       stddev (s)   5th% (s)     95th% (s) T.O. proc/procs
  +-----------------------------+------+-----------+----------+------+------------+-------+-----+---+-------+-----------------+---------------+------------+----------------+----------+-------------+---------------
R0 out-basilbenchcondscondsgtirb     47          40         14      2          100       6     6   0       0 5.28200105556e-05 0.0316920063333 0.0309190025 0.00446314187455 0.02701072 0.03746344075             0/1


  +-----------------------------+------+-----------+----------+------+------------+-------+-----+---+-------+-----------------+---------------+------------+----------------+----------+-------------+---------------
                            case stmts. stmts after reduction% guards simp guards% queries unsat sat unknown    total time (h)        mean (s)   median (s)       stddev (s)   5th% (s)     95th% (s) T.O. proc/procs
  +-----------------------------+------+-----------+----------+------+------------+-------+-----+---+-------+-----------------+---------------+------------+----------------+----------+-------------+---------------
R0 out-basilbenchcondscondsgtirb     47          40         14      2          100       6     6   0       0 5.28200105556e-05 0.0316920063333 0.0309190025 0.00446314187455 0.02701072 0.03746344075             0/1

```

### Running Experiments

The main experiment set can be run via:

```
./runexperiment.sh
```

This will start and enter the container in the foreground, it is a very long-running process.
By default it uses the maximum number of threads available, but will likely take more
than 12 hours to complete.

Once completed it will also leave the container running so that it can be entered with `./enter-container.sh`,
in addition to copying the output to the directory `./out`.


The effect of this script will be to:

1. Run basil on all the benchmark binaries
  - Dump the final IL output in the file `$dirname-output.il`
  - Dump all the SMT queries in `$dirname/*.smt2`
  - Dump intermediate IL files in `$dirname/*.il`
2. Run the smt solver on each smt file and collect results in `$dirname/tv_veri_results.csv`.
  This takes a substantial amount of time.

### Configuring the number of jobs

By default the number of jobs used is set to the number of cores available (the result of `nproc`).
The number of parallel threads used can be specified directly by setting the JOBS environment variable, e.g. using bash:

```bash
JOBS=2 ./preverify.sh
```

This should contain the line

```
Running verification...out/basilbenchcondscondsgtirb/tv_veri_result.csv with 2 parallel solvers
```

### Configuring timeout

The timeout per-query can be set via the `TIMEOUT` environment variable. This is passed to the
command `timeout` which supports the following format:

> DURATION is a floating point number with an optional suffix:
> 's' for seconds (the default), 'm' for minutes, 'h' for hours or 'd' for days.
> A duration of 0 disables the associated timeout.

Example:

```bash
JOBS=2 TIMEOUT=10m ./preverify.sh
```

The default timeout is `60m`.

### Building

This can be built as a oci image, `Containerfile` describes the dependencies, these are

- ocaml
- java
- smt solvers cvc5 and z3
- scala toolchain bootstrapped by mill
- basil source code
- smt and result processing scripts in ocaml

The image can be built with

```
podman build . -t ghcr.io/uq-pac/basil-tv-artifact:latest
```


## Source Layout

### BASIL

The source code for the paper's main contribution is located under the directory `BASIL/src/main/scala/ir/transforms/validate`.
Notably `BASIL/src/main/scala/ir/transforms/validate/SimplifyPipeline.scala` contains the validated transform pipeline and
invariant extraction code. Some documentation of this can be found under `BASIL/docs/src/development/tv`.

Basil is available publicly at [github.com/UQ-PAC/BASIL](https://github.com/UQ-PAC/BASIL). It also implements
a simpler immediate translation validation which calls z3 directyl. For example for any given arm64 gtirb file
(the output of `ddisasm --ir output.gtirb $BINARY`) we can run basil with translation-validation via:

```
cd BASIL
./mill run -i output.gtirb --lifter --simplify-tv-verify --dump-il output
```

### Benchmarks

Benchmark programs are located in `./basilbench`, these are pre-compiled and lifted. The compiler
and disassembly toolchain is not included in the main artifact.

