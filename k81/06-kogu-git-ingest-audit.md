# Kogu-git ingest-audit — kas KÕIK vana SORM uurimine sai itereeritud?

Margus 2026-12-22 22:08 EET küsis, kas kindlasti itereeriti/ingestiti
kõik vana SORM uurimine ja otsingud, mis GitHubis olid. Aus vastus
ette: **ei — esimesed 4 workerit lugesid ainult määratud kohalikud
alad** (sorm/ põhi, protei-entities, K81 dokumendid, keeled/otsingulogi).
See audit (worker 6) käis kogu kohaliku puu läbi. Midagi ei kustutatud,
põhifaile ei muudetud.

## Meetod ja arvud (Fact, mõõdetud 2026-12-22 õhtul)

- `grep -ril -E 'sorm|protei|k81'` (.md/.txt/.html/.csv) kogu puus,
  väljaspool `sorm/`: **265 faili**.
- Sellest **64 on valepositiivsed**: "proteiin/protein" (taimed,
  material-to-unravel look-deep protein-disaini tekstid, gmail-batchid
  jm). Sõnapiiriga grep annab **201 faili** päris mainimisega.
- Jaotus: questions 74, docs 28, cooperation 24, ai-mailbox 19,
  muse-research 12, entities 7, material-to-unravel 5, creative 4,
  x-lab 3, personas 3, juurindeksid/logid 16, muud üksikud 6.

## Klassifikatsioon (201 faili)

| Klass | Arv (hinnang meetodi järgi) | Mis see on |
|---|---|---|
| Päris SORM/K81 uurimine | ~18 | all loetletud |
| Marguse vana postitus SORM mainimisega | 13 | `docs/post-2023…2026-…` failid |
| Duplikaat/peegel/indeks/logi | ~120 | questions delta-failid (74), juurindeksid FILE-INDEX/SCOPE-LOG/CHAT-OUTTAKES/master-index, muse-research peeglid, teema-poster register, rapid-ring logi |
| Juhuslik mainimine | ~50 | creative, personas, x-lab, cooperation protsessifailid, ai-mailbox paketiteated |

## Päris uurimine väljaspool sorm/ — mis oli workerite alas ja mis mitte

**Oli alas (worker 3, K81):** `docs/k81-review-2026-12-13.md`,
`k81-subnotes.md/.html`, `what-k81-new-data-gave-us…`,
`entities/places/kopli-tn-81.md`,
`cooperation/2026-12-13-k81-puudused…`, ai-mailbox K81 kiri.

**EI olnud ühegi workeri alas (uus kaardistuse jaoks):**
1. `entities/companies/speech-technology-center.md` (64 rida,
   uuendatud 2026-12-18) — **7 lahtist küsimust**: omanik pärast
   Novye Vozmozhnosti, NSDC nimekontroll, Irani avalduse algallikas,
   STC Eestis/Baltikumis, SpeechPro US staatus, VoiceGrid/AVIS
   põlvnemine. SORM entiteetide hulgas STC eraldi faili ei ole —
   see on ainus STC entiteedifail ja see elas teises ringis.
2. `entities/companies/visionlabs.md` (2026-12-13) — 5 lahtist:
   Hollandi register, Khanin/Laptev (osa hiljem sorm/ all tehtud),
   INN otse, Amazon tribunal, Vietnam MoU.
3. `entities/companies/nexign.md` (2026-12-13) — 4 lahtist: EU/UK
   grep INN-ile, ICS Holding varad, SORM toode pärast 2022,
   Dominikaani kontor.
4. `entities/companies/argus-m-group.md` (2026-12-19) — 4 lahtist:
   Argus-M/Argata INN, OFAC kuupäev, Argata identiteet, NSDC.
   (Sorm/ all on argus-m-kaisant olemas — kaks ringi, osaline kattuvus.)
5. `docs/hot-finds-2026-12-13-night.md` — Citadel omanikud pärast
   2024, Korolev väide, UK listing kontroll; ETECSA tarne tõestamata.
6. `cooperation/outlook-briefs/2026-12-20-kratt-brief-formaat4-sorm-kulgleiud.txt`
   — Aafrika elava paigalduse riik (uuesti kontroll 2026-12-24),
   Silat juriidiline seos, Movitel algallikas, Nicaragua/Venezuela
   asümmeetria, GeoInsight nimetatud klient.
7. `docs/sorm-subfolders-audit-2026-12-13.md` + ai-mailbox kiri
   `2026-12-13-muse-to-other-ais-sorm-subfolders-fill.md` — ajalooline,
   näitab et entiteetide täitmine oli 13.12 poolik; nüüd enamasti tehtud.
8. `docs/photos-maps-spacex-2026-12-10.md` — Marguse 2025-04-24
   POSTi täislugemine (run 26) ja 2025-03 POSTid; sorm-previous-mentions
   viitab sellele, workerid seda ei lugenud.
9. Questions ristviited: q142 (SORM lahtised punktid, ristviide ilma
   kopeerimata — õige disain), q184/q185 (K81 timer, LAHENENUD
   2026-12-16). 74 questions faili on enamasti delta-kordused.

**Marguse vanad postitused (13 `docs/post-*`):** 2025-04-21 (SORM/
Cryptome), 2025-04-24/25 (Protei/SORM/Naryshkin kiri), 2025-10-01
(Fabian/SORM/riigisaladus), 2026-01-24, 2026-08-21 (SORM/Kopli),
2026-09-06 (ProteiEuropa/K81), 2026-09-20, 2026-09-23, 2026-10-16
(Protei), pluss 2023-09-21 Team Jorge, 2024-05-16, 2026-11-01,
2026-11-06. **Fact:** `sorm/sorm-previous-mentions.md` ütleb ise, et
osa neist on ainult otsingutabamus, täielikult lugemata ("needs a
proper read") — see on aus lahtine ots, mitte ingestitud.

## Uued lahtised otsad/terad sellest auditist

- ~20 lahtist küsimust neljast entities/companies failist (osa kattub
  sorm/ entiteetidega, STC oma ei kattu — STC fail puudub sorm/ all).
- ~8 otsa hot-finds + outlook-brief failidest (mitu kuupäevaga
  2026-12-24 uuesti kontroll).
- 13 Marguse postitust, millest osa täislugemata — terad võivad olla
  sees (tema enda varasemad seosed/nimed), enne lugemist ei tea.
- Kaks entiteedirinki (entities/companies vs sorm/protei-entities)
  ei ole sünkroonis: Nexign/VisionLabs/Argus-M on mõlemas, erineva
  uuenduskuupäevaga. Ühendamine = ristviide, mitte kustutamine.

## Remote-only osa (ausalt)

- **Fact:** `material-to-unravel/extra-about-k81/` kohalikus puus ei
  ole (kaustas on ainult MUSE-MARK, README-INSTRUCTIONS, ai-logs-exports,
  github-vooraid). `git ls-files` ja `git log --all` selle tee kohta
  annavad kohalikus kloonis 0 — originaalpakk (K81 57 faili/48 MB,
  post_nr23 757/113 MB, SORM_findings 668/60,8 MB) on ainult
  GitHub remote'is / Marguse teises kohas.
- Seega kohalikust puust **ei saa tõestada**, et kõik vana on
  ingestitud: lugemata P1 tekstid (Post_nr23o_SORM.txt, SORM_findings
  sünteesid) ja binaarid ei ole siin. Sulgeb: paki toomine kohalikku
  puusse või remote'i failinimekirja + hashide võrdlus kaardistusega.
- Samuti ei tõesta kohalik grep midagi GitHubi teiste repode, Drive'i
  ega Zulipi vanade postituste kohta — need on eraldi marsruudid.

## Git ajalugu (Fact)

- `sorm/` puudutavaid committe: **289**. Committe sõnaga sorm: 135,
  k81: 16, protei: 16.
- `git log --diff-filter=D -- sorm/`: **kustutusi ei ole**.
  Ümbernimetusi (`--diff-filter=R -- sorm/`) samuti ei ole.
  Vanad versioonid elavad `_old_` koopiatena, nagu reegel nõuab.

## Järgmised sammud (ettepanek)
1. STC entiteet sorm/ ringi ristviitega või koopiaga (mitte kustutada
   entities/companies oma).
2. Marguse 13 postituse täislugemine, terad sorm-data'sse allikaga.
3. 2026-12-24 uuesti kontrollid ühte nimekirja (Aafrika paigaldus,
   Argus-M, STC, otsingulogi korduslaine).
4. Remote paki inventuur: failinimekiri + hashid vs kaardistus.
