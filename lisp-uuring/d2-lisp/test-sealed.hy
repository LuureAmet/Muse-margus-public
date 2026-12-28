; test-sealed.hy — tests for D2 L3, run via stdin (see README):
;   PYTHONNOUSERSITE=0 ~/.local/bin/hy - < test-sealed.hy
; Two tests document limits, labelled as such: symmetric keys mean a
; checker can also issue, and in-process key reading defeats the seal.
; Those passing = the design's boundary, stated exactly.

(import sys copy)
(sys.path.append (get sys.path 0))
(import provenance [tag confidence-of])
(import sealed [Registry SVal verify verify-report sealed-confidence
                audit-sealed])
(import aliasjob [build-alias-sets])

(setv passed 0)
(defn check [name cond]
  (global passed)
  (assert cond name)
  (setv passed (+ passed 1))
  (print (.format "PASS: {0}" name)))

(setv [reg keyring full confirmed] (build-alias-sets))

; 1. real job: merged set is capped by its weakest alias
(check "full alias set verifies" (verify full keyring))
(check "full alias set confidence is Guess (WaffaMargus caps it)"
       (= (sealed-confidence full) "Guess"))
(check "confirmed-only set is Fact"
       (= (sealed-confidence confirmed) "Fact"))
(check "audit names the load-bearing guess"
       (and (in "WaffaMargus" (audit-sealed full keyring))
            (in "LOAD-BEARING" (audit-sealed full keyring))
            (in "VERIFIED" (audit-sealed full keyring))))

; 2. L2's laundering move now fails verification
(setv laundered (tag "WaffaMargus (YouTube)" "trust me" "Fact"))
(check "plain-tag laundering still fools L1 confidence"
       (= (confidence-of laundered) "Fact"))
(check "but verify rejects it: not sealed"
       (not (verify laundered keyring)))

; 3. tampering with a copied chain is detected, each way
(defn tampered [mutate]
  (setv x (copy.deepcopy full))
  (mutate x)
  x)
(check "upgrading Guess->Fact in chain breaks seal"
       (not (verify (tampered
                      (fn [x] (setv (get (get x.chain 2) 2) "Fact")))
                    keyring)))
(check "dropping the weakest entry breaks seal"
       (not (verify (tampered
                      (fn [x] (setv x.chain
                                    (+ (cut x.chain 0 2)
                                       (cut x.chain 3 None)))))
                    keyring)))
(check "swapping the value under a good chain breaks seal"
       (not (verify (tampered
                      (fn [x] (setv x.value ["@Strateegiline"
                                             "Stage32: Margus Meigo"
                                             "WaffaMargus (YouTube)"
                                             "DefinitelyAlsoHim"])))
                    keyring)))
(check "reordering entries breaks seal"
       (not (verify (tampered
                      (fn [x] (setv x.chain (list (reversed x.chain)))))
                    keyring)))
(check "forged chain without the key fails"
       (not (verify (SVal "x" [["muse-alias-desk" "trust me" "Fact" ""
                                "00"]] "00")
                    keyring)))
(check "unknown registry is named in the report"
       (in "unknown registry"
           (.join " " (get (verify-report full {}) 1))))

; 4. untagged input to sealed derive is a signed Theory hole
(setv holed (reg.derive "sum" (fn [a b] (+ a b)) "Fact"
                        [(reg.issue 2 "counted" "Fact") 40]))
(check "sealed derive computes" (= holed.value 42))
(check "untagged hole caps at Theory and verifies as a hole"
       (and (= (sealed-confidence holed) "Theory")
            (verify holed keyring)))

; 5. cross-registry derive re-signs with endorsement note
(setv other (Registry "other-ai"))
(setv theirs (other.issue "claim" "their source" "Likely"))
(setv merged (reg.derive "merged" (fn [a] a) "Fact" [theirs]))
(check "cross-registry derive verifies under our keyring"
       (verify merged keyring))
(check "endorsement is explicit in the chain note"
       (in "via other-ai" (get (get merged.chain 0) 3)))

; 6. LIMITS, demonstrated: symmetric key + in-process access
(setv checker (Registry "muse-alias-desk"
                        (get keyring "muse-alias-desk")))
(check "LIMIT: checker key = issuer key (HMAC symmetric) — a checker
        can mint Fact-grade values; L4 needs asymmetric keys"
       (verify (checker.issue "minted by checker" "nowhere" "Fact")
               keyring))
(setv stolen (Registry "muse-alias-desk" reg._key))
(check "LIMIT: reading reg._key in-process defeats the seal entirely;
        capability is convention until key lives in another process"
       (verify (stolen.issue "forged" "trust me" "Fact") keyring))

(print "\n--- audit(full alias set), for the record ---")
(print (audit-sealed full keyring))
(print (.format "\n{0} tests passed, 0 failed (2 document limits)."
                passed))
