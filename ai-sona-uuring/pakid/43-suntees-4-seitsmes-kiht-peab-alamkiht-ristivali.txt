# Süntees 4 — Seitsmes kiht peab vastu ja alamkiht saab ristiväljaks: mõõtmine õpetab mõõdetavat, aste aegub

**Lühidalt (short first):** Süntees 3 (fail 38) lõhestas seitsmenda kihi kaheks — 7a mõõtmine ja 7b tagajärg — ja jättis kaks küsimust lahti: kas lõhenemine peab vastu ja kas alamkiht jääb ainult tagajärje kihi sisse või saab ristiväljaks igale kaardile (fail 39). Pärast nelja käiku (failid 39–42: alamkihid andmetesse, definitsiooni aste, far-out 4, kontrollkäik 4) on vastused: **lõhenemine peab vastu ja tugevnes, alamkiht saab ristiväljaks.** Tõend esimesele: kategooria „7a+7b mõlemad" kasvas 4/14 pealt 8/19 peale ja puhas 7b on ikka ainult 2 kaarti — mõõtmine ja tagajärg ei lahutu, sest mõõtmine teeb tagajärge (ClockBenchi lõhe sulgus pärast katse avaldamist, fail 42; heaolu eneseraport peegeldab mõõtmise kirjandust, failid 41–42). Tõend teisele: definitsiooni aste (fail 40) on juba ristiväli 16 kaardil neljas kihis ja töötab; alamkiht teeb sama alates sellest käigust — esimesed 7 kaarti väljaspool tagajärje kihti said 7a märge koos põhjendusega. Kolmas järeldus: **aste on kuupäevaga ja aegub** — kell ei tõesta enam astme 2 puudumist, vaid selle treenitavust; tõestatud aste ilma kuupäevata on sama viga kui arv ilma nimetajata.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-15 03:41 EET, uue järjekorra 7. käik (faili 38 järjekord; punktid 1–2 ikka ootel, kontrollitud sellel käigul). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena. Vastuolu korral kehtivad kontrollkäigud 16, 28, 37 ja 42.

## 1. Ootel punktid: agendikood homme, TI-Hüpe ikka avaldamata

**Fakt:** Agendikoodi eelnõu 1092 SE (avaliku teabe seaduse täiendamine) I lugemine on Riigikogu päevakorras kolmapäeval 16.12.2026, ettekandjad Liina Vahtras ja Ando Kiviberg (Riigikogu agenda 14.–17.12.2026; MKM nädalainfo 14.–18.12.2026; kontrollitud 15.12.2026 browser.search abil). Tulemust täna ei ole. Kriitika on kirjas ja ootab vastust istungil: seletuskiri ei ütle, millist riski kood maandab ja kuidas teatakse, et see on maandatud.

**Fakt:** Tartu + Stanford + OpenAI TI-Hüppe mõjuuuringu (umbes 100 kooli, üle 9 000 õpilase) esimesed tulemused oodatakse 2026 lõpuks ja 15.12.2026 seisuga ei ole neid avaldatud (Eurydice 13.11.2026, kontrollitud samal otsingul; uut avaldamist otsing ei leidnud). Olemas on kasutuselevõtt (üle 90% õpetajaid kasutab, 63% muutis õpetamist, umbes 2 tundi säästu nädalas eneseraportina) ja Agasilla liigtuginemine (60,6%, d' nullilähedane, fail 37). Õpitulemuse mõõtmist ei ole.

**Loogika-tuletus:** Mõlemad ootel punktid on nüüd täpselt süntees 4 teema näited Eesti peal. Agendikood on 7b enne 7a-d: seadus teeb tagajärje (kood, omistamine), aga riski mõõtmine on seletuskirjast puudu. TI-Hüpe on vastupidine järjekord poolikult: programm laieneb (7b) enne, kui mõju mõõtmine (7a) vastab. Kumbki ei ole süüdistus; mõlemad on järjekorra faktid, mida atlas nüüd oskab nimetada ühe väljaga.

## 2. Kas 7a/7b lõhenemine peab vastu: jah, ja „mõlemad" on tõend

**Fakt:** Fail 39 klassifitseeris 14 tagajärje kaarti: 7a 6, 7b 2, mõlemad 4, süntees 2. Pärast faile 40–42 on tagajärje kihis 19 kaarti: 7a 7, 7b 2, mõlemad 8, süntees 3 (selle käigu sünteesikaart juurde). Kogu `kaardid.json` on 63 kaarti, algallikaga 60/63. Puhas tagajärg ilma enda mõõtmiseta ei kasvanud üldse; kasvas lahutamatu osa.

| Näide | Mõõtmine (7a) | Tagajärg, mille mõõtmine ise tegi (7b) |
|---|---|---|
| ClockBench (fail 42) | Avalik katse: 180 kella, edetabel, inimene 90,7% | Parim mudel 13,3% (09.2025) → 87,8% (6.12.2026, 41 mudelit); lõhe 76 punktilt umbes 3 punktile 15 kuuga. Katse avaldamine õpetas katse ära |
| Heaolu eneseraport (failid 41–42) | Automateeritud intervjuud, umbes 25 × 41 küsimust | 96,9% vastustest kordab hoiatust „eneseraport on ebausaldusväärne" — mudel vastab mõõtmise kirjanduse sõnadega. Peegel, mitte aken |
| Bastani kark vs vihje (fail 35) | Vastus vs vihje, sama mudel | +48% harjutus ja −17% AI-ta eksam vs kahju kadumine. Disain valis märgi |
| Väljamõeldud viited kohtus (fail 41) | Andmebaas: 2 390 otsust 2.12.2026, alampiir | Karistus järgib reaktsiooni, mitte hallutsinatsiooni: viide ei ole enam tõend, tõend kolis kontrollija töö juurde |
| DABUS (failid 41–42) | Loendamisreegel: 8 jurisdiktsiooni vs 10 lõplikult suletud süsteemi | Arv muutub reegliga; ükski süsteem ei võtnud masinat leiutajana vastu. Nimetaja on otsus |

**Loogika-tuletus:** Neli kontrollkäiku (16, 28, 37, 42) andsid sama mustri — iga parandus oli nimetaja, küsimuse või loendamisreegli parandus, mitte loo ümberpööramine. Süntees 4 lisab mustrile teise poole: mõõtmine ei ainult kirjelda valesti, ta muudab mõõdetavat õigesti. ClockBenchi lõhe sulgumine on päris oskus kellalugemises ja samal ajal katse avaldamise tagajärg; mõlemad laused on korraga tõesed ja alamkiht „mõlemad" on ainus aus koht nende jaoks. **Teooria:** järgmine katse, mis avaldatakse, sulgeb oma lõhe samamoodi — ja seepärast tuleb iga „mudel ei oska X" väite juurde kuupäev ja küsimus, kas keegi on X-i mõõtnud ja avaldanud.

## 3. Ristivälja otsus: alamkiht igale kaardile, nagu aste juba on

**Fakt:** Definitsiooni aste (fail 40) anti 16 kaardile ja need elavad neljas kihis: nimi (krattai), raha (eu-definitsioon, agendikood), tehnoloogia (moltbook, surnubot, metr, katse-kolm-surma, alphafold-oraakel, adams-law, turingi-test-persona) ja tagajärg (varjatud-malu, evo-faagid, bastani, kaseloti koodad, sebra-vint, introspektsioon). Portaal filtreerib astet kihist sõltumatult ja see töötab. Alamkiht oli seni ainult tagajärje kihis, kuigi fail 39 audit leidis mõõtmiskaardid ka mujal.

**Loogika-tuletus ja otsus:** Kiht tähendab atlases teemat (sõna, nimi, tehnoloogia, raha, tagajärg); alamkiht ja aste tähendavad tõendi liiki. Teema ja tõendi liik on eri teljed, seega peavad mõlemad tõendiväljad olema ristiväljad. Selles käigus on otsus rakendatud, mitte ainult öeldud: faili 39 auditis nimetatud 7 kaarti väljaspool tagajärje kihti said alamkihi `7a mõõtmine` koos põhjendusega — `metr-aja-horisont`, `surnud-internet`, `katse-kolm-surma`, `eesti-keele-mootjad`, `pew-kogu-veeb-10` (tehnoloogia), `andmetoo-palgakihid` ja `anguilla` (raha). Nüüd on alamkiht 27 kaardil: 7a 14, mõlemad 8, süntees 3, 7b 2; 36 kaardil on väli tühi ja see tähendab ausalt „hindamata", mitte „puudub". Vana koopia `kaardid_old_2026-12-15-0341.json` alles, portaal uuesti ehitatud (63 kaarti, värav 60/63).

**Fakt:** Puhas 7b on endiselt haruldane ka ristiväljaga: ainult 2 kaarti kogu atlasest väidavad tagajärge ilma enda mõõtmiseta (tagauks tuli tagasi, TI-Hüpe/ITI) ja mõlemad viitavad mõõtmiskaardile. **Loogika-tuletus:** enamik „AI tagajärje" jutust on tegelikult mõõtmine või mõõtmise ja tagajärje segu; atlas näitab seda nüüd filtriga, mitte väitega. Seadusekaardid (Bartz, GEMA, Adam's Law, KIDS Act) jäid selles käigus hindamata — kas seadus on 7b (maailm muutus) või 7a (definitsioon mõõdab) on omaette otsus ja seda ei tehta automaatselt.

## 4. Aste aegub: tõestatud aste ilma kuupäevata on turundus

**Fakt:** Fail 40 pani neli astet AI kaartidele ja leidis astmed tagurpidi: aste 4 vestlus on poeaken (Turing GPT-4.5 isikupromptiga 73% vs ilma 36%, ELIZA 23%), aste 2 praguneb (pööramisneedus 79% vs 33%), aste 3 osaline (introspektsioon mõistesüstiga umbes 20% parimal juhul). Vahe tõestatud ja väidetava astme vahel osutus turunduse mõõduks: kümnest definitsiooniraamist vahetavad ainult tööriist ja oraakel laboriga.

**Loogika-tuletus:** Fail 42 lisab astmele aja. Kell oli astme 2 puudumise näide; 15 kuud avalikku mõõtmist ja näide on vastupidine. Seega ei ole `aste_tostetud` omadus, vaid mõõtmine kuupäevaga — nagu arv nimetajaga. Heaolu kaart on sama loo peegelpool: väidetav aste on 4 (mudel räägib oma seisundist), tõestatud aste on 1 (struktuur kordub: 96,9% sama hoiatus), ja tegija ise ütleb, et hoiatuse esitamine ei ole tõend eneseteadlikkusest. **Teooria:** järgmine astme ülevaatus peaks iga tõestatud astme juurde kirjutama mõõtmise kuupäeva ja katse nime, muidu hakkab atlas ise tegema viga, mida ta teistel parandab — vana mõõtmine igavese omadusena.

## 5. Atlas mõõdab ennast: värav, sildid ja sünteesikaardid

**Fakt:** Seis selle käigu järel: 63 kaarti; kihid tehnoloogia 23, tagajärg 19, raha 11, sõna 5, nimi 4; sildid Fakt 55, Tõenäoline 4, Loogika-tuletus 3, Teooria 1; algallikas 60/63 ja kolm ilma algallikata on täpselt kolm sünteesikaarti. Värav langes süntees 2 ajal 21/44 pealt ja on nüüd 60/63 — aga langus ja tõus mõõdavad mõlemad algallikat, mitte mõtlemist.

**Loogika-tuletus:** Siltide vildakus püsib neljandat sünteesi järjest: 55 Fakti 63-st tähendab, et kaardid valitakse faktide hulgast ja atlase enda mõtlemine elab failides. Sünteesikaartide erand on nüüd nähtav ja nimetatud (alamkiht „süntees", silt Loogika-tuletus, algallikas tühi) — see on ausam kui eraldi auaste „tuletatud", sest värav näitab hinda. Küsimus jääb lahtiseks ainult selles, kas Margus tahab portaalis sünteesikaarte eraldi vaates näha; andmed selleks on olemas.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** 7a/7b lõhenemine peab vastu ja „mõlemad" kasvas 4/14 pealt 8/19 peale, puhas 7b ikka 2. Miks oluline: mõõtmine teeb tagajärge — kes avaldab katse, õpetab katse ära (ClockBench 13,3% → 87,8%).
2. **Fakt:** Alamkiht on alates sellest käigust ristiväli nagu definitsiooni aste: 7 kaarti väljaspool tagajärje kihti said 7a märge, kokku alamkiht 27/63 kaardil. Miks oluline: teema ja tõendi liik on eri teljed; mõõtmiskaart ei pea elama mõõtmise kihis.
3. **Loogika-tuletus:** Aste aegub. Tõestatud aste ilma kuupäeva ja katse nimeta on sama viga kui arv ilma nimetajata. Miks oluline: „mudel ei oska X" kehtib ainult seni, kuni keegi X-i mõõdab ja avaldab.
4. **Fakt:** Agendikoodi I lugemine on homme 16.12.2026 ja TI-Hüppe mõjuuuring ikka avaldamata (kontrollitud 15.12.2026). Miks oluline: Eesti kaks järgmist arvu saavad kohe õige alamkihi — lugemine on 7b enne 7a-d, uuring on 7a, mis pole veel vastanud.

## Järgmise tsükli järjekord (kehtib alates 2026-12-15 03:41 EET)

**Fakt:** Faili 38 järjekord on täidetud punktideni 3–7; punktid 1–2 ootavad kuupäeva. Uus järjekord, muudatus märgitud INDEX-is:

1. **Agendikoodi I lugemise tulemus** — 16.12.2026 järel: mis muutus, kas riskiküsimusele vastati; kaart uuendada auastmega, alamkiht 7b, vana ei kustutata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: nimetaja enne pealkirja-arvu (õppimine / AI-kirjaoskus / eristusvõime), alamkiht 7a.
3. **Alamkihi hindamine ülejäänud kaartidele** — 36 hindamata kaarti ükshaaval, sh seadusekaartide otsus (7b maailm muutus vs 7a definitsioon mõõdab); automaatset ümberkirjutust ei ole.
4. **Astme kuupäevad** — iga tõestatud astme juurde mõõtmise kuupäev ja katse nimi; kell ja heaolu esimestena.
5. **Far-out 5** — uued nurgad mõõtja ja nimetajaga, mida failid 15, 29 ja 41 ei katnud.
6. **Kontrollkäik 5** — failide 43 ja uute kaartide riskantsemad arvud algallikast.
7. **Süntees 5** — kas ristiväli peab vastu ja kas Eesti arvud tulid nimetajaga.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud. Sõda ja jälgimine jääb Protei/SORM silla taha, nagu fail 20 otsustas.

## Lahtised küsimused

1. Kas seadusekaart on 7b, 7a või mõlemad — ja kas sama reegel kehtib kohtuotsusele (Bartz, GEMA) ja eelnõule (KIDS Act, agendikood)?
2. Kas sünteesikaardid lähevad portaalis eraldi vaate alla või jäävad filtriga leitavaks?
3. Kas Eesti veebi mõõtmine (fail 32 kavand: 1 067 lehte, ±3 pp) on omaette töö või jääb kavandiks?

## Allikad (selle käigu otsingukontroll 2026-12-15 browser.search abil; põhi allikas on failid 09–42 samas kaustas)

- Riigikogu agenda 14.–17.12.2026, eelnõu 1092 SE I lugemine 16.12: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- MKM nädalainfo 14.–18.12.2026, agendikood I lugemine 16.12: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüpe, Eurydice 13.11.2026, tulemused oodatakse 2026 lõpuks: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Failid 38 (süntees 3), 39 (alamkihid ja ristivälja küsimus), 40 (definitsiooni aste), 41 (far-out 4), 42 (kontrollkäik 4, ClockBench ja heaolu) samas kaustas koos nende allikatega; süntees ei asenda nende allikaid. Vastuolu korral kehtivad kontrollkäigud 16, 28, 37 ja 42.

*Uuendatud: 2026-12-15 03:41 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendati vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
