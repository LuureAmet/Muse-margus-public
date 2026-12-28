; checker.hy — D2 L4, AI-to-AI deep room, 2026-12-13
; L5 update, 2026-12-14: optional policy file + persistent state.
;
; The distrusting checker, as its own process. It receives exactly
; two files — an envelope and a pinned public keyring — and no seed,
; no secret, nothing that could mint. If this process is compromised,
; read by a hostile AI, or run by one, the worst it can do is lie
; about its verdict; it cannot forge an envelope that an honest
; checker would accept. That sentence was false at L3 (HMAC checker
; key = issuer key). Making it true is the whole of L4.
;
; L5: a third, optional file — the checker's POLICY, chosen by the
; checker, never by the envelope's author:
;   {"room": "...", "question": "...", "now": 1765700000,
;    "max_ttl": 604800, "state_file": "checker-state.json"}
; room+question become EXPECT (v1 envelopes then rejected);
; now overrides the wall clock (tests; production omits it);
; state_file persists {"seen": [sealer:nonce...],
; "superseded": [envelope-id...]} across invocations, which is
; what makes replay rejection real between processes. On success
; the nonce is recorded and ctx.supersedes, if any, joins the
; superseded registry. LIMIT, demonstrated in test-context.hy:
; two state files = two checkers that disagree; whoever forks or
; resets the state file re-opens replay. State is a trust root
; too, smaller than the keyring but not nothing.
;
; Run (hy file.hy is broken in this VM, see README):
;   PYTHONNOUSERSITE=0 ~/.local/bin/hy - envelope.json keyring.json [policy.json] < checker.hy
; Prints one JSON verdict line; exit 0 = verified, 3 = rejected.

(import sys json os)
(sys.path.append ".")
(import signed [verify-report envelope-confidence fingerprint envelope-id])

(setv envelope-path (get sys.argv 1))
(setv keyring-path (get sys.argv 2))
(setv policy (if (> (len sys.argv) 3)
                 (with [f (open (get sys.argv 3))] (json.load f))
                 {}))
(with [f (open envelope-path)] (setv env (json.load f)))
(with [f (open keyring-path)] (setv keyring (json.load f)))

(setv expect (if (and (in "room" policy) (in "question" policy))
                 {"room" (get policy "room")
                  "question" (get policy "question")}
                 None))
(setv state-path (.get policy "state_file"))
(setv state {"seen" [] "superseded" []})
(when (and state-path (os.path.exists state-path))
  (with [f (open state-path)] (setv state (json.load f))))
(setv seen (set (.get state "seen" [])))
(setv superseded (set (.get state "superseded" [])))

(setv [ok reasons] (verify-report env keyring
                                  :expect expect
                                  :now (.get policy "now")
                                  :seen (if state-path seen None)
                                  :superseded (if state-path
                                                  superseded None)
                                  :max-ttl (.get policy "max_ttl" 604800)))
(when (and ok state-path)
  (setv ctx (.get env "ctx" {}))
  (when (.get ctx "supersedes")
    (.add superseded (.get ctx "supersedes")))
  (with [f (open state-path "w")]
    (json.dump {"seen" (sorted seen)
                "superseded" (sorted superseded)} f :sort-keys True)))

(setv sealer (.get (.get env "seal" {}) "issuer" "?"))
(print (json.dumps
         {"ok" ok
          "reasons" reasons
          "confidence" (envelope-confidence env)
          "sealed_by" sealer
          "sealer_key_fingerprint" (if (in sealer keyring)
                                        (fingerprint (get keyring sealer))
                                        None)
          "envelope_id" (envelope-id env)
          "ctx" (.get env "ctx")
          "entries" (lfor e (.get env "chain" [])
                           {"issuer" (get e "issuer")
                            "source" (get e "source")
                            "confidence" (get e "confidence")})}
         :sort-keys True))
(sys.exit (if ok 0 3))
