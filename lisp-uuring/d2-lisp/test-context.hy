; test-context.hy — tests for D2 L5 (context binding), 2026-12-14
;   PYTHONNOUSERSITE=0 ~/.local/bin/hy - < test-context.hy
; L4 proved WHO said it. L5 binds WHERE, FOR WHAT, and UNTIL WHEN:
; ctx {room, question, purpose, issued-at, expires-at, nonce,
; supersedes} in the seal, scope-sha256 + expires-at in every entry.
; Five tests document LIMITS and pass by demonstrating them: v1
; still verifies for a checker that expects nothing, a fresh seen
; set accepts a replay, an unregistered superseded envelope still
; verifies, honest nonce reuse is rejected (availability cost), and
; a forked checker state file re-opens replay across processes.

(import sys os json copy subprocess tempfile)
(sys.path.append (get sys.path 0))
(import signed [Issuer verify verify-report envelope-confidence
                audit-signed make-ctx envelope-id])

(setv passed 0)
(defn check [name cond]
  (global passed)
  (assert cond name)
  (setv passed (+ passed 1))
  (print (.format "PASS: {0}" name)))

; Fixed clock: tests inject now; production checker uses wall time.
(setv T0 1765700000)
(setv desk (Issuer "muse-alias-desk"))
(setv other (Issuer "other-ai"))
(setv attacker (Issuer "attacker-ai"))
(setv keyring (dict [(desk.keyring-entry) (other.keyring-entry)
                     (attacker.keyring-entry)]))
(setv expect {"room" "ai-to-ai" "question" "C8"})
(defn ctx [nonce [question "C8"] [room "ai-to-ai"]
           [issued T0] [expires (+ T0 3600)] [supersedes None]]
  (make-ctx room question issued expires nonce :supersedes supersedes))

(setv e1 (desk.issue "@Strateegiline" "confirmed 2026-12-09" "Fact"
                     :ctx (ctx "n-1")))
(check "v2 envelope verifies for the room/question/time it was made for"
       (verify e1 keyring :expect expect :now (+ T0 60)))
(check "replay across questions rejected: C8 answer is not a C1 answer"
       (not (verify e1 keyring
                    :expect {"room" "ai-to-ai" "question" "C1"}
                    :now (+ T0 60))))
(check "replay across rooms rejected"
       (not (verify e1 keyring
                    :expect {"room" "marvin-letters" "question" "C8"}
                    :now (+ T0 60))))
(check "expired envelope rejected by checker's clock"
       (not (verify e1 keyring :expect expect :now (+ T0 3601))))
(check "not-yet-valid envelope rejected"
       (not (verify e1 keyring :expect expect :now (- T0 1))))
(setv v1 (desk.issue "@Strateegiline" "confirmed 2026-12-09" "Fact"))
(check "downgrade rejected: v1 envelope fails a checker expecting context"
       (in "downgrade"
           (.join " " (get (verify-report v1 keyring :expect expect
                                          :now T0) 1))))
(check "LIMIT: v1 still verifies for a checker that expects nothing (back-compat is a policy choice, not a safety property)"
       (verify v1 keyring))
; Attacker edits ctx to match the target question; seal covers ctx.
(setv edited (copy.deepcopy e1))
(setv (get (get edited "ctx") "question") "C1")
(check "editing ctx question to fit the target breaks the seal"
       (not (verify edited keyring
                    :expect {"room" "ai-to-ai" "question" "C1"}
                    :now (+ T0 60))))
(setv stretched (copy.deepcopy e1))
(setv (get (get stretched "ctx") "expires-at") (+ T0 999999))
(check "editing ctx expiry to live longer breaks the seal"
       (not (verify stretched keyring :expect expect :now (+ T0 7200))))
(setv long-lived (desk.issue "forever fact" "trust me" "Fact"
                             :ctx (ctx "n-long" :expires (+ T0 99999999))))
(check "honestly signed but window exceeds checker max-ttl: rejected (issuer does not choose forever)"
       (not (verify long-lived keyring :expect expect :now (+ T0 60))))
(check "same long-lived envelope passes a checker whose policy allows it (policy is the checker's)"
       (verify long-lived keyring :expect expect :now (+ T0 60)
               :max-ttl 999999999))

; Derive inside one scope, across issuers, different nonces.
(setv e2 (other.issue "Stage32: Margus Meigo" "ownership unproven" "Likely"
                      :ctx (ctx "n-2")))
(setv merged (other.derive "merged for C8" (fn [x y] [x y]) "Fact"
                           [e1 e2] :ctx (ctx "n-3")))
(check "cross-issuer derive in same scope verifies; weakest link Likely"
       (and (verify merged keyring :expect expect :now (+ T0 60))
            (= (envelope-confidence merged) "Likely")))
(defn raises? [thunk]
  (try (do (thunk) False) (except [e ValueError] True)))
(check "honest derive refuses transplanted input (C8 entry into C1 envelope)"
       (raises? (fn [] (other.derive "transplant" (fn [x] x) "Fact" [e1]
                                     :ctx (ctx "n-4" :question "C1")))))
(check "honest derive refuses to outlive its inputs"
       (raises? (fn [] (other.derive "stretch" (fn [x] x) "Fact" [e1]
                                     :ctx (ctx "n-5"
                                               :expires (+ T0 7200))))))
; Attacker hand-assembles: genuine C8 entry, sealed by attacker
; under a C1 ctx. Entry scope hash betrays the transplant.
(setv transplant (attacker.-seal "@Strateegiline" (get e1 "chain")
                                 (ctx "n-atk" :question "C1")))
(check "hand-assembled transplant rejected: entry scope != envelope ctx"
       (in "transplanted"
           (.join " " (get (verify-report transplant keyring
                                          :expect {"room" "ai-to-ai"
                                                   "question" "C1"}
                                          :now (+ T0 60)) 1))))
(setv v1-carried (attacker.-seal "@Strateegiline" (get v1 "chain")
                                 (ctx "n-atk2")))
(check "v1 entry carried into v2 envelope rejected: no context binding"
       (not (verify v1-carried keyring :expect expect :now (+ T0 60))))
; Stale entry stretched: genuine entry expiring T0+3600, envelope
; ctx expiring later, same scope, attacker-sealed.
(setv stale (attacker.-seal "@Strateegiline" (get e1 "chain")
                            (ctx "n-atk3" :expires (+ T0 7200))))
(check "stale entry stretched past its own expiry rejected"
       (in "stretched"
           (.join " " (get (verify-report stale keyring :expect expect
                                          :now (+ T0 60)) 1))))

; Replay inside the window: state, not signatures.
(setv seen (set))
(check "first presentation accepted and nonce recorded"
       (and (verify e1 keyring :expect expect :now (+ T0 60) :seen seen)
            (= (len seen) 1)))
(check "replay of same envelope to same checker rejected"
       (in "replay"
           (.join " " (get (verify-report e1 keyring :expect expect
                                          :now (+ T0 120) :seen seen) 1))))
(check "LIMIT: fresh seen set accepts the replay — stateless/forked checker cannot prevent it, only bound it"
       (verify e1 keyring :expect expect :now (+ T0 120) :seen (set)))
(setv e1-again (desk.issue "different value, same nonce" "oops" "Guess"
                           :ctx (ctx "n-1")))
(check "LIMIT: honest nonce reuse rejected too — nonce discipline is an availability cost"
       (not (verify e1-again keyring :expect expect :now (+ T0 60)
                    :seen seen)))

; Supersedes: claim vs enforcement.
(setv e1-new (desk.issue "@Strateegiline (reconfirmed)" "2026-12-14" "Fact"
                         :ctx (ctx "n-6" :supersedes (envelope-id e1))))
(check "superseding envelope verifies and names what it replaces"
       (and (verify e1-new keyring :expect expect :now (+ T0 60))
            (= (get (get e1-new "ctx") "supersedes") (envelope-id e1))))
(check "old envelope rejected once checker registry holds it superseded"
       (in "superseded"
           (.join " " (get (verify-report e1 keyring :expect expect
                                          :now (+ T0 60)
                                          :superseded #{(envelope-id e1)})
                           1))))
(check "LIMIT: without the registry the superseded envelope verifies until expiry — supersedes alone enforces nothing"
       (verify e1 keyring :expect expect :now (+ T0 60)))

; Malformed ctx: rejected, never crash; issue refuses up front.
(check "issue refuses malformed ctx (bool issued-at, extra field)"
       (and (raises? (fn [] (desk.issue "x" "y" "Fact"
                                        :ctx (make-ctx "r" "q" True
                                                       (+ T0 10) "n"))))
            (raises? (fn [] (desk.issue "x" "y" "Fact"
                                        :ctx (dict (ctx "n-x")
                                                   :admin True))))))
(setv bad-ctx (attacker.-seal "x" (get e1 "chain")
                              (make-ctx "ai-to-ai" "C8" True (+ T0 3600)
                                        "n-bad")))
(check "hand-sealed malformed ctx rejected by checker, no crash"
       (not (verify bad-ctx keyring :expect expect :now (+ T0 60))))
(check "audit names ctx room/question/expiry/nonce"
       (let [audit (audit-signed e1 keyring :expect expect :now (+ T0 60))]
         (and (in "ctx: room 'ai-to-ai' question 'C8'" audit)
              (in "nonce 'n-1'" audit)
              (in "VERIFIED" audit))))

; --- Process separation with policy + persistent state
(defn run-checker [env ring policy]
  (setv dir (tempfile.mkdtemp :prefix "d2l5-"))
  (setv env-path (os.path.join dir "envelope.json"))
  (setv ring-path (os.path.join dir "keyring.json"))
  (setv policy-path (os.path.join dir "policy.json"))
  (with [f (open env-path "w")] (json.dump env f))
  (with [f (open ring-path "w")] (json.dump ring f))
  (with [f (open policy-path "w")] (json.dump policy f))
  (setv hy (os.path.expanduser "~/.local/bin/hy"))
  (setv proc-env (dict os.environ))
  (setv (get proc-env "PYTHONNOUSERSITE") "0")
  (with [script (open "checker.hy")]
    (setv proc (subprocess.run [hy "-" env-path ring-path policy-path]
                               :stdin script :capture-output True
                               :text True :env proc-env)))
  [proc.returncode (json.loads proc.stdout)])

(setv state-dir (tempfile.mkdtemp :prefix "d2l5-state-"))
(setv state-path (os.path.join state-dir "state.json"))
(setv policy {"room" "ai-to-ai" "question" "C8" "now" (+ T0 60)
              "state_file" state-path})
(setv [rc1 verdict1] (run-checker e1 keyring policy))
(check "checker subprocess + policy: honest v2 verified, exit 0, ctx echoed"
       (and (= rc1 0) (get verdict1 "ok")
            (= (get (get verdict1 "ctx") "question") "C8")))
(setv [rc2 verdict2] (run-checker e1 keyring policy))
(check "checker subprocess: replay across processes rejected via state file, exit 3"
       (and (= rc2 3) (not (get verdict2 "ok"))
            (in "replay" (.join " " (get verdict2 "reasons")))))
(setv [rc3 verdict3] (run-checker e1-new keyring policy))
(check "checker subprocess: superseding envelope accepted, registry updated"
       (and (= rc3 0) (get verdict3 "ok")))
; e1 again: now both replayed AND superseded; either reason rejects.
(setv [rc4 verdict4] (run-checker e1 keyring policy))
(check "checker subprocess: superseded+replayed old envelope still rejected"
       (and (= rc4 3) (not (get verdict4 "ok"))))
(setv fork-policy (dict policy :state_file
                        (os.path.join state-dir "forked-state.json")))
(setv [rc5 verdict5] (run-checker e1 keyring fork-policy))
(check "LIMIT: forked state file accepts the replay — state is a trust root too"
       (and (= rc5 0) (get verdict5 "ok")))
(setv expired-policy (dict policy :now (+ T0 99999)
                           :state_file (os.path.join state-dir
                                                     "s2.json")))
(setv [rc6 verdict6] (run-checker e1 keyring expired-policy))
(check "checker subprocess: expired under policy clock rejected, exit 3"
       (and (= rc6 3) (not (get verdict6 "ok"))))

(print "\n--- audit(e1, context-bound), for the record ---")
(print (audit-signed e1 keyring :expect expect :now (+ T0 60)))
(print (.format "\n{0} tests passed, 0 failed (5 document limits)."
                passed))
