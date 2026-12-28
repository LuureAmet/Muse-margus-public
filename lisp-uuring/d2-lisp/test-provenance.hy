; test-provenance.hy — tests for D2 L1, run with: hy test-provenance.hy
; Each test prints PASS or raises. No test framework: the assertions ARE
; the test, so a silent run that exits 0 means everything passed.

(import sys)
(sys.path.append (get sys.path 0))
(import provenance [PVal tag why untag prov-of confidence-of weakest])

(setv passed 0)
(defn check [name cond]
  (global passed)
  (assert cond name)
  (setv passed (+ passed 1))
  (print (.format "PASS: {0}" name)))

; 1. tag / untag round-trip
(setv born (tag "16 May 1983, Kullimaa" "Familypedia, confirmed by Margus 2026-12-09" "Fact"))
(check "untag returns the raw value" (= (untag born) "16 May 1983, Kullimaa"))
(check "why returns one triple" (= (why born)
  [["Familypedia, confirmed by Margus 2026-12-09" "Fact" ""]]))
(check "plain value has empty provenance" (= (why "hello") []))
(check "confidence-of a Fact is Fact" (= (confidence-of born) "Fact"))

; 2. tagging a tagged value appends, never replaces
(setv born2 (tag born "MEMORY.md, family tree" "Fact" "second source"))
(check "re-tag keeps both sources" (= (len (why born2)) 2))
(check "re-tag keeps the value" (= (untag born2) "16 May 1983, Kullimaa"))

; 3. addition merges provenance AND downgrades confidence (weakest wins)
(setv a (tag 40 "Drive doc, counted" "Fact"))
(setv b (tag 2 "web search, alias guess" "Guess"))
(setv total (+ a b))
(check "tagged addition computes" (= (untag total) 42))
(check "tagged addition merges both chains" (= (len (why total)) 2))
(check "Fact + Guess = Guess" (= (confidence-of total) "Guess"))

; 4. plain + tagged works (radd), provenance survives
(setv total2 (+ 10 a))
(check "plain + tagged computes" (= (untag total2) 50))
(check "plain + tagged keeps provenance" (= (len (why total2)) 1))

; 5. string concatenation merges provenance
(setv s1 (tag "Margus " "chat 2026-12-09" "Fact"))
(setv s2 (tag "Meigo" "Gmail Langfuse" "Likely"))
(setv name (+ s1 s2))
(check "tagged string concat" (= (untag name) "Margus Meigo"))
(check "Fact + Likely = Likely" (= (confidence-of name) "Likely"))

; 6. weakest() ordering
(check "weakest Fact/Likely is Likely" (= (weakest "Fact" "Likely") "Likely"))
(check "weakest Guess/Theory is Theory" (= (weakest "Guess" "Theory") "Theory"))
(check "weakest is symmetric" (= (weakest "Theory" "Fact") "Theory"))

; 7. unknown confidence is refused, loudly
(setv refused False)
(try
  (tag 1 "nowhere" "Certain")
  (except [ValueError] (setv refused True)))
(check "unknown confidence raises ValueError" refused)

; 8. untagged value has no confidence
(check "confidence-of plain value is None" (is (confidence-of 7) None))

(print (.format "\n{0} tests passed, 0 failed." passed))
