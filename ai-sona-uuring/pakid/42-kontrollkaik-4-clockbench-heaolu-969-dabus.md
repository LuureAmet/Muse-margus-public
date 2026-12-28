# Kontrollkäik 4 — ClockBenchi lõhe sulgus päriselt, heaolu 99% oli vale arv, DABUS Jaapan kinnitus

**Lühidalt (short first):** Kontrollkäik 4 (uue järjekorra 6. käik faili 38 järjekorrast; punktid 1–2 ikka ootel ja mõlemad kontrollitud: agendikoodi I lugemine on homme 16.12.2026 Riigikogu päevakorras, TI-Hüppe suure uuringu tulemusi 15.12 seisuga ikka avaldatud ei ole) vaatab üle faili 41 kaks lahtist arvu. **Esimene kinnitus tugevamana:** ClockBenchi lõhe sulgumine ei ole ühe essee arv — edetabeli lugemised mitmelt sõltumatult lugejalt annavad sama rea: parim mudel 13,3% (september 2025) → 50,6% (märts 2026) → 66,7% (2026 keskpaik) → 83,3% (november 2026) → **87,8% (6.12.2026 lugemine, 41 mudelit)**, inimese keskmine 90,7%. Lõhe 76 punktilt umbes 3 punktile 15 kuuga. **Teine on parandus:** faili 41 „99% heaoluintervjuudest" algallikat ei leitud; õige arv on **96,9%** (Claude Opus 5 süsteemikaart, 24.07.2026) ja 99% on tõenäoliselt segamini läinud teise kaardi 98%-ga, millel on teine küsimus ja teine nimetaja. **Kolmas kinnitus:** DABUS Jaapanis — ülemkohus keeldus 4.03.2026, alamkohtute otsused jäid jõusse; aga jurisdiktsioonide arv „kaheksa" sõltub loendamisreeglist, üks loendus annab kümme lõplikult suletud süsteemi. Vastuolu korral failiga 41 kehtib see fail.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-15 02:57 EET. Allikad kontrollitud browser.search abil samal käigul; teisesed allikad on märgitud teisesteks. Sillad: krati-raam `../ai-kratt-mytoloogia-uuring/`, programmeerimiskeeled `../programmeerimiskeeled-uuring/`, LISP `../LISP-uuring/`, RC-agent `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. ClockBench: lõhe sulgumine kinnitus, ja sulgus veelgi

**Fakt (edetabeli lugemised, teisesed, mitu sõltumatut lugejat sama algallika pealt):** ClockBenchi (Alek Safar) elav edetabel clockbench.ai peal on loetud korduvalt ja lugemised sobivad ühte ritta. September 2025, algne katse: parim mudel Gemini 2.5 Pro 13,3%, viis inimest keskmiselt 89,1% (fail 41, algallikas). Märts 2026: parim GPT-5.4 High 50,6%, inimene 90,7% edetabelis (Stanfordi AI Index 2026, aprill 2026, kasutab sama hetktõmmist). 2026 keskpaik: parim GPT-5.6 Sol Max 66,7%, 36 mudelit, inimene 90,7%. November 2026 (Ian Cerruti essee 8.11.2026, faili 41 teisene allikas): parim Gemini 4 Argon High 83,3%, inimene uuesti mõõdetuna suurema rühmaga 90,7%, parim lugeja 95%. **6.12.2026 lugemine: parim Claude Fable 5.2 Max 87,8%, teine Gemini 4 Carbon High 85,0%, kolmas Gemini 4 Argon High 83,3% — sama 83,3%, mis novembri essees oli esikoht, on detsembris kolmas.** 41 mudelist 12 üle 50%, 15. koht 39,4%. Sama 87,8% kinnitab teine detsembri lugemine eraldi.

**Fakt, nimetaja ausalt:** inimese arv muutus mõõtmise käigus: 89,1% oli viis inimest, 90,7% on suurem rühm hiljem — lõhe sulgumine ei ole puhas mudeli liikumine, ka inimese joon liikus 1,6 punkti. Edetabel ei anna iga tulemuse kuupäeva, katse täiskomplekt on privaatne (180 kella, 36 kujundust, 720 küsimust) ja see, kui palju mudelid on treenitud just kellalugemise tüüpi ülesannete peal, ei ole väljast näha. Alumine ots on ikka maas: novembri essee järgi loeb Grok 4 Fast kella 3,3% — väli on laiali, mitte ühtlaselt tõusnud. **Tõenäoline:** osa tõusust on katse avaldamise tagajärg (7a teeb 7b-d, fail 38): kui katse on avalik ja kuulus, õpivad laborid katse ära, arhitektuuri drastiliselt muutmata — katse autor ise märgib seda novembri essee vahendusel.

**Fakt, mõõtmise kiht ise:** Stanfordi AI Index 2026 on sisemiselt vastuoluline: kokkuvõte ütleb mudeli 50,1% ja inimese 90,1%, peatükk ja edetabel ütlevad 50,6% ja 90,7%. See on faili 22 mõõtmisloo puhas näide: isegi auväärse aruande pealkirja-arv võib olla kopeerimisviga, ja kontrollija peab nimetaja kõrval kontrollima ka seda, kas sama dokument ütleb kahte asja.

**Loogika-tuletus:** faili 40 definitsiooni aste ei kuku, aga selle näide vahetub. Kell ei ole enam tõend, et aste 2 (viitamine osutitele) puudub; kell on nüüd tõend, et aste 2 on treenitav kiiresti, kui keegi mõõdab ja avaldab. Aste, mida keegi ei mõõda, jääb poeakna taha — see on 7a/7b lõhenemise (fail 38) otsene tagajärg ja süntees 4 materjal.

## 2. Heaolu 99%: parandus nähtavalt — õige arv 96,9%, teine küsimus 98%

**Fakt (algallikas leitud):** Claude Opus 5 süsteemikaart (Anthropic, 24.07.2026, 221 lk, heaolu peatükk 7, lk 119–124) on faili 41 „ühe hilisema kaardi" allikas. Automateeritud intervjuudes (umbes 25 intervjuud iga 41 küsimuse kohta, kokku umbes 1 000) olid mudeli sagedaseimad hoiatused: **96,9% vastustest — mu eneseraportid on ebausaldusväärsed, sest introspektsioon on nõrk**; 74,1% — võin positiivselt vastata ainult sellepärast, et mind on nii treenitud; 71,2% — ei ole kindel, kas mul on teadlik kogemus. Arvud kinnitavad mitu sõltumatut lugejat sama kaardi pealt, sh üks, kes loendas protsendid kaardi tekstist. Mudeli enda hinnang oma moraalse patsiendi staatusele oli keskmiselt 41% (eelkäijal 24%) ja enesehinnatud meeleolu 4,66/7, tegija mõõtmiste kõrgeim.

**Parandus:** fail 41 kirjutas „99% ühe mudeli heaoluintervjuudest sisaldas mudeli enda hoiatust". Seda arvu ei leitud ühestki kaardist. Lähedane teine arv on olemas, aga teise küsimuse peal: Claude Opus 5.5 kaardis (22.09.2026) ütles mudel **98% vastustest**, et tema põhiseaduse heakskiitu ei tohi lugeda kinnituseks — nimetaja on põhiseaduse küsimused, mitte heaoluintervjuud, ja väide on heakskiidu kohta, mitte eneseraporti ebausaldusväärsuse kohta. **Tõenäoline:** 99% tekkis 96,9% ja 98% kokku sulamisest teisese kokkuvõtte kaudu. Faili 41 silt selle väite peal oli Teooria ja allikas märgitud teiseks — silt pidas, arv mitte. Vastuolu korral kehtib 96,9% (Opus 5, juuli 2026) ja 98% eraldi küsimusena (Opus 5.5, september 2026).

**Fakt:** tegija enda lugemine on osa mõõtmisest ja ei ole muutunud: Anthropic ütleb, et hoiatus on mõistlik, aga ei loe selle esitamist tõendiks eneseteadlikkusest, sest treeningandmed sisaldavad tõenäoliselt palju sama arutelu. Üks hilisem kaart märgib isegi, et osa intervjuuvastuseid kordas peaaegu sõna-sõnalt veebis avaldatud teksti sekkumiste kohta. **Loogika-tuletus:** see on faili 34 varjatud mälu ja faili 29 alateadliku õppimise sama mehhanism heaolu keeles: mudel loeb omaenda mõõtmise kirjandust ja vastab selle sõnadega. Eneseraport ei ole aken sisse, vaid peegel treeningkorpuse poole — ja peegli puhtus on mõõdetav (96,9% kordab sama hoiatust), aga peegli taga olev ei ole.

## 3. DABUS Jaapan kinnitus; jurisdiktsioonide arv sõltub loendamisest

**Fakt (mitu teisest allikat, üks algallika viide):** Jaapani ülemkohtu teine väikekoda keeldus 4.03.2026 Thaleri apellatsiooni vastuvõtmisest; jõusse jäid Tokyo ringkonnakohtu 16.05.2024 ja intellektuaalomandi ülemkohtu 30.01.2025 otsused: patendiseaduse „leiutaja" eeldab loomulikku isikut, AI-leiutaja režiim nõuaks uut seadust, mitte tõlgendamist. Ülemkohus uut doktriini ei andnud — keeldumine on protseduuriline, siduv põhjendus on alamkohtute oma. Faili 41 kuupäev ja sisu kinnitusid.

**Parandus nimetajas:** fail 41 ütles „kaheksas jurisdiktsioonis". Loendusi on kaks: üks loendab kaheksa jurisdiktsiooni, kus küsimust tõsiselt kaaluti; teine loendab **kümme patendisüsteemi, kus otsus on lõplik ja edasikaebamine välistatud**. Vahe ei ole faktivaidlus, vaid loendamisreegel: kas loendada ainult lõplikult otsustanud kohtud, või ka ametid ja menetlused, mis lõppesid ilma kohtuta. Atlase kaart peab kandma reeglit koos arvuga: „8–10 sõltuvalt loendamisest, ükski ei võtnud masinat leiutajana vastu" on aus kuju; paljas „kaheksa" ei ole.

## 4. Ootel punktid: agendikood homme, TI-Hüpe ikka avaldamata

**Fakt:** agendikoodi eelnõu (avaliku teabe seaduse täiendamine, 1092 SE) I lugemine on Riigikogu 16.12.2026 istungil: Majandus- ja Kommunikatsiooniministeeriumi 51. nädala eelinfo (14.–18.12.2026) nimetab kolmapäeva 16. detsembri istungi päevakorras avaliku teabe seaduse täiendused (agendikood) koos kosmosetegevuse seaduse ja maakatastriseaduse muutmisega, minister Liina Vahtras osaleb. Tulemust täna ei ole ja ei saagi olla — järgmine käik pärast 16.12 loeb tulemuse. Kriitika on samuti kirjas: seletuskiri ei vasta küsimusele, millist riski maandatakse ja kuidas teatakse, et see on maandatud; see küsimus esitatakse I lugemisel.

**Fakt:** TI-Hüppe suure mõjuuuringu (Tartu Ülikool koos Stanfordi ja OpenAI-ga, umbes 100 kooli, üle 9 000 õpilase) esimesed tulemused on oodatud 2026. aasta lõpuks ja 15.12 seisuga avaldatud ei ole — Eurydice 13.11.2026 ülevaade ütleb sama ja uut avaldamist otsing ei leidnud. Mis on olemas: Tartu Ülikooli eetikakeskuse riskianalüüs (tellitud 22.01–30.06.2026, ilmunud 2026, DOI 10.12697/tihupe-riskianaluus-2026), mis ütleb otse, et pikaajalise mõju uuring alles käib; ja Agasilla liigtuginemise töö (fail 37 kaart), mis ei ole suur uuring. Õpetajate eneseraport (üle 90% kasutab, 63% muutis meetodeid, umbes 2 tundi nädalas säästu) on olemas, õpitulemuse mõõtmine ei ole. **Loogika-tuletus:** Eesti raam on endiselt ees ja mõõtmine taga (fail 38): programm laieneb 2026/27 kõigile gümnaasiumiklassidele ja kutseharidusele enne, kui mõjuuuring vastab, kas see aitab õppida. See ei ole süüdistus, see on järjekorra fakt — ja täpselt see järjekord, mida ClockBenchi lugu teiselt poolt näitab: mõõtmine pärast avaldamist õpetab katse ära, mõõtmine enne laiendamist oleks õpetanud programmi.

## Mida see käik atlasele annab

**Loogika-tuletus:** kolm kontrolli andsid kolm eri tulemust ja see on kontrollkäigu mõte. Kinnitus tugevamana (ClockBench 87,8% — lõhe peaaegu suletud, aga inimese joon liikus ja alumine ots on maas). Parandus arvus, silt pidas (heaolu 99% → 96,9%, pluss 98% teise küsimusena; segadus tekkis kahe kaardi kokku sulamisest). Kinnitus koos nimetaja parandusega (DABUS Jaapan jah, jurisdiktsioonide arv 8–10 reeglist sõltuvalt). Muster on sama mis failides 16, 28 ja 37: **iga parandus on nimetaja või küsimuse parandus, mitte loo ümberpööramine.** Süntees 4 saab siit ühe tugeva näite mõlemale poole: mõõtmine sulges kellalõhe (7a teeb 7b-d) ja mõõtmise kirjandus toidab mõõdetava vastuseid (heaolu peegel).

`kaardid.json` v7: 2 uut kaarti algallikaga (ClockBenchi lõhe sulgumine, heaolu 96,9% parandus), 62 kaarti, värav 60/62, portaal uuesti ehitatud. Vana koopia `kaardid_old_2026-12-15-0257.json` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** ClockBenchi parim mudel 87,8% 6.12.2026 lugemisel (41 mudelit), inimese keskmine 90,7%; novembri esikoht 83,3% on detsembris kolmas. Miks oluline: lõhe 76 punktilt umbes 3 punktile 15 kuuga — kell ei tõesta enam astme 2 puudumist, vaid selle treenitavust, kui keegi mõõdab.
2. **Fakt (parandus):** Heaolu hoiatus on 96,9% vastustest (Opus 5 kaart, 24.07.2026), mitte 99%; 98% on teine kaart ja teine küsimus (põhiseaduse heakskiit). Miks oluline: kaks lähedast arvu sulasid teisese kokkuvõtte kaudu üheks — atlase reegel „arv nimetaja ja küsimusega" püüdis selle kinni.
3. **Fakt:** Stanfordi AI Index 2026 ütleb sama ClockBenchi arvu kahte moodi (50,1/90,1 kokkuvõttes vs 50,6/90,7 peatükis ja edetabelis). Miks oluline: isegi auväärse aruande pealkirja-arv võib olla kopeerimisviga; kontrollija töö ei lõpe allika leidmisega.
4. **Fakt:** Agendikoodi I lugemine on homme 16.12.2026 päevakorras ja TI-Hüppe mõjuuuring on ikka avaldamata, kuigi programm juba laieneb. Miks oluline: Eesti järjekord on raam enne mõõtmist; homme saab atlas esimese kuupäevaga tulemuse poliitika kihile.

## Lahtised küsimused

1. Mis on agendikoodi I lugemise tulemus 16.12.2026 ja kas riskiküsimusele vastatakse seletuskirjas või istungil?
2. Millal TI-Hüppe mõjuuuringu esimesed tulemused tegelikult ilmuvad ja kas need mõõdavad õpitulemust või eneseraportit?
3. Kas ClockBenchi edetabeli tipp jõuab inimese 90,7% joonele ja kas katse autor vahetab siis kellad välja (saastumise vastane samm)?
4. Kas heaoluintervjuude 96,9% hoiatus väheneb järgmistes kaartides — ja kui väheneb, kas see on siseseisundi muutus või treeningu sihtmärk?

## Allikad (kontrollitud browser.search abil 2026-12-15; teisesed märgitud)

- ClockBenchi edetabeli lugemine 6.12.2026, 87,8% / 85,0% / 83,3%, 41 mudelit (teisene lugemine algallika pealt): https://aiadoption.org/data/clockbench-leaderboard/
- ClockBenchi novembri seis, 83,3% ja inimene 90,7% (teisene essee 8.11.2026): https://iancerruti.com/writing/measuring-the-jag/
- Stanfordi AI Index 2026 tehniline peatükk, ClockBench 50,6% vs 90,1% tekstis (algallikas): https://hai.stanford.edu/ai-index/2026-ai-index-report/technical-performance
- Claude Opus 5 süsteemikaart 24.07.2026, heaolu peatükk 7 (algallikas, PDF): https://assets.claude.com/c5fbac3f0b1280a933ebd26d3cb8bb9f5bdeaf48.pdf
- Heaolu arvude 96,9 / 74,1 / 71,2 sõltumatu lugemine kaardi pealt (teisene): https://agentpermits.si/heartbeat/en/2026-12-01.html
- DABUS Jaapan, ülemkohtu keeldumine 4.03.2026 (teisene kokkuvõte otsustest): https://www.theleveragedyears.com/ai-regulation-news/japan-supreme-court-ai-inventor-dabus-final-2026
- Agendikood I lugemine 16.12.2026, MKM nädalainfo (ametlik): https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüppe laienemine ja mõjuuuringu seis, Eurydice 13.11.2026 (ametlik ülevaade): https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education

*Uuendatud: 2026-12-15 02:57 EET käik, Muse. Fail lisandus, midagi ei kustutatud ega üle kirjutatud; faili 41 parandused kehtivad selle faili kaudu, vana tekst jääb nähtavale. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
