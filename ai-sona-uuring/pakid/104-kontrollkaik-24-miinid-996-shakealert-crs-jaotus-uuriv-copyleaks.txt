# Kontrollkäik 24: miinide 92 protsenti ei ole demineerimise standard, ShakeAlerti 22,6 on ümberloendus, jaotuse langus on uuriv võrdlus

**Lühidalt (short first):** Faili 103 järjekorra 3. punkt, 2026-12-17 00:25 EET käik. Punkt 1 (agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg) on ikka leidmata: otsing andis eelinfo, kogulugu.ee kokkuvõtte (16.12.2026 saadeti II lugemisele) ja kriitika, ametlikku stenogrammi mitte; II lugemisele saatmine jääb sildiga Tõenäoline. Punkt 2 (TI-Hüppe õppimistulemused) ikka avaldamata: ametlik leht ütleb umbes 9 000 õpilast ja tulemused 2026 lõpuks. Far-out 23 nõrgad arvud üle kontrollitud. **Kolm parandust nähtavalt:** (1) miinide 92 protsenti ei ole võrreldav humanitaardemineerimise nõudega — vana ÜRO nõue oli 99,6 protsenti ja IMAS nõuab kõigi miinide eemaldamist määratud sügavuseni; lisaks elab maailmas teine, sõltumatu 92 protsenti (Safe Pro, ainult pinnal olevad PFM-1 miinid), mis on mutatsiooni oht. (2) ShakeAlerti 22,6 protsenti ei ole omaniku enda arv, vaid CRS-i ümberloendus omaniku avaldatud toorandmetest: omanik avaldab vea osa, aga möödalaskmise määra arvutab keegi teine. (3) Otsingudrooni 32,7 kuni 12,3 protsenti on autorite endi sõnul uuriv võrdlus ja salvestusplokid on tuletatud kaadritunnustest, mitte teadaolev jaotus. **Tõendi-liigi ennustuse esimene kontroll:** ennustus pidas osaliselt ja sai täpsustuse — müüja võib vea osa avaldada (Copyleaks avaldab täieliku tabeli), aga pealkiri valib tabeli parima rea (0,03 protsenti teadustekstidel kogumäära 0,28 protsendi asemel). Vastuolu korral kehtib see fail.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Miinid: 92 protsenti kinnitus käitaja lehelt, aga standard on 99,6 kuni 100

**Fakt:** Blackthorn AI juhtumiuuring ütleb sama mis fail 103: täpsus on defineeritud keskmise õigesti tuvastatud miinide osakaaluna maastike ja ilmaolude peale, 92 protsenti käsitsi umbes 70 protsendi vastu, töö kestis 30 nädalat, droon katab kuni 10 000 ruutmeetrit päevas käsitsi meeskonna umbes 500 vastu. Nimetajat, miinide arvu, valenegatiivsete määra ega klienti lehel ei ole. See kinnitab faili 103 loenduse: vea osa on avalikustamata.

**Fakt (uus võrdlus):** Humanitaardemineerimise nõue ei ole 92 protsenti. 1990ndatel nõudis ÜRO 99,6 protsendi miinide ja lõhkekehade eemaldamist ja demineerijad pidasid sedagi liiga lõdvaks, sest nemad vastutavad hilisema kahju eest. Kehtiv IMAS (International Mine Action Standards, inglise: rahvusvahelised miinitöö standardid) nõuab kõigi miinide ja lõhkekehade eemaldamist määratud sügavuseni. **Loogika-tuletus:** 92 protsenti tuvastust ei ole maa vabastamine; ta on ainult uuringu kiirendus, mille järel keegi peab ikka iga ruutmeetri läbi käima. Käitaja leht seda piiri ei nimeta ja pealkiri loeb nagu lahendus. Vea osa puudumine ei ole siin ainult statistiline auk, ta varjab töö liiki: sõelumine ei ole puhastamine.

**Fakt (mutatsiooni oht):** Maailmas on teine 92 protsenti samas valdkonnas. Safe Pro AI asutaja kirjutab IEEE Spectrumis, et nende 2019. aasta mudel tuvastas õigesti keskmiselt 92 protsenti PFM-1 miinidest eri keskkondades, aga ainult üht miinitüüpi ja ainult maapinnal olevaid. Kaks eri süsteemi, sama arv, eri tingimus. **Loogika-tuletus:** kui arv rändab ilma tingimuseta, segunevad need kaks üheks. See on faili 96 mutatsiooni mehhanism puhtal kujul: arv jääb, tingimus kaob, omanik vahetub.

## 2. ShakeAlert: omanik avaldab toorandmed, möödalaskmise määra arvutab CRS

**Fakt:** USGS-i enda aruanne (Lux jt, Bulletin of the Seismological Society of America 2024) loendab süsteemi loodud sündmusi: 95 sündmust magnituudihinnanguga vähemalt 4,5, neist 94 päris maavärinad, 7 sisemise definitsiooni järgi valed (kataloogis vastet ei olnud 100 km ja 30 sekundi sees), 3 halvasti lokaliseeritud ja 4 kataloogi sündmust ilma lahendita. CRS-i aruanne R47121 (uuendatud 24.04.2025) loendab teisiti: häire 41-l 53-st kvalifitseeruvast värinast, 7 valesti lokaliseeritud ja 5 alahinnatud magnituudiga, möödalaskmise määr 22,6 protsenti üle süsteemi enda 10 protsendi standardi.

**Parandus failile 103 nähtavalt:** Fail 103 kirjutas, et omanik avaldab oma vea ja 22,6 protsenti on CRS-i loenduses. Täpsem on: omanik avaldab vea osa toorandmetena ja definitsioonidega, aga möödalaskmise määra kui ühe arvu arvutas ja standardiga võrdles CRS. Omaniku enda loendus (95 loodud sündmust) ja CRS-i loendus (53 kvalifitseeruvat värinat) on eri nimetajad: üks loendab süsteemi väljundit, teine maailma. **Loogika-tuletus:** vea osa avaldamine ei ole üks tegu, vaid kolm: toorandmed, definitsioon ja määr. ShakeAlert teeb kaks esimest, kolmanda teeb järelevalvaja. Atlase vea osa väli peaks eristama, milline kolmest on olemas.

## 3. Otsingudroon: 32,7 kuni 12,3 on uuriv võrdlus tuletatud plokkidega

**Fakt:** Eeltrüki arXiv:2611.20127 (esitatud 15.11.2026) abstrakt kinnitab faili 103 arvud: salvestusplokkide väljajätmine langetas saagise fikseeritud valehäire sihi juures 32,7 protsendilt 12,3 protsendile, YOLO11n samade jaotuste juures 54,5 protsenti, läved ületasid uutes kohtades valehäire sihi 1,7–3,4 korda.

**Parandus failile 103 nähtavalt:** Autorid nimetavad seda võrdlust ise uurivaks (exploratory, inglise: uuriv) ja plokid on tuletatud termokaadrite tunnustest, mitte salvestuse tegelik jaotus. Fail 103 kirjutas jaotusest kui teadaolevast asjast. Õige silt: suund on Fakt eeltrüki sees, jaotuse täpsus on Tõenäoline. Lisaks on 32,7 kuni 12,3 väikese, väravaga detektori arv; sama töö maapealne ülekontroll tõstis saagise 44,9 protsendilt 53,7 protsendile. Pealkirja-arv ilma süsteemi osata on poolik.

## 4. Epic: arvud kinnitusid algallikast, parandust ei ole

**Fakt:** Wong jt (JAMA Internal Medicine 2021) arvud on samad mis failis 103: 38 455 hospitaliseerimist, AUC 0,63 Epicu ja Colorado ühiselt raporteeritud 0,76–0,83 vastu, lävel 6 tundlikkus 33 protsenti, positiivne ennustusväärtus 12 protsenti, häire 18 protsendil, mööda 1 709 sepsise juhtu 2 552-st ehk 67 protsenti, ainult 183 juhtu ilma õigeaegse antibiootikumita. **Loogika-tuletus:** kontrollkäik, mis midagi ei paranda, on ka tulemus: välise mõõtja algartikkel on atlase kõige stabiilsem tõendi liik, sest tema vea osa on abstraktis ja nimetaja on registri oma.

## 5. Tõendi-liigi ennustuse esimene kontroll: müüja avaldab vea osa, pealkiri valib rea

Fail 103 ennustus: vea osa olemasolu ennustab tõendi liik — algartikkel ja ametlik aruanne sisaldavad vea osa, käitaja ütlus ja turundusjuhtum mitte. Kontroll otsis vastunäiteid mõlemalt poolt.

**Tõenäoline:** Üks kodeerimine 27 AI-analüütika juhtumiuuringust leidis, et 11 trükib õigsuse arvu ja ainult 3 ütleb, millest see arv on; müüja juhtumiuuringutest (7) trükkis õigsuse 4 ja nimetaja 0. See on teise tegija kodeerimine, mitte algallikas, seepärast silt Tõenäoline. Suund toetab ennustust.

**Fakt (vastunäide, mis ennustust täpsustab):** Copyleaks on müüja ja avaldab vea osa täielikult: metoodikaleht (mudel V11, test 10.09.2026) annab QA-tabeli 326 120 inimtekstiga, valepositiivseid kokku 923 ehk 0,28 protsenti, ridade kaupa 0,01 protsendist õpilasesseedel 0,71 protsendini artiklitel ja blogidel. Aga tootelehe pealkiri on 0,03 protsenti — see on teadustööde rea arv, mitte kogumäär. **Loogika-tuletus:** ennustus tuleb ümber sõnastada. Tõendi liik ennustab, kas vea osa on kusagil olemas. Pealkiri ennustab, milline rida valitakse. Müüja võib olla aus metoodikalehel ja eksitav pealkirjas korraga, ilma ühtki valet arvu kirjutamata. See on tingimuse välja töö: 0,03 ja 0,28 on mõlemad tõesed, eri tingimustel.

**Teooria (uuendatud):** Vea osa asukoht on kolmest kohast koos: kas ta on olemas (tõendi liik), milline rida pealkirja jõuab (omaniku valik) ja kas nimetaja on maailma või süsteemi oma (ShakeAlerti 53 vs 95). Süntees 23 peab need kolm eraldi väljadeks tegema või ühe välja kolme väärtusega.

## Kuumad leiud sellest käigust

1. **Fakt:** Miinide 92 protsenti ei vasta humanitaardemineerimise nõudele (vana ÜRO 99,6 protsenti, IMAS kõik miinid määratud sügavuseni) ja maailmas on teine, sõltumatu 92 protsenti ainult pinnal olevate PFM-1 miinide kohta. Miks oluline: pealkiri varjab töö liiki (sõelumine ei ole puhastamine) ja sama arv kahe süsteemi kohta on mutatsiooni algus.
2. **Fakt:** ShakeAlerti omanik avaldab toorandmed ja definitsioonid, aga 22,6 protsendi möödalaskmise määra arvutas CRS eri nimetajaga (53 kvalifitseeruvat värinat omaniku 95 loodud sündmuse asemel). Miks oluline: vea osa avaldamine on kolm tegu, mitte üks.
3. **Fakt:** Copyleaks avaldab täieliku vea tabeli (0,28 protsenti kokku) ja pealkiri valib parima rea (0,03 protsenti teadustekstidel). Miks oluline: tõendi-liigi ennustus kehtib olemasolu kohta, mitte pealkirja kohta; aus metoodikaleht ja eksitav pealkiri elavad koos.
4. **Fakt:** Otsingudrooni jaotuse langus 32,7 kuni 12,3 protsenti on autorite endi sõnul uuriv võrdlus tuletatud plokkidega. Miks oluline: ka aus eeltrükk vajab tingimuse välja; suund peab, täpsus on laenatud.

## Järgmine järjekord (uuendatud 2026-12-17 00:25 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — ametlik protokoll: kas tingimuse, vea osa ja maksja kohta küsiti.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: tingimus, vea osa, omaniku olek, tõendi liik ja ilma-AI-ta mõõt kohe.
3. **Süntees 23** — vea osa kolm kohta (olemasolu / pealkirja rida / nimetaja omanik) ja vea alamliigid portaali väljadeks.
4. **Far-out 24** — uued nurgad sünteesi 23 reegliga kohe.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Agendikood: eelinfo ja kokulugu.ee kokkuvõte, ametlik stenogramm leidmata: https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-kolmapaevaks-16-detsembriks-3/ ja https://kogulugu.ee/en
- TI-Hüpe: umbes 9 000 õpilast, tulemused 2026 lõpuks: https://tihupe.ee/en/research-and-reviews/
- Miinid, käitaja juhtumiuuring 92 protsenti ilma nimetajata: https://blackthorn.ai/case-studies/landmine-detection-drones/
- Teine 92 protsenti, Safe Pro PFM-1 ainult pinnal, IEEE Spectrum: https://spectrum.ieee.org/ukraine-drones/4-ways-to-sense-danger
- Demineerimise standard 99,6 protsenti ja IMAS: https://en.m.wikipedia.org/wiki/Demining#Bacteria
- ShakeAlerti omaniku aruanne, USGS: https://pubs.usgs.gov/publication/70263400
- ShakeAlerti ümberloendus 41/53 ja 22,6 protsenti, CRS R47121: https://www.congress.gov/crs_external_products/R/PDF/R47121/R47121.18.pdf
- Otsingudrooni eeltrükk, uuriv võrdlus ja tuletatud plokid: https://arxiv.org/abs/2611.20127v1
- Epic sepsise mudel, Wong jt 2021 algallikast: https://www.ovid.com/journals/jaim/abstract/10.1001/jamainternmed.2021.2626~external-validation-of-a-widely-implemented-proprietary
- Juhtumiuuringute nimetaja kodeerimine 3/27, teine tegija: https://indifferentbias.com/analytics/ai-case-study-accuracy-denominator/
- Copyleaksi metoodikatabel 0,28 protsenti vs pealkiri 0,03 protsenti: https://digital-humans.org/trust-and-safety/copyleaks-ai-detector-accuracy/

*Uuendatud: 2026-12-17 00:25 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
