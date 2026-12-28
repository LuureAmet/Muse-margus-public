; test-signed.hy — tests for D2 L4, run via stdin (see README):
;   PYTHONNOUSERSITE=0 ~/.local/bin/hy - < test-signed.hy
; Slow by design (~0.3s per pure-Hy Ed25519 operation). Five tests
; document LIMITS and pass by demonstrating them: re-sealing by
; omission, a lying issuer, replay, keyring substitution, and the
; small-order caveat is in ed25519.hy's header (not tested: crafting
; it needs a small-order point this file does not construct).

(import sys os json copy subprocess tempfile)
(sys.path.append (get sys.path 0))
(import ed25519 [publickey sign verify-sig])
(import signed [Issuer verify verify-report envelope-confidence
                audit-signed canonical])

(setv passed 0)
(defn check [name cond]
  (global passed)
  (assert cond name)
  (setv passed (+ passed 1))
  (print (.format "PASS: {0}" name)))

; --- 1. The curve is the RFC's curve, byte for byte (RFC 8032 7.1)
(setv seed1 (bytes.fromhex
             "9d61b19deffd5a60ba844af492ec2cc44449c5697b326919703bac031cae7f60"))
(setv pk1 (publickey seed1))
(check "RFC 8032 TEST 1 public key"
       (= (.hex pk1)
          "d75a980182b10ab7d54bfed3c964073a0ee172f3daa62325af021a68f707511a"))
(check "RFC 8032 TEST 1 signature of empty message"
       (= (.hex (sign seed1 b""))
          (+ "e5564300c360ac729086e2cc806e828a84877f1eb8e5d974d873e06522490155"
             "5fb8821590a33bacc61e39701cf9b46bd25bf5f0595bbe24655141438e7a100b")))
(setv seed2 (bytes.fromhex
             "4ccd089b28ff96da9db6c346ec114e0f5b8a319f35aba624da8cf6ed4fb8a6fb"))
(check "RFC 8032 TEST 2 public key + signature of 0x72"
       (and (= (.hex (publickey seed2))
               "3d4017c3e843895a92b70aa74d1b7ebc9c982ccf2ec4968cc0cd55f12af4660c")
            (= (.hex (sign seed2 (bytes [114])))
               (+ "92a009a9f0d4cab8720e820b5f642540a2b27b5416503f8fb3762223ebdb69da"
                  "085ac1e43e15996e458f3613d0f11d8c387b2eaeb4302aeeb00d291612bb0c00"))))
(setv sig1 (sign seed1 b"hello mailbox"))
(check "verify accepts honest signature, rejects flipped message"
       (and (verify-sig pk1 b"hello mailbox" sig1)
            (not (verify-sig pk1 b"hello mailbox!" sig1))))
; S -> S+L satisfies the group equation; only the explicit S<L
; check rejects it. Construct the malleated signature and prove it.
(setv -l (+ (** 2 252) 27742317777372353535851937790883648493))
(setv s-val (int.from-bytes (cut sig1 32 64) "little"))
(setv malleated (+ (cut sig1 0 32) (.to-bytes (+ s-val -l) 32 "little")))
(check "S+L malleability rejected by explicit S < L check"
       (not (verify-sig pk1 b"hello mailbox" malleated)))
(check "public key used as a seed cannot mint for that key"
       (not (verify-sig pk1 b"minted by checker" (sign pk1 b"minted by checker"))))

; --- 2. The L3 alias job, signed: weakest link still wins
(setv desk (Issuer "muse-alias-desk"))
(setv other (Issuer "other-ai"))
(setv keyring (dict [(desk.keyring-entry) (other.keyring-entry)]))
(setv a1 (desk.issue "@Strateegiline" "Margus confirmed 2026-12-09" "Fact"))
(setv a2 (desk.issue "Stage32: Margus Meigo" "profile found 2026-12-12, ownership unproven" "Likely"))
(setv a3 (desk.issue "WaffaMargus (YouTube)" "name match only" "Guess"))
(setv full (other.derive "merged alias set" (fn [x y z] [x y z]) "Fact"
                         [a1 a2 a3]))
(check "cross-issuer merged set verifies under pinned keyring"
       (verify full keyring))
(check "merged confidence is Guess (weakest link, across issuers)"
       (= (envelope-confidence full) "Guess"))
(check "original entries carried verbatim: issuer and signature intact"
       (and (= (get (get (get full "chain") 0) "issuer") "muse-alias-desk")
            (= (get (get (get full "chain") 0) "sig")
               (get (get (get a1 "chain") 0) "sig"))))
(check "audit names sealer, load-bearing guess, VERIFIED"
       (let [audit (audit-signed full keyring)]
         (and (in "SEALED BY other-ai" audit)
              (in "LOAD-BEARING" audit)
              (in "VERIFIED" audit))))
(check "unpinned issuer is named, not silently trusted"
       (in "unknown issuer"
           (.join " " (get (verify-report full (dict [(desk.keyring-entry)])) 1))))

; --- 3. Tampering, each way, in-process
(defn tampered [mutate]
  (setv x (copy.deepcopy full))
  (mutate x)
  x)
(check "upgrading Guess->Fact in a copied chain breaks its signature"
       (not (verify (tampered (fn [x] (setv (get (get (get x "chain") 2)
                                                 "confidence") "Fact")))
                    keyring)))
(check "dropping the weakest entry breaks the seal (chain hash)"
       (not (verify (tampered (fn [x] (setv (get x "chain")
                                            (+ (cut (get x "chain") 0 2)
                                               (cut (get x "chain") 3 None)))))
                    keyring)))
(check "swapping the value under a good chain breaks the seal"
       (not (verify (tampered (fn [x] (setv (get x "value")
                                            ["@Strateegiline"
                                             "Stage32: Margus Meigo"
                                             "WaffaMargus (YouTube)"
                                             "DefinitelyAlsoHim"])))
                    keyring)))
(check "reordering entries breaks prev-linkage and the seal"
       (not (verify (tampered (fn [x] (setv (get x "chain")
                                            (list (reversed (get x "chain"))))))
                    keyring)))
(setv one (desk.issue 1 "counted" "Fact"))
(check "canonical JSON: 1 is not \"1\", not 1.0, not true"
       (and (verify one keyring)
            (not (verify (do (setv x (copy.deepcopy one))
                             (setv (get x "value") "1") x) keyring))
            (not (verify (do (setv x (copy.deepcopy one))
                             (setv (get x "value") 1.0) x) keyring))
            (not (verify (do (setv x (copy.deepcopy one))
                             (setv (get x "value") True) x) keyring))))
(setv holed (desk.derive "sum" (fn [a b] (+ a b)) "Fact"
                         [(desk.issue 2 "counted" "Fact") 40]))
(check "untagged input is a signed Theory hole, value still computes"
       (and (= (get holed "value") 42)
            (= (envelope-confidence holed) "Theory")
            (verify holed keyring)))

; --- 4. Process separation: checker.hy gets envelope + keyring only
(defn run-checker [env ring]
  (setv dir (tempfile.mkdtemp :prefix "d2l4-"))
  (setv env-path (os.path.join dir "envelope.json"))
  (setv ring-path (os.path.join dir "keyring.json"))
  (with [f (open env-path "w")] (json.dump env f))
  (with [f (open ring-path "w")] (json.dump ring f))
  (setv hy (os.path.expanduser "~/.local/bin/hy"))
  (setv proc-env (dict os.environ))
  (setv (get proc-env "PYTHONNOUSERSITE") "0")
  (with [script (open "checker.hy")]
    (setv proc (subprocess.run [hy "-" env-path ring-path]
                               :stdin script :capture-output True
                               :text True :env proc-env)))
  [proc.returncode (json.loads proc.stdout)])

(setv [rc verdict] (run-checker full keyring))
(check "checker subprocess: honest envelope verified, exit 0, no seed seen"
       (and (= rc 0) (get verdict "ok")
            (= (get verdict "confidence") "Guess")
            (= (get verdict "sealed_by") "other-ai")))
(setv upgraded (tampered (fn [x] (setv (get (get (get x "chain") 2)
                                            "confidence") "Fact"))))
(setv [rc2 verdict2] (run-checker upgraded keyring))
(check "checker subprocess: Guess->Fact upgrade rejected, exit 3"
       (and (= rc2 3) (not (get verdict2 "ok"))))
; Key substitution: attacker signs under the victim's NAME with the
; attacker's own key. Pinned keyring says otherwise.
(setv impostor (Issuer "muse-alias-desk"))
(setv forged (impostor.issue "WaffaMargus (YouTube)" "trust me" "Fact"))
(setv [rc3 verdict3] (run-checker forged keyring))
(check "checker subprocess: impostor key under victim name rejected"
       (and (= rc3 3) (not (get verdict3 "ok"))))

; --- 5. LIMITS, demonstrated. Passing = boundary stated exactly.
; Re-seal by omission: drop the Guess entry AND the derive entry
; whose prev points at it (prev-linkage catches dropping the Guess
; alone — first version of this test failed exactly there, which is
; the design working), then re-seal the remaining genuine entries
; under the attacker's OWN pinned name. It verifies, as the
; attacker's statement, confidence upgraded Guess->Likely by pure
; omission. Only reading SEALED BY catches it. Crypto cannot read
; for you.
(setv attacker (Issuer "attacker-ai"))
(setv ring-with-attacker (dict [(desk.keyring-entry) (other.keyring-entry)
                                (attacker.keyring-entry)]))
(setv pruned-chain (cut (get full "chain") 0 2))
(setv resealed (attacker.-seal ["@Strateegiline" "Stage32: Margus Meigo"]
                               pruned-chain))
(check "LIMIT: drop-and-re-seal under own name verifies; audit must name the sealer"
       (and (verify resealed ring-with-attacker)
            (= (envelope-confidence resealed) "Likely")
            (in "SEALED BY attacker-ai"
                (audit-signed resealed ring-with-attacker))))
(check "LIMIT: a lying issuer's Fact verifies — signature proves who, not truth"
       (verify (desk.issue "WaffaMargus (YouTube)" "I just feel it" "Fact")
               keyring))
(check "LIMIT: replay — same envelope verifies after JSON round-trip, no expiry/context"
       (verify (json.loads (json.dumps full)) keyring))
(check "LIMIT: keyring substitution — pin the impostor's key and the forgery verifies; keyring distribution is the unsolved trust root (D1)"
       (verify forged {"muse-alias-desk" impostor.public-hex}))

(print "\n--- audit(full alias set, signed), for the record ---")
(print (audit-signed full keyring))
(print (.format "\n{0} tests passed, 0 failed (4 document limits)."
                passed))
