
(prover
  (name cvc5)
  (version "")
  (cmd "ulimit -t $timeout; cvc5 --force-logic QF_BV '$file'")
  (sat "^sat")
  (unsat "^unsat")
  )

(prover
  (name cvc5uf)
  (version "")
  (cmd "ulimit -t $timeout; cvc5 --force-logic QF_UFBV '$file'")
  (sat "^sat")
  (unsat "^unsat")
  )

(prover
  (name cvc5quf)
  (version "")
  (cmd "ulimit -t $timeout; cvc5 --force-logic UFBV '$file'")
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
  (cmd "ulimit -t $timeout; tv-sanity --timeout 999999999999 '$file'")
  (unsat "^unsat")
  (sat "^sat")
  (unknown "^unknown"))

(prover
  (name tvsanityscoped)
  (cmd "ulimit -t $timeout; tv-sanity --timeout 999999999999 --scope '$file'")
  (unsat "^unsat")
  (sat "^sat")
  (unknown "^unknown"))



(dir
  (path ".")
  (pattern ".*.smt2")
  (expect (const unsat)))


(task
  (name uf)
  (synopsis "run uf encoding")
  (action
    (run_provers
      (dirs  out/cntlm-uf)
      (provers (cvc5uf z3))
      (timeout 1200))))


(task
  (name axiom)
  (synopsis "run axiom encoding")
  (action
    (run_provers
      (dirs  out/cntlm-axiom)
      (provers (cvc5quf z3))
      (timeout 300))))

(task
  (name ackermann)
  (synopsis "run ackermann encoding")
  (action
    (run_provers
      (dirs  out/cntlm-ackermann)
      (provers (cvc5 z3 tvsanityscoped))
      (timeout 300))))



(task
  (name slowqueries)
  (synopsis "run ackermann encoding")
  (action
    (run_provers
      (dirs  out/broken)
      (provers (tvsanity tvsanityscoped))
      (timeout 300))))

(task
  (name solvercomparison)
  (synopsis "run solver comparison task")
  (action
    (run_provers
      (dirs  out/basilbenchcntlm-nodukcntlm-nodukgtirb/)
      (provers (tvsanity z3 cvc5))
      (timeout 300))))


(task
  (name run-tv)
  (synopsis "run tv-sanity on smts")
  (action
    (run_provers
      (dirs  out/)
      (provers (z3))
      (timeout 60))))


