# D2 — the LISP function, built for real

L1 (2026-12-11): first-class provenance on values, in Hy 1.3.1
(Lisp on Python). L2 (2026-12-12): `derive` + `audit` on top of it,
22 tests passing, laundering hole demonstrated not hidden.
L3 (2026-12-13): sealed provenance (`sealed.hy`, HMAC hash-chained
entries, Registry capability) + real job (`aliasjob.hy`, public
alias set merged sealed) — laundering now detectable, 18 tests.
L4 (2026-12-13): signed provenance (`signed.hy`, Ed25519) with the
checker in a separate process (`checker.hy`, envelope + pinned
public keyring only, never a seed) — a checker can no longer mint,
24 tests. Pure-Hy Ed25519 in `ed25519.hy`, pinned to RFC 8032
section 7.1 TEST 1/2; textbook affine code, ~0.3s/op, not for
real secrets.
L5 (2026-12-14): context binding — v2 envelopes carry ctx {room,
question, purpose, issued-at, expires-at, nonce, supersedes} in
the seal; entries carry scope-sha256 + own expires-at; checker
takes a policy file (expect room/question, clock, max-ttl) and a
persistent seen/superseded state file. Replay across room/question
and after expiry now fails; replay inside the window fails only
for a checker holding the state — forked state re-opens it,
demonstrated. 33 tests, v1 byte-identical (L1–L4 regression pass).
L6 (2026-12-15): keyring rotation/revocation as signed v2
envelopes (`keyring.hy`) — genesis out of band, old-or-recovery
seals + new key countersigns, seq exactly N+1, revocation
terminal; small-order keys refused admission after demonstrating
the identity-key forgery. 26 tests, L1–L5 regression pass.

## How to run

Hy is installed per-user (`pip install --user hy`). The VM sets
PYTHONNOUSERSITE=1, so prefix every call with PYTHONNOUSERSITE=0.
`hy file.hy` is broken in this VM (Hy 1.3.1 + Python 3.12,
`ValueError: too many values to unpack` in hy_main) — run via stdin:

```
cd d2-lisp
PYTHONNOUSERSITE=0 ~/.local/bin/hy - < test-provenance.hy
```

## Files

- `provenance.hy` — L1 implementation (tag / why / untag)
- `test-provenance.hy` — 18 tests
- `run-2026-12-11-1342.log` — L1 test output (18 passed, 0 failed)
- `derive.hy` — L2: `derive` / `derive*` / `audit` / `load-bearing`
- `test-derive.hy` — 22 tests (one documents the laundering hole)
- `run-2026-12-12-0742.log` — L2 test output (22 passed, 0 failed)
- `sealed.hy` — L3: Registry / SVal / verify / audit-sealed
- `aliasjob.hy` — L3 real job: alias set, Fact/Likely/Guess merged
- `test-sealed.hy` — 18 tests (2 document limits: symmetric key,
  in-process key reading)
- `run-2026-12-13-0142.log` — L3 test output (18 passed, 0 failed)
- `ed25519.hy` — L4 curve: pure-Hy Ed25519, RFC 8032, no dependencies
- `signed.hy` — L4: Issuer / envelope / verify / audit-signed
- `checker.hy` — L4 distrusting checker process (exit 0/3)
- `test-signed.hy` — 24 tests (4 document limits: re-seal by
  omission, lying issuer, replay, keyring substitution)
- `run-2026-12-13-1942.log` — L4 test output (24 passed, 0 failed)
- `test-context.hy` — L5: 33 tests (5 document limits: v1 for a
  checker expecting nothing, fresh seen set, unregistered
  superseded, honest nonce reuse, forked checker state)
- `run-2026-12-14-1342.log` — L5 test output (33 passed, 0 failed,
  plus L1–L4 regression counts)
- `checker_old_2026-12-13.hy` — L4 checker, kept beside the L5
  rewrite per the no-overwrite rule
- `keyring.hy` — L6 (2026-12-15): genesis pinned out of band,
  rotation/revocation as signed v2 envelopes; old-or-recovery
  seals, new key countersigns (TUF both-sides rule), seq exactly
  N+1, revocation terminal, small-order keys refused admission
  (`usable-public-key?`, additive in `ed25519.hy`)
- `test-keyring.hy` — 26 tests (4 document limits: identity-key
  forgery, stolen-key race, fork divergence, backdated
  post-revocation historical acceptance)
- `run-2026-12-15-0742.log` — L6 test output (26 passed, 0 failed,
  plus L1–L5 regression counts)

Run L2 tests the same way: `hy - < test-derive.hy` (with the prefix).

## Next level (L7, D1 proper)

L6 done 2026-12-15 (above): post-genesis key change is now
evidence a checker can verify; genesis distribution itself is
still out of band and unsolved. Remaining, in order:
checker-state/keyring agreement between two checkers (gossip of
last-applied envelope-ids, fork alarm — the fork limit is now
demonstrated for keyrings too); threshold rotation (2-of-3, so
one stolen key cannot win the race); trusted time for
revocation reach-back. Or start D3–D6 L1: D2 has had six
levels, the other tasks none.
