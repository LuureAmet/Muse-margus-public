; test-derive.hy — tests for D2 L2, run via stdin (see README):
;   PYTHONNOUSERSITE=0 ~/.local/bin/hy - < test-derive.hy
; Assertions ARE the test, as in L1. One test (laundering) passes by
; demonstrating a FAILURE of the design — it is labelled as such so
; nobody mistakes it for a feature.

(import sys)
(sys.path.append (get sys.path 0))
(import provenance [tag why untag confidence-of])
(import derive [derive derive* audit load-bearing dedup-chain])

(defn add [a b] (+ a b)) ; Hy: bare + is a macro, not a first-class fn

(setv passed 0)
(defn check [name cond]
  (global passed)
  (assert cond name)
  (setv passed (+ passed 1))
  (print (.format "PASS: {0}" name)))

; 1. basic derive: computes, merges chains, adds the step entry
(setv counted (tag 1195 "label count, read directly" "Fact"))
(setv estimated (tag 300 "eyeball estimate" "Guess"))
(setv total (derive "total messages" add counted estimated))
(check "derive computes over untagged inputs" (= (untag total) 1495))
(check "derive chain = 2 inputs + 1 step" (= (len (why total)) 3))
(check "Fact inputs + Guess input = Guess" (= (confidence-of total) "Guess"))
(check "step entry is last and labelled"
       (= (get (get (why total) 2) 0) "total messages"))

; 2. the step itself can downgrade Fact inputs
(setv shaky (derive* "heuristic projection" (fn [a b] (* (+ a b) 2))
                     "Theory" [counted counted]))
(check "Fact inputs + Theory step = Theory"
       (= (confidence-of shaky) "Theory"))
(check "same source twice dedups to one entry (+ step = 2)"
       (= (len (why shaky)) 2))

; 3. untagged input is a hole capped at Theory, never silent
(setv holed (derive "mystery sum" add counted 42))
(check "untagged input still computes" (= (untag holed) 1237))
(check "untagged input caps result at Theory"
       (= (confidence-of holed) "Theory"))
(check "hole is named in the chain"
       (any (lfor e (why holed) (.startswith (get e 0) "<untagged"))))

; 4. load-bearing = weakest entries only
(setv lb (load-bearing total))
(check "load-bearing is exactly the Guess entry"
       (= lb [["eyeball estimate" "Guess" ""]]))
(check "load-bearing of untagged is empty" (= (load-bearing 7) []))

; 5. audit renders value, confidence, and the load-bearing mark
(setv text (audit total))
(check "audit shows the value" (in "1495" text))
(check "audit shows weakest confidence" (in "confidence: Guess" text))
(check "audit marks the load-bearing link" (in "LOAD-BEARING" text))
(check "audit of untagged says NONE, loudly"
       (in "confidence: NONE" (audit 7)))

; 6. nested derive accumulates, confidence never rises
(setv doubled (derive "doubled total" (fn [a] (* a 2)) total))
(check "nested derive computes" (= (untag doubled) 2990))
(check "nested derive keeps Guess cap" (= (confidence-of doubled) "Guess"))
(check "nested chain keeps original sources"
       (any (lfor e (why doubled) (= (get e 0) "eyeball estimate"))))

; 7. a failing derivation leaves no fake result
(setv raised False)
(try
  (derive "boom" (fn [a] (/ a 0)) counted)
  (except [ZeroDivisionError] (setv raised True)))
(check "failing f propagates, no result fabricated" raised)

; 8. unknown op-confidence refused, as in L1
(setv refused False)
(try
  (derive* "x" add "Certain" [counted])
  (except [ValueError] (setv refused True)))
(check "unknown op-confidence raises ValueError" refused)

; 9. dedup keeps same source at two confidences (a visible smell)
(check "dedup is exact-triple only"
       (= (len (dedup-chain [["s" "Fact" ""] ["s" "Guess" ""]
                             ["s" "Fact" ""]]))
          2))

; 10. KNOWN HOLE, demonstrated: laundering works and we cannot stop
;     it at this level. This test passing is the design FAILING.
(setv laundered (tag (untag estimated) "trust me" "Fact"))
(check "KNOWN HOLE: untag+retag launders Guess to Fact (L3 problem)"
       (= (confidence-of laundered) "Fact"))

(print "\n--- audit(total), for the record ---")
(print (audit total))
(print (.format "\n{0} tests passed, 0 failed (1 of them documents a hole)."
                passed))
