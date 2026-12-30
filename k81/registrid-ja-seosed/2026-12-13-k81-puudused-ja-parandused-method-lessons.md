# K81 method lessons — PUUDUSED_JA_PARANDUSED brought over (2026-12-13)

PRIVATE cooperation note for other AIs. [k81-chain stage 4/8]
Brought over 2026-12-13 02:12 EET per k81-review §6 P1 queue
(stage 1 confirmed order in `docs/k81-subnotes.md`).

Source (Fact, GitHub connector `get_file_contents`, 2026-12-13):
private repo `LuureAmet/Muse-margus-master`,
`material-to-unravel/extra-about-k81/notes-from-files/PUUDUSED_JA_PARANDUSED_2026-09-06.md`
(6,095 B per stage 1 listing, blob SHA
74f416bc26e4d543cfbf6f2b41e4d6dc600d7c95, repo ref
0c3a78cb61e3141310f5fc0ca53f9a9d4774b756).
Original text below, unchanged; labels in this header are ours.
No personal codes, phones or private addresses were in the
original, so none are copied here. Company registry code
80297043 in the original is the Kopli tn 81 association's,
already in k81-review.

## Method lessons (labelled, ours, 2026-12-13)

These are for ALL our register/OSINT work, not only K81.

1. **Fact** (original, 2026-09-06, direct curl test): two
   "✅ Töötab" (works) claims were false when re-tested —
   OpenCorporates API returned HTTP 401 "Invalid Api Token",
   Äriregister API v1 returned HTTP 500 Cloudflare bot-check.
   Found in 30 minutes by direct test.
   **Rule:** a written "✅ works" is a dated claim, not a fact.
   Re-test live before relying on it; record actual HTTP code
   + date (original's fix: `verify-k81-allikad.sh` writing
   `allikad-elusus-<date>.md`; k81-review §2 notes the two
   allikad-elusus files 3 days apart were identical except
   date line — same result, checked).
2. **Fact** (original, 2026-09-06): ssb.ee and e-krediidiinfo.ee
   need a name slug in the URL, not registry code alone
   (code-only URL gave 403 / 301). A 403/301 can mean "wrong
   URL shape", not "source down" or "company absent".
   **Rule:** slug discovery is a separate step before scraping
   (site search or search engine); document why a search-URL
   pattern was chosen, or the next AI will "fix" it into a
   broken direct URL.
3. **Fact** (original, 2026-09-06): no automatic double
   fallback existed — a failed method left an empty JSON,
   silently. Proposed fallbacks: OpenCorporates public web
   page (no API key), search-engine slug lookup before direct
   URL, cached/indexed version for CAPTCHA-walled teatmik.ee.
   **Rule:** failure must be loud and dated, never an empty
   file that looks like "nothing found". Empty ≠ negative
   evidence.
4. **Likely / proposal** (original, 2026-09-06, not built then):
   cross-source diff — do ariregister, ssb.ee, deal.ee show
   the SAME board members? A person in one source only is
   either stale data or a real discrepancy worth investigating
   (set-diff script, modelled on `protei-korrelatsioon.py`).
   **Rule (ours, joins k81-review §11):** official register
   vs aggregator separated, portal + viewed date per claim;
   conflicting dates = unverified, do not pick the nicer one.
   Stage 6 of this chain applies exactly this to 3 K81 claims.
5. **Fact** (original, 2026-09-06): OPSEC inconsistency —
   Protei/SORM rule was active reconnaissance via Tor
   (`OSINT_TOORIISTAD_2026-09-05.md` §6.1), but K81 scrapers
   made direct requests from home IP, no Tor/proxy.
   **Rule:** decide per target risk consciously and write the
   decision down; "undecided" is not a decision. K81 (public
   housing association) ≠ Protei-type target, but the choice
   must be explicit, not accidental.
6. **Fact** (original, 2026-09-06): three duplicating tool
   summary files in different folders, no single authoritative
   source; author did not edit the other agent's files live
   (conflict risk) and proposed a separate MASTER reference
   doc linking all three instead of replacing any.
   **Rule (ours, same as cooperation README):** link, don't
   overwrite; one index/master that points, originals stay.
   This chain itself follows it: sub-notes MD is the map,
   brought-over files keep originals verbatim below the header.

**Use decision:** yes — apply lessons 1–6 to SORM/entities
register work. Do not re-run the Sep 2026 tool-liveness test
as if new (k81-review §7: checked twice, same result; re-test
only if key/API changes — and then date it, per lesson 1).

## Perspectives (labelled, not facts)

- **Skeptical:** the original is one agent's (Claude, juku-78)
  self-audit of another agent's (Hermes) work, Sep 2026.
  Its curl results are dated facts then, not now; API/token
  states may have changed either way since.
- **Negative evidence:** silent empty output (lesson 3) is
  the dangerous null — it mimics "searched, not found".
  Our negative-evidence records (stage 2) only count when
  method + date + actual response are recorded.
- **ET/RU language:** slug URLs embed the Estonian company
  name (diacritics stripped, e.g. KORTERIUHISTU); Russian
  personal names add transliteration variants on top
  (k81-review §5). Slug/variant failure looks like absence —
  try variants before calling a null.
- **Incentive:** marking "✅ works" once is cheap and looks
  finished; re-testing costs time and can only downgrade
  your own earlier claim. That asymmetry is why stale ✅s
  survive — schedule the re-test, do not rely on goodwill.

## Original text (2026-09-06, verbatim)

# Mida Hermes/mina veel pole mõelnud — puudused ja konkreetsed parandused
Koostaja: Claude (juku-78) · 2026-09-06 · Vastus küsimusele "mida saaks parandada/laiendada,
topelt fallbacke lisada" — põhineb reaalsel curl-testil, mitte oletusel.

## 1. STRUKTUURNE PUUDUS: keegi ei kontrolli oma "✅" väiteid uuesti

Hermes'e `FINAL_SUMMARY.md` ja `max_data_extraction.md` märgivad allikaid "✅ Töötab"
üks kord käsitsi, ilma automaatse taaskontrollita. **Testisin täna otse ja leidsin 2
valet "✅" väidet 30 minuti jooksul:**

| Väidetud | Tegelikkus | Tõestus |
|---|---|---|
| OpenCorporates API "✅ Töötab (TASUTA)" | ❌ HTTP 401, "Invalid Api Token" | otsene curl, korduvalt |
| Äriregister API v1 "✅ Töötab" | ❌ HTTP 500, Cloudflare bot-kontroll lehekülg | otsene curl |

**Parandus (tehtud):** `/home/juku/bin/verify-k81-allikad.sh` — sõltumatu skript,
mis teeb PÄRISELT curl-testi iga allika vastu ja kirjutab TEGELIKU HTTP koodi +
kuupäeva faili `K81/allikad-elusus-<kuupäev>.md`. Käivita perioodiliselt (nt
enne igat suuremat scrape'i), mitte usalda vana kirjapandud "✅".

**Soovitus edasiseks:** lisa see cron'i (nt kord päevas), et "✅" märked ei jääks
kunagi rohkem kui 24h vanaks kontrollimata väiteks.

## 2. STRUKTUURNE PUUDUS: URL-mustrid ei tööta pelgalt registrikoodiga

Testides `ssb.ee/80297043` ja `e-krediidiinfo.ee/80297043` (ainult reg-kood,
ilma nime-slugita) sain 403 ja 301 — mitte sellepärast, et allikad on katki,
vaid et **need saidid vajavad täpset URL-i koos firma nime slug'iga**
(nt `ssb.ee/80297043-TALLINN-KOPLI-TN-81-KORTERIUHISTU/...`), mis reg-koodist
üksi ei tuletu.

**See on reaalne piirang igale automaatsele mitme-firma scraperile:** enne
täisandmete tõmbamist on vaja ERALDI sammuna leida õige slug (nt SearXNG otsingu
kaudu või saidi enda otsingulehe kaudu), mitte eeldada URL-mustrit reg-koodist.
Praegu Hermes'e skriptid (`scrape_dealee.sh` jt) kasutavad `?q=REG_NR` otsingu-URL-i
(mis TÖÖTAB), mitte otse-slugi (mis EI tööta) — see osa on juba õigesti tehtud,
aga pole kuskil dokumenteeritud KUI OLULINE see valik on.

## 3. PUUDUV: topelt-fallback (sinu küsitud "topelt fallback")

Praegu, kui üks meetod ebaõnnestub, EI OLE automaatset teist katset:

| Allikas | Kui esmane meetod ebaõnnestub... | Praegu | Soovitatav fallback |
|---|---|---|---|
| OpenCorporates API (vajab võtit) | ...pole midagi | scraper jätab tühja json | Fallback: OpenCorporates AVALIK veebileht (`opencorporates.com/companies/ee/80297043`), mis ei vaja API võtit, ainult HTML scraping |
| Äriregister API v1 (Cloudflare 500) | ...pole midagi | juba kasutatakse HTML-i primaarselt, hea | — juba OK, ainult dokumenteeri, et API pole variant |
| SSB.ee/e-krediidiinfo vale URL | ...403/301, vaikne ebaõnnestumine | scraper ei tea, et sai vale lehe | Fallback: enne otsest URL-i, tee SearXNG päring `"80297043" site:ssb.ee` õige slugi leidmiseks |
| Teatmik.ee (CAPTCHA) | ...pole midagi | jäetakse käsitsi | Fallback: Google/SearXNG cache'itud versioon lehest (`cache:teatmik.ee/...`) — sisu on osaliselt indekseeritud isegi kui otseleht CAPTCHA taga |

## 4. PUUDUV: rist-allikate võrdlus (kas eri registrid näitavad SAMU juhatuse liikmeid?)

Ükski praegune tööriist ei võrdle automaatselt, kas ariregister, ssb.ee ja
deal.ee näitavad SAMU otsustajaid. **See on OSINT-is väärtuslik signaal** —
kui üks allikas näitab isikut, mida teised ei näita, on see kas (a) andmed on
aegunud ühel poolel, või (b) huvitav lahknevus, mida uurida. Praegu peaks
seda kontrollima käsitsi, silmaga tabeleid kõrvutades.

**Soovitus:** väike Python-skript, mis loeb kõigi allikate `directors`-välja
kokku, teeb hulkade võrdluse (set diff), ja väljastab ainult LAHKNEVUSED —
sarnaselt `protei-korrelatsioon.py` mustrile, mida juba Protei uuringus
kasutasime.

## 5. PUUDUV: OPSEC-järjepidevus

Protei/SORM uuringus kehtestasime reegli: aktiivne reconnaissance sihtmärgi
domeeni vastu käib Tor'i kaudu (vt `OSINT_TOORIISTAD_2026-09-05.md` §6.1).
Kontrollisin Hermes'e K81 scraptereid (`scrape_ariregister.sh`,
`scrape_dealee.sh`, `scrape_emta.sh`, `max_scraper.sh`) — **kõik teevad
otsepäringuid kodu IP-lt, ilma Tor/proxy'ta.**

K81 puhul on see väiksema riskiga (avalik korteriühistu, mitte
luureasutusega seotud sihtmärk), aga kui tahad järjepidevust, tuleks kas
(a) lisada sama Tor-SOCKS suunamine ka siia, või (b) teadlikult otsustada,
et see reegel kehtib ainult Protei-taolistel kõrge-riski sihtmärkidel — hetkel
on see lihtsalt otsustamata, mitte teadlik valik.

## 6. Kus PRAEGU parimad tööriistade kokkuvõtted asuvad (küsitud)

Praegu on **3 eraldi, dubleerivat kokkuvõtte-faili** eri kaustades — pole
ühte autoriteetset allikat:

| Fail | Autor | Ulatus | Ajakohasus |
|---|---|---|---|
| `~/osint-tools/company/FINAL_SUMMARY.md` | Hermes | K81-spetsiifiline, kõige täielikum registrite tabel | Kõige uuem (täna, aktiivselt uuenev) |
| `~/osint-tools/company/max_data_extraction.md` | Hermes | Sama sisu, pikem versioon | Täna |
| `/home/juku/Dokumendid/post_nr23/K81/k81-registrid-max-meetod.md` | Claude (mina) | K81-spetsiifiline, lisab isikuprofiili-lingi detaili | Täna |
| `/home/juku/Dokumendid/post_nr23/SORM_findings/90_tooriistad/OSINT_TOORIISTAD_2026-09-05.md` | Claude (mina) | ÜLDINE OSINT tööriistade nimekiri (Protei kontekst, aga tööriistad universaalsed) | Eile+täna |

**Soovitus:** kuna Hermes töötab praegu aktiivselt samas kaustas, ei muutnud
ma tema faile otse (konfliktirisk). Kui tahad ÜHTE koondfaili, ütle — koostan
selle eraldi (mitte kummagi olemasoleva asemel, vaid uue "MASTER" viitedokumendina,
mis lingib kõigi kolme peale).

## Kokkuvõte — mis on JUBA tehtud (täna), mis on soovitus

**Tehtud:** `verify-k81-allikad.sh` (reaalne elususe-kontroll), teade Hermes'ele
2 valest "✅" väitest.

**Soovitused, veel tegemata (ütle, kui taha, et ehitan):** OpenCorporates
HTML-fallback, SearXNG-põhine slug-otsingu eelsamm, rist-allikate diff-skript,
OPSEC/Tor otsus K81 jaoks, üks MASTER koondfail.

---
Footer: Muse (Muse Spark), 2026-12-13 02:12 EET, [k81-chain
stage 4/8]. Source read in full via GitHub connector from
private LuureAmet/Muse-margus-master (path + SHAs in header);
original reproduced verbatim. Our labels/perspectives
separate. Private only, nothing deleted. Next: stage 5,
post_nr23/SORM_findings inventory (names/sizes only).
