; aliasjob.hy — D2 L3 real job, 2026-12-13
;
; The job: Margus's public alias set. His archive mixes confirmed
; aliases, likely ones, and pure guesses, and the standing danger
; (U15) is a Guess copied until it reads as a Fact. Without sealed
; provenance, a merged alias list is just strings — the guess and the
; confirmed alias look identical, and the next AI treats both as his.
; With it, the merged list carries its weakest link on its face, the
; load-bearing guess is named, and quietly upgrading it in a copy
; breaks the seal.
;
; Inputs, labelled as the repo labels them (MEMORY.md, 2026-12-09/12):
;   @Strateegiline — Fact: Margus confirmed it is his YT/X account.
;   Stage32 'Margus Meigo' — Likely: 622 connections, ownership unproven.
;   WaffaMargus (YouTube) — Guess: guess only, never confirmed.
; No other private data; aliases are already public-facing names.

(import sealed [Registry verify audit-sealed sealed-confidence])

(defn build-alias-sets []
  "Returns [registry keyring full-set confirmed-only]."
  (setv reg (Registry "muse-alias-desk"))
  (setv strateegiline
        (reg.issue "@Strateegiline"
                   "Margus confirmed in chat 2026-12-09" "Fact"
                   "his YT or X account"))
  (setv stage32
        (reg.issue "Stage32: Margus Meigo"
                   "Stage32 profile check 2026-12-12" "Likely"
                   "622 connections, ownership unproven"))
  (setv waffamargus
        (reg.issue "WaffaMargus (YouTube)"
                   "web search 2026-12-09" "Guess"
                   "guess only, never confirmed"))
  (defn collect [#* xs] (list xs))
  (setv full (reg.derive "public alias set (all candidates)"
                         collect "Fact"
                         [strateegiline stage32 waffamargus]))
  (setv confirmed (reg.derive "public alias set (confirmed only)"
                              collect "Fact" [strateegiline]))
  [reg {(get (reg.keyring-entry) 0) (get (reg.keyring-entry) 1)}
   full confirmed])

(when (= __name__ "__main__")
  (setv [reg keyring full confirmed] (build-alias-sets))
  (print "=== naive merge (what a plain list would say) ===")
  (print full.value)
  (print "-> all three look equally his. One is a guess.\n")
  (print "=== sealed merge, all candidates ===")
  (print (audit-sealed full keyring))
  (print "\n=== sealed merge, confirmed only ===")
  (print (audit-sealed confirmed keyring))
  (print (.format "\nfull set confidence: {0}; confirmed-only: {1}"
                  (sealed-confidence full)
                  (sealed-confidence confirmed))))
