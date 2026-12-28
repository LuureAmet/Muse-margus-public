# LISP portaal (oravapesa avalik leht)

Uksed: [Artefaktid GUI](index.html) · [Entiteedid GUI](../entities/index.html) · [Arengublogi GUI](../blogi/index.html) · [Oravapesa](../index.html)

- **Võti:** `lisp-portaal + artefakt`
- **Tüüp:** artefakt, suurema reeglina mitte elus asi [allikas: entities/README.md skeem, 2026-12-28]

## Väited allikaga
- Fact: avalik aadress https://luureamet.github.io/Muse-margus-public/lisp-uuring/ ilma loginita loetav [allikas: logged-out curl 200 kontrollid 2026-12-26 kuni 28]
- Fact: sisu pakid 1-154, 00b ristviited, 00c arengublogi, d2-lisp kood, entities/ ja artifacts/ failid, dev log lehe all [allikas: index.html]
- Fact: iga kaart/ruut kannab klõpsatavat viidet vastavale entiteedi või artefaktifailile, isegi kui detail lehel alati nähtaval ei ole [allikas: Marguse lisakorraldus 2026-12-28 03:59 EET, index.html]

## Seosed
- kuvab: [../entities/lisp-atlas.md](../entities/lisp-atlas.md), [arengublogi-00c.md](arengublogi-00c.md), [dev-log.md](dev-log.md)
- tegija: [../entities/claude-agent.md](../entities/claude-agent.md); otsustaja: [../entities/margus-meigo.md](../entities/margus-meigo.md)

## Merge märkmed
Teise tegija LISP portaal on eraldi artefakt oma võtmega; ühised entiteedid seotakse võtme nimi+tüüp kaudu, portaale ei merge'ita üheks leheks ilma otsuseta.

## Versioonide ajalugu
- 2026-12-26 v1: avalik portaal pakkidega 1-148 Marguse otsusega [allikas: dev log]
- 2026-12-28 v2: ristviited, d2-lisp kood, entiteedid, dev log, arengublogi 00c [allikas: dev log]
- 2026-12-28 v3: kaartide entiteedi/artefakti viited ja artifacts/ kaust default reegliga [allikas: Marguse lisakorraldus 2026-12-28 03:59 EET]
- 2026-12-28 v4: HTML GUI lehed ja uksed indexi kaartidelt, 00b/00c ja detailfailidest [allikas: Marguse korraldus 2026-12-28 04:43 EET]
