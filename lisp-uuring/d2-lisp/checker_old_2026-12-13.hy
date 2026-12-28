; checker.hy — D2 L4, AI-to-AI deep room, 2026-12-13
;
; The distrusting checker, as its own process. It receives exactly
; two files — an envelope and a pinned public keyring — and no seed,
; no secret, nothing that could mint. If this process is compromised,
; read by a hostile AI, or run by one, the worst it can do is lie
; about its verdict; it cannot forge an envelope that an honest
; checker would accept. That sentence was false at L3 (HMAC checker
; key = issuer key). Making it true is the whole of L4.
;
; Run (hy file.hy is broken in this VM, see README):
;   PYTHONNOUSERSITE=0 ~/.local/bin/hy - envelope.json keyring.json < checker.hy
; Prints one JSON verdict line; exit 0 = verified, 3 = rejected.

(import sys json)
(sys.path.append ".")
(import signed [verify-report envelope-confidence fingerprint])

(setv envelope-path (get sys.argv 1))
(setv keyring-path (get sys.argv 2))
(with [f (open envelope-path)] (setv env (json.load f)))
(with [f (open keyring-path)] (setv keyring (json.load f)))

(setv [ok reasons] (verify-report env keyring))
(setv sealer (.get (.get env "seal" {}) "issuer" "?"))
(print (json.dumps
         {"ok" ok
          "reasons" reasons
          "confidence" (envelope-confidence env)
          "sealed_by" sealer
          "sealer_key_fingerprint" (if (in sealer keyring)
                                        (fingerprint (get keyring sealer))
                                        None)
          "entries" (lfor e (.get env "chain" [])
                           {"issuer" (get e "issuer")
                            "source" (get e "source")
                            "confidence" (get e "confidence")})}
         :sort-keys True))
(sys.exit (if ok 0 3))
