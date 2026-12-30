# TENET (OOO TENET, Kazan) — RBS-100 LTE base station, lab-tested on NTC Protei core
Type: company / telecom billing software + LTE radio-equipment developer
(partners folder: documented interoperability/lab-test partner of NTC
Protei 2020-2021; no SORM/DPI product documented, no ownership link)
Confidence: conf:medium — documented partner link to NTC Protei (direct
SORM maker) in two independent chains (Habr company self-report
2021-04-30 + ComNews catalogue 2021-05-27, both via sorm-data.md
2026-12-17). Not conf:strong/direct: the link is a lab test, not a
deal, ownership or SORM supply; no commercial purchase by either side
is documented. Legal-identity match to INN 1658042795 is Likely only
(see below), which also caps confidence.
Relation: rel:partner
Aliases: OOO TENET · ООО «ТЕНЕТ» · TENET (ТЕНЕТ) · RBS-100 (product)
(also relations/aliases-synonyms.md).
Do NOT merge with any other "Tenet" company on name alone, and do NOT
merge with MTS (field-test host operator) or NTC Protei (core vendor).
First seen: sorm-data.md 2026-12-17 14:00 run (Habr article 555122);
identity completed 2026-12-17 19:00 + 2026-12-18 00:00 runs ·
Last updated: 2026-12-18 01:42 EET

## What it is — short
Kazan software/hardware firm whose main line is own turnkey billing
systems for telecom, housing/utilities, energy and banks, plus custom
software. From end-2016 it built the RBS-100 LTE base station
(FDD MIMO 2x2, Band 3 / 1800 MHz, SDR, Rel.8 architecture to Rel.14).
End-2020: field tests with MTS on the commercial network. Then,
jointly with NTC Protei, successful laboratory testing of the base
station on the mobile core developed by Protei (by Apr 2021).
Certification was planned for end-2021; no certificate, deployment or
successor model was found in the 2026-12-18 exact-name search —
documented silence, not proof it never certified.

## Facts
- Fact — Habr article 555122, published 2021-04-30, read in full
  2026-12-17: company TENET (ТЕНЕТ), RBS-100 project from end-2016,
  specs FDD MIMO 2x2, Band 3 1800 MHz, 2x10 W, IP65, Rel.8,
  architecture to Rel.14; end-2020 TENET+MTS field testing on the
  commercial network (~1 month; Vedomosti 2020-11-29 + ComNews
  2020-12-01 references in the article); then, in the article's
  wording, jointly with NTC Protei they conducted successful testing
  on the core developed by Protei (reference = protei.ru/company).
  Single company self-report for the test itself; no Protei-side
  confirmation found. (sorm-data.md 2026-12-17 14:00 run)
- Fact — Second chain: ComNews "Russian LTE/5G manufacturers" map,
  2021-05-27, read in relevant sections 2026-12-17: Kazan OOO
  "Tenet", radio-equipment developer, had built an LTE base station;
  catalogue card: develops/implements/supports software and hardware,
  main direction own turnkey billing systems (telecom, housing/
  utilities, energy, banks) + custom software. RBS-100 card: Band 3,
  SDR, C++17, Rel.8, x86-64/Linux, Rel.10/14 successor in development;
  status sample after field tests; end-2020 successful MTS commercial
  field tests; laboratory tests jointly with OOO NTC PROTEI;
  modernisation under way; product certification planned end-2021.
  Catalogue/vendor-supplied card text. (sorm-data.md 2026-12-17
  19:00 run)
- Fact — Negative, 2026-12-18: exact RU search for RBS-100 returned
  only the ComNews 2021-05-27 catalogue + noise; no certificate,
  declaration, deployment or successor model found. Documented
  silence, not absence. (sorm-data.md 2026-12-18 00:00 run)

## Likely / Guess / Theory
- Likely — Legal identity: OOO TENET, INN 1658042795,
  OGRN 1021603271920, KPP 165501001, 420111 Kazan, ul. Tazi
  Gizzata 6/31 pom.17, OKVED 62.01 (programming), active; founder
  Zakirov Zarif Galeevich (from 2002-10-01), general director since
  2007-10-10 Zakirov Timur Zarifovich; revenue RUB 9.3M in 2025
  (-3.2%), assets RUB 47.1M at 2025-12-31, no tax arrears at
  2026-11-01, Roskomnadzor personal-data operator. Aggregator card
  (readyratios, from EGRUL/GIR BO), single chain, not EGRUL primary.
  Kazan + programming + billing profile match the RBS-100 firm, but a
  second independent INN-to-RBS-100 link is still missing, so the
  match stays Likely and the founder/GD names are conditional on it.
  If the match holds, the GD at the time of the 2020-2021 tests was
  Zakirov Timur Zarifovich (deal-time management, conditional).
  (sorm-data.md 2026-12-18 00:00 run)
- Likely — The Protei core tested against was the PROTEI EPC family
  (MME, SGW, PDN-GW/GGSN, SGSN, optional HLR/HSS + PCRF, 5G NSA;
  vendor packet-core page crawled 2026-12-17). Neither Habr nor
  ComNews names EPC, so this is inference, not proven.
  (sorm-data.md 2026-12-17 19:00 run)
- Theory / Logic (not fact) — A billing-software firm building an SDR
  base station and testing it on an established vendor's core is the
  small-firm RAN + established core pairing of the domestic
  import-substitution ecosystem; a core vendor whose core runs a
  third-party base station sits deeper in an operator network than an
  LI-tap vendor alone (core + SORM/DPI + roaming/MCPTT = full-stack
  position). No evidence TENET or MTS bought the Protei core
  commercially, and no evidence of LI/SORM function in RBS-100.
  (sorm-data.md 2026-12-17 14:00 + 19:00 runs)

## Relations
- [NTC Protei](../direct/ntc-protei.md) — rel:partner, joint
  laboratory interoperability testing of RBS-100 on Protei-developed
  mobile core, by 2021-04-30 (Habr + ComNews, two chains). No
  ownership, deal or SORM-supply link documented.
- MTS (no file yet) — field-test host: RBS-100 tested on MTS
  commercial network end-2020. Operator context only; do not profile
  MTS workers from this. Note: MTS also appears as channel operator
  in the separate Oct 2026 Sakha pLTE entry (sorm-data.md
  2026-12-18 00:00, corrected) — different event, do not merge the
  two MTS links into one deal.

## Deals / events
- End-2020 — RBS-100 field tests with MTS on commercial network.
- By 2021-04-30 — Joint lab tests with NTC Protei on Protei core,
  reported successful (company self-report).
- Planned end-2021 — RBS-100 product certification; outcome not
  found as of 2026-12-18 search.

## Hardware / tech
- RBS-100: LTE base station, FDD MIMO 2x2, Band 3 (1800 MHz),
  2x10 W, IP65, SDR, C++17, x86-64/Linux, Rel.8, architecture to
  Rel.14; Rel.10/14 successor in development in 2021. Adjacent tech
  to the SORM circle (radio layer), not intercept tech itself.

## Sources (country/language)
- RU/ru | Habr article 555122, TENET RBS-100 + Protei core test |
  https://habr.com/ru/articles/555122/ | relv:high kind:hardware
- RU/ru | ComNews Russian LTE/5G manufacturers catalogue 2021-05-27 |
  https://www.comnews.ru/content/214554/2021-05-27/2021-w21/rossiyskie-proizvoditeli-i-razrabotchiki-resheniy-lte-i-5g
  | relv:high kind:hardware
- RU/en | readyratios OOO TENET card (INN 1658042795) |
  https://www.readyratios.com/profile/1021603271920_ooo-tenet |
  relv:medium kind:registry
- Parent finds: ../../sorm-data.md 2026-12-17 14:00, 19:00 and
  2026-12-18 00:00 runs (extraction source for this file).

## Originals / copies
- None recorded; no original/copy held, storage manifest unchanged.

## Open questions
- Second independent link INN 1658042795 <-> RBS-100 (EGRUL primary,
  MinTsifry certificate registry, TENET own site/tender record).
- RBS-100 certification outcome and any deployment/sale after 2021.
- Habr article author name (not in extracted text).
- Protei-side confirmation of the joint test; which core product
  exactly (EPC Likely, unproven).
- Any post-2021 TENET-Protei contact (search-negative so far, not
  absence).

## Tags
conf:medium rel:partner
---
Footer: Protei/SORM entity file, private, v1.1 template. Full.
Created/updated: 2026-12-18 01:42 EET, sorm-entity-extractor-6h —
new full file (no stub existed; from sorm-data 2026-12-17 14:00 +
19:00 and 2026-12-18 00:00 runs); no new side-docs since
2026-12-13 07:44 review.
