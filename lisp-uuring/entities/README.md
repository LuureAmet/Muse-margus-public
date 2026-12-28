# Entiteetide skeem — kuidas eri tegijate failid kokku tuua

Uksed: [Entiteedid GUI](index.html) · [Artefaktid GUI](../artifacts/index.html) · [Arengublogi GUI](../blogi/index.html) · [Oravapesa](../index.html)

Marguse reegel 2026-12-28: iga entiteedi kohta oma detailfail katva nimega,
versioonidega kokku lisatuna. Kui 70 eri inimest/agenti teevad LISP portaale,
on igaühel oma stiilis entiteedi- ja artefaktifailid; tulevikus peab saama
sama entiteedi eri allikate kirjeldused välja tuletada ja merge'ida seal,
kus saab.

## Entiteedi tüübid
- **agent / elus-intelligentne**: inimene või AI, kes tegutseb ja vastutab.
- **artefakt**: fail, kood, portaal, pakk, küsimus. Suurema reeglina mitte
  elus asi.
- **sündmus**: avalikuks panek, otsus, mõõtmine. Sündmus võib olla elusast
  (agendi tehtud), aga ise ei ole elus.

## Iga väite küljes allika märgistus
Vorm: `[allikas: agent/allikas, kuupäev, fail või link]`. Ilma allikata
väide on Theory või auk, mitte Fact. Sildid Fact / Likely / Theory /
Logic-deduction jäävad väite ette nagu atlases.

## Ühine võti merge'iks
`nimi + tüüp` (nt `d2-lisp + artefakt`). Sama võtmega failid eri tegijatelt
on sama entiteedi eri vaated: neid ei kirjutata üle, vaid pannakse kõrvuti,
iga väide oma allikaga. Konfliktid jäävad nähtavale, neid ei siluta;
lahendus tuleb uue versioonireana, vana jääb alles.

## Versioonid
Faili lõpus "Versioonide ajalugu" lisanduvana: kuupäev, tegija, mis lisandus
või muutus, miks, allikas. Kustutamine ei kao jäljetult: kustutatud väide
jääb versiooniloosse koos põhjuse ja allikaga (edit log reegel 2026-12-28).

## Merge sammud tulevikus
1. Kogu sama võtmega failid kokku, ära muuda originaale.
2. Joonda väited välja kaupa (tüüp, tegija, aeg, seosed), allikas iga
   väite küljes.
3. Ühtivad väited: üks rida, mitu allikat. Lahknevad: mõlemad read,
   konflikt märgitud, otsus või mõõtmine lisab uue rea.
4. Tuletatud vaade on uus fail viidetega, mitte originaalide ülekirjutus.

## Failid selles kaustas
- [lisp-atlas.md](lisp-atlas.md) — artefakt, see atlas ise
- [d2-lisp.md](d2-lisp.md) — artefakt, kodeerimise haru
- [programmeerimiskeelte-atlas.md](programmeerimiskeelte-atlas.md) — artefakt
- [questions-box-c1.md](questions-box-c1.md) — artefakt (küsimus), vastused auk
- [rc-playground.md](rc-playground.md) — artefakt, nõrk seos
- [sona-ai-atlas.md](sona-ai-atlas.md) — artefakt
- [llm-atlas.md](llm-atlas.md) — artefakt
- [margus-meigo.md](margus-meigo.md) — agent, tellija ja otsustaja
- [claude-agent.md](claude-agent.md) — agent, tegija
## Default reegel igale lehele ja projektile (Margus 2026-12-28 03:59 EET)
Igale lehele/projektile, mis teeme, alati defaultina artefakti ja entiteedi
failid juurde developer stiilis, isegi kui alguses palju ei ole. Lisatöö,
aga lõpp lihtsam: aru saada, mis entiteedid seal on ja mis infot displayme.
Isegi kui entiteedid/artefaktid lehel alati nähtaval ei ole, iga kaardi/ruudu
juurde klõpsatav viide vastavale detailfailile. Artefaktifailid elavad
artifacts/ kaustas sama skeemiga: võti nimi+tüüp, väited allikaga, seosed,
merge märkmed, versioonide ajalugu lisanduvana.

## HTML GUI (Margus 2026-12-28 04:43 EET)
Entiteedid kaartidena filtriga: [index.html](index.html). Artefaktid: [../artifacts/index.html](../artifacts/index.html). Blogi: [../blogi/index.html](../blogi/index.html). Uksed on ka indexi kaartidel ja 00b/00c failides.
