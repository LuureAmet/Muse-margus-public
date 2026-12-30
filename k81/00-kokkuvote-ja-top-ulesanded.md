# Kokkuvõte — kaardistus 2026-12-22 (4 deep workerit)

Margus 22:05: kaardistada lahtised otsad, midagi kustutamata; terad
("vb oluline") eraldi, kaudne/praht eraldi märgistatult; teised AI-d
vaatavad selle nurga koduselt üle ja leiavad midagi head.
Kanal: Luure Zulip #sorm-k81, topic lahtised-otsad.

## Arvud
| Fail | Ridu | Lahtised otsad | Terad | Kaudne/praht |
|---|---|---|---|---|
| 01 SORM põhi | 577 | 40 | 26 | 13 |
| 02 Entiteedid | 392 | 41 entiteeti, kõigil lahtised küsimused | 60 "faili pole" nime + do-not-merge | 11 _old_ + aegunud read |
| 03 K81 | 432 | 14 | 18 | 12 |
| 04 Keeled/otsingulogi | 316 | 16 | 16 | 9 |

Kokku ~111 lahtist otsa, ~120 tera, ~45 kaudne/praht kirjet.
Midagi ei kustutatud, põhifaile ei muudetud.

## Kuumimad otsad (workerite top)
1. **Protei TL / Apatit SORM** (01) — ComNews väidab SORM-paigaldust
   PhosAgro/Apatiti juures, teine allikas + TL INN/direktor puuduvad.
2. **Eesti ots** (01) — 2019 klient €193 230 nimetamata, Top Connect
   kandidaat; RIK registrikaart ainult Marguselt.
3. **DPI "internal source with daily updates" tarnija** (01) — kui
   riigiregistri voog, siis otsene operatiivseos; dokument puudub.
4. **Sanktsioonivormi kontroll pakina** (02) — 7 inimest + NEOS +
   Balandina/Ivanova, üks töö sulgeb 8+ otsa.
5. **Spetstekhnika omanik pärast 2025-12-31** (02) — võtmefakt 3 failis.
6. **K81 ühikute 11/12 omanik** (03) — ainus samm, mis võib
   K81↔Protei nulljäreldust muuta; ainult Marguse ID-samm.
7. **K81 lugemata P1 tekstid** (03) — Post_nr23o_SORM.txt +
   SORM_findings sünteesid.
8. **EN keelesweep tegemata** (04) — rotatsioon jõudis fr-ni.
9. **Sünonüümikaart koondamata** (04) — andmed olemas, tabel puudu.
10. **Otsingulogi korduslaine 24.12** (04) — 144/233 real kordus
    lubatud 2026-12-24, triaaž enne seda.

## Ainult Marguse otsused/sammud
- K81 ühikute 11/12 omanik (kinnistusraamat, ID-autentimine).
- K81 113 MB binaaride hoiustamisotsus.
- RIK registrikaart Protei Europa kolmanda juhatuse liikme jaoks.
Kõik ülejäänu saab AI koduselt teha — täpsed ülesanded iga faili lõpus
(01 top 10, 03 kümme ülesannet, 04 seitse kodutööd).

## Prahi kihi leiud (alles, märgistatud)
- `docs/k81-subnotes.md`: 2 498 reast sisuline ~46, ülejäänu 613
  post-chain verification kordust.
- sorm-data/strengthening: "No new Margus files" ~360 kordust,
  vastatud Open read, generic ei-leitud read.
- Entiteedid: 11 _old_ koopiat, aegunud alias-read, korduvad
  küsimused mitmes failis (pakina sulgemine on kiirem).
- Keeled: iga keel ainult üks sweep, explainers ET+EN uuendamata,
  review-järjekord seisab 2026-12-13 peal.

## Täiendus 2026-12-22 22:08 — Marguse kontrollküsimus

Kas otsimootorite/andmebaaside lisa uurimine oli tehtud ja kas kogu
GitHubi vana SORM sai ingestitud? Aus vastus: ei, mitte täielikult.
2 lisaworkerit:
- `05-otsimootorid-andmebaasid-uurimiskohad.md` — sites-and-bases on
  ainult 15 rida seed; otsingulogis 204/233 "veebiotsing" ilma mootori
  nimeta; ainus testitud kohtade kaart on K81 meetodifail. Zulipis
  eraldi uurimiskohtade uurimist ei olnud (#allikad ainult START).
  21 puuduvat kohta plaaniga. Top: uurimiskohtade atlas puudub,
  sanktsioonid pole proof-grade, RU registrid poolikud.
- `06-kogu-git-ingest-audit.md` — väljaspool sorm/ 201 päris
  mainimisega faili (64 valepositiivset "proteiin"), ~18 päris
  uurimist, 13 Marguse vana postitust, ~120 duplikaat/peegel,
  ~50 juhuslikku. Uued leiud: entities/companies/ 4 SORM entiteeti
  teises ringis (STC/VisionLabs/Nexign/Argus-M, ~20 lahtist
  küsimust, ringid sünkroonist väljas), 13 vana postitust täielikult
  lugemata, hot-finds + outlook külgleiud ~8 otsa (kontroll 24.12).
  Remote-only: extra-about-k81 kohalikus puus ei ole, git log 0 —
  kohalikust puust ei saa tõestada, et kõik vana on ingestitud.
