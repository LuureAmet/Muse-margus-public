# VoiceGrid (STC / SpeechPro) — speaker search sold for lawful-intercept streams
Type: hardware/software tech — voice-biometric speaker identification
(hardware-tech folder, first file in folder; adjacent/similar tech to
SORM: it searches intercepted audio, it is not itself the intercept
tap or SORM mediation)
Confidence: conf:similar — same kind of adjacent surveillance tech,
documented lawful-intercept use case in vendor's own 2011 leaflet,
but NO proven Protei/Citadel link. EN search 2026-12-18 found no
Protei/Citadel voice-biometrics product (search-negative, RU angle
unsearched, not absence).
Relation: rel:similar-tech
Aliases: VoiceGrid Stream/X · VoiceGrid Nation · SpeechPro speaker
recognition SDK (also relations/aliases-synonyms.md).
Vendor: Speech Technology Center (STC, ЦРТ/TSRT, SpeechPro) — do NOT
merge with STC Protei / NTC Protei (ООО «НТЦ Протей», INN 7825483961):
different companies, the shared "STC" abbreviation is a namesake trap
already fenced in ../direct/ntc-protei.md and
../direct/protey-spetstekhnika.md. Do NOT merge VoiceGrid with AVIS
(current STC voice-search line in sorm-strengthening.md) — lineage
VoiceGrid -> AVIS is Likely, primary proof still open.
First seen: sorm-data.md 2026-12-18 07:00 run (WikiLeaks Spy Files
2011 leaflet, new to file, grep was 0 before that run) ·
Last updated: 2026-12-18 07:42 EET

## What it does — plain language
ET: VoiceGrid on kõnetuvastuse otsing: pealtkuulatud helivoog
võrreldakse jälgitavate häälte nimekirjaga ja süsteem ütleb, kas
nimekirjas olev hääl esineb salvestuses, ilma et inimene kõike
kuulama peaks. Kaks kõnelejat eraldatakse automaatselt, nii et ka
mitte-sihtmärk vestluspartner muutub võrreldavaks.
EN: Speaker-identification search over intercepted audio: incoming
recordings are matched against a watchlist of enrolled target
voices, near-real-time, text- and language-independent, so an
operator finds "conversations of interest" by voice instead of by
number. Selector logic inverts: voice-first across all intercepted
audio, not number-first.

## Facts
- Fact — Vendor leaflet (STC/SpeechPro, WikiLeaks Spy Files 2011,
  extract read 2026-12-18): application "ideal for the lawful
  interception of audio communications to quickly identify suspect
  voices and subsequently isolate the conversations of interest".
  Standard config: up to 10,000 incoming recordings/day against a
  watchlist of up to 100 target voice records, N:N matching,
  monitoring / speaker surveillance in near-real-time, automatic
  2-speaker dialogue separation, text- and language-independent,
  all channels (CDMA/GSM/landline/microphone). Fact for the leaflet
  text as a vendor statement. (sorm-data.md 2026-12-18 07:00 run)
- Fact — VoiceGrid Nation figures in 2012 reporting (vendor key
  figures, not independent test): 3 s minimum speech, search 10,000
  samples in 5 s, up to 2,000,000 stored samples, 100 simultaneous
  searches, claimed 90% match-to-identification accuracy within
  15 s. Accuracy/scale = vendor claim, no stated test condition.
- Fact — SDK figures (2011): >3,000 voice-model comparisons/sec/core,
  100,000 voiceprints in 2 GB RAM. Watchlist search is
  computationally cheap; the scarce input is enrolled samples, not
  compute. (SpeechTechMag SDK release, via sorm-data.md 2026-12-18)
- Fact — Passive enrolment sources named by vendor (2011 whitepaper
  text as reported 2012): voicemail, recordings from commercial
  service providers (banks, cell-phone and cable companies), 911
  calls, suspect interviews, court recordings. Booking-environment
  enrolment pilot committed by a US state justice agency (2011
  whitepaper). Mexico Federal Police nationwide system >600,000
  voice records, >250 agencies (2012, SpeechTechMag, filed
  2026-12-15). Fact for whitepaper/reporting text; deployment
  details not independently verified here.
- Fact — Limits, primary: NIST SP 800-63B-4 (final Jul 2025), text
  extract read 2026-12-18: "Biometric comparison based on voice
  SHALL NOT be used" (authentication context, US federal digital
  identity); voice excluded entirely, rationale in secondaries
  quoting it: biometric characteristics are not secrets, obtainable
  online/without consent, replayable/synthesizable.
- Reported — FinCEN FIN-2024-Alert004 (2024-11-13) deepfake-media
  SAR increase and FBI PSA I-051525-PSA (2025-05-15) AI voice
  impersonation of officials, cited consistently by two
  secondaries; alert texts themselves not read in the 07:00 run.
- Reported — Short-duration degradation: NIST SRE tradition, 10s-10s
  condition EER >8% in IBM SRE2010 analysis (secondary summary) vs
  0.59% telephone-telephone full-length. Accuracy is a function of
  duration/channel; vendor 90% figures carry no stated condition.

## Likely / Guess / Theory
- Likely — AVIS is the successor/current STC line for the same
  function (sorm-strengthening.md: STC Inkin 2025-09-12 —
  interception/mic/seized-device audio in, AVIS biometric search +
  18-language ASR + code-word search, expert confirmation
  required). Direct VoiceGrid -> AVIS lineage primary source still
  open; do not merge the product names.
- Theory / Logic (not fact) — The intercept-to-identity chain was a
  marketed product by 2011, not a later AI addition: SORM-class
  interception delivers streams, VoiceGrid-class search answers
  "is a watchlisted voice in this stream" without a human
  listening, and 2-speaker separation extracts the non-target party
  too. Enrolment is the real infrastructure: samples collected for
  authentication/fraud purposes are technically reusable for
  watchlist search — purpose separation is policy, not physics.
  No document found showing bank/EBS samples used for interception
  watchlists. Two distinct modes, do not merge: small-list stream
  surveillance (100 targets, cheap, real-time) vs large-base
  forensic identification (2M samples, batch) — different
  oversight questions. Voice match weakens as
  evidence/authentication (NIST exclusion, synthesis) while
  remaining an investigative lead requiring expert confirmation.
  (sorm-data.md 2026-12-18 07:00 run)

## Hardware / software / standards
- Software system + SDK, channel-agnostic audio input
  (CDMA/GSM/landline/microphone). No dedicated hardware box named
  in sources read; compute figures above (comparisons/sec/core,
  voiceprints in RAM) are the only sizing data. No standard
  (ETSI/3GPP LI handover etc.) named in the leaflet extract read —
  do not assume a SORM/ETSI interface without a document.

## Where implemented, since when
- Marketed by 2011 (Spy Files leaflet, SDK release). Reported
  deployments: Mexico Federal Police nationwide (>600k records,
  2012); US state justice agency booking-enrolment pilot (2011
  whitepaper). Already-implemented note: 2011-2012 installations
  predate current sanctions; sanctions do not un-implement
  installed tech. Current (2026) installed base, product name and
  customers not established in sources read.

## Relations
- Speech Technology Center (STC/ЦРТ, SpeechPro; no entity file yet,
  personal-circle company file exists outside this base at
  ../../../entities/companies/speech-technology-center.md — link,
  do not copy/merge) — vendor of VoiceGrid. NOT STC Protei.
- AVIS (no file yet) — Likely successor line, lineage unproven
  primary; see sorm-strengthening.md voice entries 2026-12-15.
- NTC Protei / Citadel — NO link found; EN cluster search
  2026-12-18 negative for a voice product, RU angle unsearched.
  Relation is similar/adjacent tech only.

## Sources (country/language)
- en | WikiLeaks Spy Files 2011, STC VoiceGrid leaflet |
  https://wikileaks.org/spyfiles/document/speech-technology-center/SPEECHTECHNOLOGY-2011-VoicX-en/
  | relv:high kind:hardware
- en | Computerworld 2012, law-enforcement voice identification /
  whitepaper + key figures |
  https://www.computerworld.com/article/1494031/law-enforcement-to-identify-store-millions-of-voices-via-russian-biometric-software.html
  | relv:high kind:news
- en | SpeechTechMag, SpeechPro speaker-recognition SDK release |
  https://www.speechtechmag.com/Articles/News/Speech-Technology-News/SpeechPro-Releases-Speaker-Recognition-SDK-for-ID-Applications-77073.aspx
  | relv:medium kind:hardware
- en | NIST SP 800-63B-4 (Jul 2025), voice biometric exclusion |
  https://pages.nist.gov/800-63-4/sp800-63b/authenticators/
  | relv:high kind:paper
- Parent finds: ../../sorm-data.md 2026-12-18 07:00 run (extraction
  source); voice layer 2026-12-15 19:00/20:00 runs;
  ../../sorm-strengthening.md AVIS/Inkin entries.

## Originals / copies
- None recorded; no original/copy held, storage manifest unchanged.

## Open questions
- VoiceGrid -> AVIS lineage primary (speechpro.com current product
  names vs 2011 leaflet names).
- RU angle: Protei/Citadel voice-biometrics product (EN negative
  only so far).
- FinCEN/FBI alert primary texts; NIST SRE24 results primary.
- Any documented SORM/ETSI interface or named operator deployment
  of VoiceGrid itself (vs Mexico/US law-enforcement reporting).
- Weekly recheck 2026-12-24 (per sorm-data.md 07:00 run).

## Tags
conf:similar rel:similar-tech
---
Footer: Protei/SORM entity file, private, v1.1 template. Full.
Created/updated: 2026-12-18 07:42 EET, sorm-entity-extractor-6h —
new full file, first in entities/hardware-tech/ (no stub existed;
from sorm-data 2026-12-18 07:00 run); no new side-docs since
2026-12-13 07:44 review.
