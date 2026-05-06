
(prover
  (name cvc5)
  (version "")
  (cmd "ulimit -t $timeout; cvc5 --tlimit 300000 --force-logic QF_BV '$file'")
  (sat "^sat")
  (unsat "^unsat")
  )

(prover
  (name cvc5uf)
  (version "")
  (cmd "ulimit -t $timeout; cvc5 --tlimit 300000 --force-logic QF_UFBV '$file'")
  (sat "^sat")
  (unsat "^unsat")
  )

(prover
  (name cvc5quf)
  (version "")
  (cmd "ulimit -t $timeout; cvc5 --tlimit 300000 --force-logic UFBV '$file'")
  (sat "^sat")
  (unsat "^unsat")
  )



(prover
 (name z3)
 (cmd "z3 '$file'")
 (version "")
 (sat "(^sat)|(s SATISFIABLE)")
 (unsat "unsat|(s UNSATISFIABLE)")) 

(prover
  (name tvsanity)
  (cmd "tv-sanity  '$file'")
  (unsat "unsat")
  (sat "^sat")
  (unknown "^unknown"))


(prover
  (name nospeculative)
  (cmd "tv-sanity --no-spec '$file'")
  (unsat "unsat")
  (sat "^sat")
  (unknown "^unknown"))

(prover
  (name patched_bitwuzla)
  (cmd "tv-sanity  '$file'")
  (unsat "unsat")
  (sat "^sat")
  (unknown "^unknown"))

(prover
  (name patched_bitwuzla)
  (cmd "tv-sanity  '$file'")
  (unsat "unsat")
  (sat "^sat")
  (unknown "^unknown"))


(prover
  (name default_bitwuzla)
  (cmd "tv-sanity  '$file' --disable-bw-patched")
  (unsat "unsat")
  (sat "^sat")
  (unknown "^unknown"))


(prover
  (name IncrFallback)
  (cmd "/Users/uqamich4/Documents/programming/basil-tv-artifact/tv-sanity/_build/default/bin/main.exe --no-z3-simplify --scope --timeout 5000 --cascade-solver '$file'")
  (unsat "^unsat")
  (sat "^sat")
  (unknown "^unknown"))


(prover
  (name IncrDomSpecFI)
  (cmd "/Users/uqamich4/Documents/programming/basil-tv-artifact/tv-sanity/_build/default/bin/main.exe --scope --timeout 0 '$file'")
  (unsat "^unsat")
  (sat "^sat")
  (unknown "^unknown"))


(prover
  (name IncrDom)
  (cmd "/Users/uqamich4/Documents/programming/basil-tv-artifact/tv-sanity-incr-dom/_build/default/bin/main.exe --scope --timeout 0 '$file'")
  (unsat "^unsat")
  (sat "^sat")
  (unknown "^unknown"))


(prover
  (name Incr)
  (cmd "/Users/uqamich4/Documents/programming/basil-tv-artifact/tv-sanity-incr/_build/default/bin/main.exe --timeout 0 '$file'")
  (unsat "^unsat")
  (sat "^sat")
  (unknown "^unknown"))


(prover
  (name tvsanityscope)
  (cmd "tv-sanity --scope --timeout 0 '$file'")
  (unsat "^unsat")
  (sat "^sat")
  (unknown "^unknown"))



(dir
  (path ".")
  (pattern ".*.smt2")
  (expect (const unsat)))


(task
  (name cntlm)
  (synopsis "run axiom encoding")
  (action
    (run_provers
      (dirs out/basilbenchcntlm-nodukcntlm-nodukgtirb)
      (provers (tvsanity))
      (timeout 60))))


(task
  (name uf)
  (synopsis "run uf encoding")
  (action
    (run_provers
      (dirs  out/cntlm-uf)
      (provers (cvc5uf z3))
      (timeout 60))))


(task
  (name axiom)
  (synopsis "run axiom encoding")
  (action
    (run_provers
      (dirs  out-comparison-thur/cntlm-axiom)
      (provers (cvc5quf))
      (timeout 60))))


(task
  (name baseline)
  (synopsis "incremental portfolio baseline")
  (action
    (run_provers
      (dirs  out-comparison-thur/cntlm-ackermann)
      (provers (nospeculative))
      (timeout 60))))

(task
  (name bw_comparison)
  (synopsis "comparison of bitwuzla patch")
  (action
    (run_provers
      (dirs  out-comparison-thur/cntlm-ackermann)
      (provers (patched_bitwuzla default_bitwuzla))
      (timeout 60))))


(task
  (name ackermann_comparison)
  (synopsis "parallel sanity")
  (action
    (run_provers
      (dirs  out-comparison-thur/cntlm-ackermann)
      (provers (cvc5 tvsanity))
      (timeout 60))))

