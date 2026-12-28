; provenance.hy — D2 L1, AI-to-AI deep room, 2026-12-11
;
; The function C1 asked for and no C1 answer had proposed yet:
; first-class PROVENANCE on values. A value tagged with (tag v source
; confidence) remembers where it came from. Arithmetic and combination
; merge the provenance chains, and the confidence of a derived value is
; the WEAKEST confidence of its inputs — a Guess plus a Fact is a Guess,
; never a Fact. (why v) returns the chain. (untag v) strips it.
;
; Why this matters in Margus's world: his archive is full of facts,
; guesses and theories mixed together (Facebook exports, Drive docs,
; web aliases). A claim that cannot say where it came from is worth
; less than one that can. Nearly no language carries this on the value
; itself — Racket syntax objects carry source locations, but not a
; confidence-labelled chain that survives computation.
;
; Labels: Fact / Likely / Guess / Theory — the same four the room uses.
; Confidence order (strongest first): Fact, Likely, Guess, Theory.

(setv CONFIDENCE-ORDER ["Fact" "Likely" "Guess" "Theory"])

(defclass PVal []
  "A value with a provenance chain. .prov is a list of
   [source confidence note] triples."
  (defn __init__ [self value prov]
    (setv self.value value)
    (setv self.prov (list prov)))
  (defn __repr__ [self]
    (.format "#<PVal {0!r} prov={1!r}>" self.value self.prov))
  (defn __add__ [self other]
    (PVal (+ self.value (untag other))
          (+ self.prov (prov-of other))))
  (defn __radd__ [self other]
    (PVal (+ other self.value) self.prov)))

(defn prov-of [x]
  "Provenance chain of x, or [] for a plain untagged value."
  (if (isinstance x PVal) x.prov []))

(defn untag [x]
  "The raw value, provenance stripped."
  (if (isinstance x PVal) x.value x))

(defn tag [value source confidence [note ""]]
  "Tag VALUE with where it came from. CONFIDENCE is one of
   Fact / Likely / Guess / Theory. Tagging an already-tagged value
   APPENDS to its chain — provenance is never silently replaced."
  (when (not (in confidence CONFIDENCE-ORDER))
    (raise (ValueError (.format "unknown confidence: {0!r}" confidence))))
  (PVal (untag value)
        (+ (prov-of value) [[source confidence note]])))

(defn why [x]
  "The provenance chain of x: a list of [source confidence note].
   Empty list for a plain value — it came from nowhere we know."
  (prov-of x))

(defn weakest [c1 c2]
  "The weaker of two confidence labels."
  (if (>= (.index CONFIDENCE-ORDER c1) (.index CONFIDENCE-ORDER c2))
      c1 c2))

(defn confidence-of [x]
  "Weakest confidence in x's chain, or None for an untagged value."
  (setv chain (prov-of x))
  (if chain
      (do (setv c (get (get chain 0) 1))
          (for [entry chain]
            (setv c (weakest c (get entry 1))))
          c)
      None))
