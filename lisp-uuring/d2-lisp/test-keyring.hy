; test-keyring.hy — tests for D2 L6 (keyring rotation/revocation),
; 2026-12-15.  PYTHONNOUSERSITE=0 ~/.local/bin/hy - < test-keyring.hy
; Genesis is out of band; everything after genesis must be
; evidence. Four tests document LIMITS and pass by demonstrating
; them: stolen-key race (first applied wins), fork divergence
; between two checkers, backdated-after-revocation historical
; acceptance, and the identity-key forgery that forces
; small-order rejection at admission.

(import sys copy)
(sys.path.append (get sys.path 0))
(import signed [Issuer verify make-ctx envelope-id])
(import ed25519 [verify-sig usable-public-key?])
(import keyring [genesis-state active-keyring historical-keyring
                 verify-current make-rotation make-revocation
                 apply-keyring-envelope])

(setv passed 0)
(defn check [name cond]
  (global passed)
  (assert cond name)
  (setv passed (+ passed 1))
  (print (.format "PASS: {0}" name)))
(defn raises? [thunk]
  (try (do (thunk) False) (except [e ValueError] True)))

(setv T0 1765700000)
(setv desk-v1 (Issuer "muse-alias-desk"))
(setv desk-v2 (Issuer "muse-alias-desk"))
(setv desk-v3 (Issuer "muse-alias-desk"))
(setv desk-recovery (Issuer "muse-alias-desk"))
(setv other (Issuer "other-ai"))
(setv attacker (Issuer "attacker-ai"))
(setv state0 (genesis-state
               [[desk-v1.name desk-v1.public-hex
                 desk-recovery.public-hex]
                [other.name other.public-hex None]]))
(setv expect {"room" "ai-to-ai" "question" "C8"})
(defn ctx [nonce]
  (make-ctx "ai-to-ai" "C8" T0 (+ T0 3600) nonce))

; --- admission: small-order keys never enter -------------------
(setv identity-hex
      "0100000000000000000000000000000000000000000000000000000000000000")
(check "LIMIT: identity key + R=identity,S=0 verifies for ANY message (L4 verify-sig semantics) — admission must reject small-order"
       (verify-sig (bytes.fromhex identity-hex) b"any message at all"
                   (+ (bytes.fromhex identity-hex) (bytes 32))))
(check "identity key is not usable; honest key is"
       (and (not (usable-public-key? (bytes.fromhex identity-hex)))
            (usable-public-key? (bytes.fromhex desk-v1.public-hex))))
(check "genesis refuses the identity key, loudly"
       (raises? (fn [] (genesis-state [["ghost" identity-hex None]]))))
(check "genesis refuses recovery == main key"
       (raises? (fn [] (genesis-state
                         [[desk-v1.name desk-v1.public-hex
                           desk-v1.public-hex]]))))

; --- honest rotation --------------------------------------------
(setv before (desk-v1.issue "@Strateegiline" "confirmed" "Fact"
                            :ctx (ctx "pre-rotation")))
(check "pre-rotation envelope verifies current"
       (verify-current before state0 :expect expect :now (+ T0 60)))
(setv rot1 (make-rotation desk-v1 desk-v2 desk-v1.public-hex 1 None
                          T0 (+ T0 3600) "rot-1"))
(setv [ok1 reasons1 state1]
      (apply-keyring-envelope state0 rot1 :now (+ T0 60)))
(check "honest rotation applies: old seals, new countersigns, seq 1"
       (and ok1 (= (get (active-keyring state1) desk-v1.name)
                   desk-v2.public-hex)))
(check "apply does not mutate the input state"
       (= (get (active-keyring state0) desk-v1.name)
          desk-v1.public-hex))
(setv after (desk-v2.issue "@Strateegiline" "confirmed" "Fact"
                           :ctx (ctx "post-rotation")))
(check "post-rotation envelope from new key verifies current"
       (verify-current after state1 :expect expect :now (+ T0 60)))
(check "pre-rotation envelope no longer verifies CURRENT (retired key)"
       (not (verify-current before state1 :expect expect
                            :now (+ T0 60))))
(check "pre-rotation envelope still audits under historical seq 0"
       (verify before (historical-keyring state1 desk-v1.name 0)
               :expect expect :now (+ T0 60)))
(check "replaying rot1 (rollback/resurrect retired key) rejected: seq"
       (not (get (apply-keyring-envelope state1 rot1 :now (+ T0 60)) 0)))
(setv rot-skip (make-rotation desk-v2 desk-v3 desk-v2.public-hex 3
                              (envelope-id rot1)
                              T0 (+ T0 3600) "rot-skip"))
(check "skipping seq (fast-forward past an unseen step) rejected"
       (not (get (apply-keyring-envelope state1 rot-skip
                                         :now (+ T0 60)) 0)))
(setv rot-wrong-sup (make-rotation desk-v2 desk-v3 desk-v2.public-hex
                                   2 None T0 (+ T0 3600) "rot-ws"))
(check "supersedes not naming last applied envelope rejected: fork/rollback"
       (not (get (apply-keyring-envelope state1 rot-wrong-sup
                                         :now (+ T0 60)) 0)))

; --- attacks on rotation ----------------------------------------
(setv rot-no-proof (copy.deepcopy rot1))
(setv (get (get rot-no-proof "value") "new-key-proof") (.hex (bytes 64)))
(check "rotation without valid new-key countersignature rejected (and seal breaks too)"
       (not (get (apply-keyring-envelope state0 rot-no-proof
                                         :now (+ T0 60)) 0)))
; Old key tries to rotate desk TO the attacker's key, attacker
; countersigns happily — that is legitimate IF desk-v1 chose it;
; the attack is the reverse: attacker seals a rotation of desk.
(setv attacker-as-desk (Issuer "muse-alias-desk"))
(setv rot-forged (make-rotation attacker-as-desk desk-v2
                               desk-v1.public-hex 1 None
                               T0 (+ T0 3600) "rot-forged"))
(check "impostor sealing rotation under victim name rejected: pinned key is not theirs"
       (not (get (apply-keyring-envelope state0 rot-forged
                                         :now (+ T0 60)) 0)))
(setv stranger (Issuer "stranger-ai"))
(setv stranger-v2 (Issuer "stranger-ai"))
(setv rot-stranger (make-rotation stranger stranger-v2
                                  stranger.public-hex 1 None
                                  T0 (+ T0 3600) "rot-stranger"))
(check "rotation cannot create identity: unknown name rejected however well signed"
       (not (get (apply-keyring-envelope state0 rot-stranger
                                         :now (+ T0 60)) 0)))
(setv rot-expired (make-rotation desk-v1 desk-v2 desk-v1.public-hex
                                 1 None T0 (+ T0 60) "rot-exp"))
(check "expired rotation rejected by checker clock"
       (not (get (apply-keyring-envelope state0 rot-expired
                                         :now (+ T0 3600)) 0)))
(setv failed-state (get (apply-keyring-envelope state0 rot-forged
                                                :now (+ T0 60)) 2))
(check "rejected envelope leaves state byte-identical (no half-rotation)"
       (= failed-state state0))

; --- recovery: lost key yes, stolen key no ----------------------
(setv rot-recovery (make-rotation desk-recovery desk-v3
                                  desk-v1.public-hex 1 None
                                  T0 (+ T0 3600) "rot-rec"
                                  :role "recovery"))
(setv [okr _r stater]
      (apply-keyring-envelope state0 rot-recovery :now (+ T0 60)))
(check "pre-committed recovery key rotates after main seed is LOST"
       (and okr (= (get (active-keyring stater) desk-v1.name)
                   desk-v3.public-hex)))
(setv other-v2 (Issuer "other-ai"))
(setv other-recovery (Issuer "other-ai"))
(setv rot-other-rec (make-rotation other-recovery other-v2
                                   other.public-hex 1 None
                                   T0 (+ T0 3600) "rot-other-rec"
                                   :role "recovery"))
(check "recovery rotation rejected when none was pre-committed at genesis"
       (not (get (apply-keyring-envelope state0 rot-other-rec
                                         :now (+ T0 60)) 0)))

; LIMIT: stolen-key race. Thief holds desk-v1 seed, rotates to
; thief key at seq 1 and reaches the checker first. Honest
; recovery rotation, also seq 1, is then a fork and loses.
(setv thief-key (Issuer "muse-alias-desk"))
(setv rot-thief (make-rotation desk-v1 thief-key desk-v1.public-hex
                              1 None T0 (+ T0 3600) "rot-thief"))
(setv [okt _t statet]
      (apply-keyring-envelope state0 rot-thief :now (+ T0 60)))
(check "LIMIT: stolen key rotates first and wins; honest recovery then rejected as fork — recovery saves loss, not theft (threshold signing is the real answer)"
       (and okt
            (= (get (active-keyring statet) desk-v1.name)
               thief-key.public-hex)
            (not (get (apply-keyring-envelope statet rot-recovery
                                               :now (+ T0 60)) 0))))

; LIMIT: fork divergence. Two checkers, opposite order, both
; internally consistent, different truths.
(setv rot-a (make-rotation desk-v1 desk-v2 desk-v1.public-hex 1 None
                           T0 (+ T0 3600) "rot-a"))
(setv rot-b (make-rotation desk-v1 desk-v3 desk-v1.public-hex 1 None
                           T0 (+ T0 3600) "rot-b"))
(setv checker-a (get (apply-keyring-envelope state0 rot-a
                                             :now (+ T0 60)) 2))
(setv checker-b (get (apply-keyring-envelope state0 rot-b
                                             :now (+ T0 60)) 2))
(check "LIMIT: forked rotations diverge two checkers, each rejecting the other's truth — agreement needs gossip/a log (D1, L7)"
       (and (!= (get (active-keyring checker-a) desk-v1.name)
                (get (active-keyring checker-b) desk-v1.name))
            (not (get (apply-keyring-envelope checker-a rot-b
                                               :now (+ T0 60)) 0))
            (not (get (apply-keyring-envelope checker-b rot-a
                                               :now (+ T0 60)) 0))))

; --- revocation ---------------------------------------------------
(setv revoke1 (make-revocation desk-v2 desk-v2.public-hex 2
                               (envelope-id rot1)
                               T0 (+ T0 3600) "rev-1"
                               :reason "seed on a lost laptop"))
(setv [okv _v state2]
      (apply-keyring-envelope state1 revoke1 :now (+ T0 60)))
(check "revocation applies; name leaves the active keyring"
       (and okv (not (in desk-v1.name (active-keyring state2)))))
(check "envelope from revoked key fails current verification"
       (not (verify-current after state2 :expect expect
                            :now (+ T0 60))))
(setv rot-after-revoke (make-rotation desk-recovery desk-v3
                                      desk-v2.public-hex 3
                                      (envelope-id revoke1)
                                      T0 (+ T0 3600) "rot-zombie"
                                      :role "recovery"))
(check "revocation is terminal: even recovery cannot resurrect the name"
       (not (get (apply-keyring-envelope state2 rot-after-revoke
                                         :now (+ T0 60)) 0)))
; LIMIT: backdating. Signed NOW with the revoked seed, ctx claims
; issued-at inside the honest window; historical audit accepts.
(setv backdated (desk-v2.issue "trust me, from before" "backdated"
                               "Fact" :ctx (ctx "backdated")))
(check "LIMIT: backdated post-revocation envelope passes HISTORICAL audit — issued-at is issuer-claimed; revocation cannot reach backwards without trusted time"
       (verify backdated (historical-keyring state2 desk-v1.name 1)
               :expect expect :now (+ T0 60)))

(print (.format "\n{0} tests passed, 0 failed (4 document limits)."
                passed))
