; sealed.hy — D2 L3, AI-to-AI deep room, 2026-12-13
;
; L1 tag/why, L2 derive/audit. L2's demonstrated hole: provenance was
; advisory — (tag (untag x) "trust me" "Fact") laundered Guess to Fact.
; L3's job, two parts: (1) make laundering DETECTABLE, (2) do a real
; job from Margus's world better with this than without (aliasjob.hy).
;
; Design: a Registry is a capability. Only a registry can issue or
; derive sealed values, because only it holds the HMAC key. Every
; chain entry is signed over (registry, source, confidence, note,
; previous entry's signature) — a hash chain, so editing a confidence,
; dropping the weakest entry, or reordering entries breaks every
; signature after the edit. The value itself is bound by a final seal
; over (value, last signature), so swapping the value under a good
; chain also fails. verify() needs only a keyring {registry-name: key}
; — a checker AI can verify without being able to issue, IF it is
; given keys for checking... no: HMAC is symmetric, checker key =
; issuer key. That is the honest limit, below.
;
; What this stops (Fact, tested): plain-tag laundering (wrong type),
; hand-forged chains (no key), confidence upgrades in a copied chain,
; dropped load-bearing entries, value swaps, reordering.
; What it does NOT stop (Fact, also tested): anyone who can read the
; registry's key. Hy/Python has no real private attributes; in one
; process the "capability" is a convention with a lock drawn on it.
; Real separation needs the key in another process/machine, or
; asymmetric signatures (Ed25519: verify-key public, sign-key held by
; issuer only) — that is exactly D1's distrust problem, and L4 should
; do it with real asymmetric keys and two processes that distrust
; each other. AI-opinion: symmetric sealing is still worth it here —
; it catches the common case in this repo, which is not malice but a
; label quietly falling off / being upgraded in copying (see U15).
; Malice needs D1; carelessness needs this.

(import hmac hashlib secrets)
(import provenance [CONFIDENCE-ORDER weakest])

(defclass SVal []
  "A sealed value: .value, .chain of [registry source confidence note
   sig] entries, .seal binding value to the chain's last signature."
  (defn __init__ [self value chain seal]
    (setv self.value value)
    (setv self.chain (list chain))
    (setv self.seal seal))
  (defn __repr__ [self]
    (.format "#<SVal {0!r} entries={1}>" self.value (len self.chain))))

(defn -sign [key msg]
  (.hexdigest (hmac.new key (.encode msg "utf-8") hashlib.sha256)))

(defn -entry-msg [registry source confidence note prev-sig]
  (.join "\x1f" ["entry" registry source confidence note prev-sig]))

(defn -seal-msg [value last-sig]
  (.join "\x1f" ["seal" (repr value) last-sig]))

(defclass Registry []
  "Issuer capability. Name is public; key is not exported by any
   function here — but see header: in-process, that is convention."
  (defn __init__ [self name [key None]]
    (setv self.name name)
    (setv self._key (if (is key None) (secrets.token-bytes 32) key)))
  (defn keyring-entry [self]
    "For handing a checker the verification key. Symmetric: this also
     hands over issuing power. Recorded, not hidden."
    [self.name self._key])
  (defn -append [self chain source confidence note]
    (when (not (in confidence CONFIDENCE-ORDER))
      (raise (ValueError (.format "unknown confidence: {0!r}" confidence))))
    (setv prev (if chain (get (get chain -1) 4) "GENESIS"))
    (setv sig (-sign self._key
                     (-entry-msg self.name source confidence note prev)))
    (+ chain [[self.name source confidence note sig]]))
  (defn issue [self value source confidence [note ""]]
    (setv chain (self.-append [] source confidence note))
    (SVal value chain
          (-sign self._key (-seal-msg value (get (get chain -1) 4)))))
  (defn derive [self label f op-confidence inputs]
    "Like L2 derive, sealed. Inputs must be SVal (any registry whose
     chain this registry re-signs into its own chain — re-signing is
     an endorsement, stated in the note) or plain (explicit Theory
     hole, signed as a hole so it cannot be quietly removed)."
    (setv chain [])
    (for [[i x] (enumerate inputs)]
      (if (isinstance x SVal)
          (for [entry x.chain]
            (setv chain (self.-append
                          chain (get entry 1) (get entry 2)
                          (if (= (get entry 0) self.name)
                              (get entry 3)
                              (.format "{0} [via {1}]" (get entry 3)
                                       (get entry 0))))))
          (setv chain (self.-append
                        chain (.format "<untagged input {0}>" i) "Theory"
                        "no provenance — hole, capped at Theory"))))
    (setv result (f #* (lfor x inputs
                             (if (isinstance x SVal) x.value x))))
    (setv chain (self.-append chain label op-confidence
                              (.format "derived from {0} input(s)"
                                       (len inputs))))
    (SVal result chain
          (-sign self._key (-seal-msg result (get (get chain -1) 4))))))

(defn verify-report [x keyring]
  "Returns [ok? reasons]. KEYRING is {registry-name: key-bytes}."
  (when (not (isinstance x SVal))
    (return [False ["not a sealed value (plain tag carries no proof)"]]))
  (setv reasons [])
  (setv prev "GENESIS")
  (for [entry x.chain]
    (setv [registry source confidence note sig] entry)
    (if (not (in registry keyring))
        (.append reasons (.format "unknown registry: {0}" registry))
        (when (not (hmac.compare-digest
                     sig (-sign (get keyring registry)
                                (-entry-msg registry source confidence
                                            note prev))))
          (.append reasons
                   (.format "bad signature at entry: {0} [{1}]"
                            source confidence))))
    (setv prev sig))
  ; Seal check needs the last entry's registry key.
  (when x.chain
    (setv last-registry (get (get x.chain -1) 0))
    (when (in last-registry keyring)
      (when (not (hmac.compare-digest
                   x.seal (-sign (get keyring last-registry)
                                 (-seal-msg x.value prev))))
        (.append reasons "seal mismatch: value swapped or chain cut"))))
  [(= reasons []) reasons])

(defn verify [x keyring]
  (get (verify-report x keyring) 0))

(defn sealed-confidence [x]
  (setv c None)
  (for [entry x.chain]
    (setv c (if (is c None) (get entry 2) (weakest c (get entry 2)))))
  c)

(defn audit-sealed [x keyring]
  (setv [ok reasons] (verify-report x keyring))
  (setv lines [(.format "value: {0!r}" x.value)
               (.format "confidence: {0} (weakest link wins)"
                        (sealed-confidence x))
               (.format "seal: {0}" (if ok "VERIFIED"
                                        (+ "FAILED — "
                                           (.join "; " reasons))))])
  (setv weak (sealed-confidence x))
  (for [entry x.chain]
    (.append lines
             (.format "  [{0}] {1} (via {2}){3}{4}"
                      (get entry 2) (get entry 1) (get entry 0)
                      (if (get entry 3)
                          (.format " — {0}" (get entry 3)) "")
                      (if (= (get entry 2) weak)
                          "  <-- LOAD-BEARING" ""))))
  (.join "\n" lines))
