
## basil-tv artifact


### Pre-verification

Run the following command:

```
bash scripts/run.sh basilbench/conds/conds.gtirb
```

This runs the basil decompiler and translation validator on the trivial example in Figure 2.

It should produce output similar to the following:

```
[INFO]   Basil
         Version: 0.1.2-alpha-1270-gc2de39201-dirty
         Commit:  c2de39201e4259f536d588b67ef4e6836ab996f8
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
Running verification...out-basilbenchcondscondsgtirb/tv_veri_result.csv
file,sizebytes,outcome,time
out-basilbenchcondscondsgtirb/GuardCleanup-main_4196228-split-1.smt2,24062,unsat,.047402471
out-basilbenchcondscondsgtirb/simplifyCFG-main_4196260-split-1.smt2,53551,unsat,.048405881
out-basilbenchcondscondsgtirb/Parameters-main_4196260-split-1.smt2,52308,unsat,.050404019
out-basilbenchcondscondsgtirb/simplifyCFG-main_4196228-split-1.smt2,39878,unsat,.055707055
out-basilbenchcondscondsgtirb/DSA-main_4196228-split-1.smt2,44034,unsat,.055524430
out-basilbenchcondscondsgtirb/Parameters-main_4196228-split-1.smt2,38686,unsat,.063427530
out-basilbenchcondscondsgtirb/CopyProp-main_4196228-split-1.smt2,42089,unsat,.062381359
out-basilbenchcondscondsgtirb/AssumeCallPreserved-main_4196260-split-1.smt2,53695,unsat,.060773117
out-basilbenchcondscondsgtirb/DSA-main_4196260-split-1.smt2,58012,unsat,.062087314
out-basilbenchcondscondsgtirb/AssumeCallPreserved-main_4196228-split-1.smt2,39878,unsat,.066388668
out-basilbenchcondscondsgtirb/GuardCleanup-main_4196260-split-1.smt2,19032,unsat,.025178130
out-basilbenchcondscondsgtirb/CopyProp-main_4196260-split-1.smt2,41288,unsat,.027249159

  +-----------------------------+------+-----------+----------+------+------------+-------+-----+---+-------+-----------------+-------------+------------+---------------+-------------+------------+---------------
                            case stmts. stmts after reduction% guards simp guards% queries unsat sat unknown    total time (h)      mean (s)   median (s)      stddev (s)      5th% (s)    95th% (s) T.O. proc/procs
  +-----------------------------+------+-----------+----------+------+------------+-------+-----+---+-------+-----------------+-------------+------------+---------------+-------------+------------+---------------
R0 out-basilbenchcondscondsgtirb     47          40         14      2          100      12    12   0       0 0.000173591425833 0.05207742775 0.0556157425 0.0135473150379 0.02631719595 0.0647600421             0/2


  +-----------------------------+------+-----------+----------+------+------------+-------+-----+---+-------+-----------------+-------------+------------+---------------+-------------+------------+---------------
                            case stmts. stmts after reduction% guards simp guards% queries unsat sat unknown    total time (h)      mean (s)   median (s)      stddev (s)      5th% (s)    95th% (s) T.O. proc/procs
  +-----------------------------+------+-----------+----------+------+------------+-------+-----+---+-------+-----------------+-------------+------------+---------------+-------------+------------+---------------
R0 out-basilbenchcondscondsgtirb     47          40         14      2          100      12    12   0       0 0.000173591425833 0.05207742775 0.0556157425 0.0135473150379 0.02631719595 0.0647600421             0/2

```


### Running Experiments

The entrypoint to the experiments is the script `./runnow.sh`. This will

1. Run basil on all the benchmark binaries, this will
  - Dump the final IL output in the file `$dirname-output.il`
  - Dump all the SMT queries in `$dirname/*.smt2`
  - Dump intermediate IL files in `$dirname/*.il`
2. Run the smt solver on each smt file and collect results in `$dirname/tv_veri_results.csv`.
  This takes a substantial amount of time.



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
podman build .
```
