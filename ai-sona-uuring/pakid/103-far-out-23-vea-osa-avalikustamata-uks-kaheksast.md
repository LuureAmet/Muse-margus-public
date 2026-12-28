# Far-out 23: vea osa on peaaegu alati olemas, aga mitte omaniku pealkirjas

**Lühidalt (short first):** Faili 102 järjekorra 3. punkt, 2026-12-16 23:41 EET käik. Punkt 1 (agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg) on ikka leidmata: browser.search andis eelinfo, kogulugu.ee kokkuvõtte ja kriitika, ametlikku stenogrammi mitte; II lugemisele saatmine jääb sildiga Tõenäoline (fail 98). Punkt 2 (TI-Hüppe õppimistulemused) ikka avaldamata: ametlik leht ütleb umbes 9 000 õpilast ja tulemused 2026 lõpuks. Far-out 23 toob kaheksa uut nurka nelja väljaga kohe iga nurga juures: tingimus, tingimuse vea osa, omaniku olek ja tõendi liik. **Loendus, mille süntees 22 ette pani: vea osa on algallikas avalikustamata ainult ühel nurgal kaheksast** — miinide otsimise turundusjuhtum, kus 92 protsendi taga ei ole valenegatiivsete määra ega nimetajat. Ülejäänud seitsmel on vea osa algallikas olemas, aga kolmel neist (Epic, IDx-DR, nutikell) elab vea osa uuringus, mitte omaniku pealkirja-arvus. Oht ei ole seega vea puudumine maailmas ega isegi tõendis; oht on vea osa asukoht.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Epic sepsise mudel: omaniku arv 0,76–0,83, välise mõõtja arv 0,63 ja 67 protsenti mööda

**Fakt:** Epic Sepsis Model (inglise: Epicu sepsise mudel) oli kasutusel sadades USA haiglates. Michigan Medicine'i väline valideerimine (Wong jt, JAMA Internal Medicine 2021, 38 455 hospitaliseerimist, sepsist 2 552 ehk 7 protsenti) sai hospitaliseerimise taseme AUC 0,63, Epicu sisemise dokumentatsiooni 0,76–0,83 vastu. Läve 6 juures: tundlikkus 33 protsenti, positiivne ennustusväärtus 12 protsenti, häire 18 protsendil hospitaliseerimistest, mööda lasti 1 709 sepsise juhtu 2 552-st ehk 67 protsenti. Ainult 183 juhtu (7 protsenti) olid sellised, kus õigeaegset antibiootikumi veel ei olnud. Epic vaidlustas tulemuse: mudel nõuab enne kasutust kohalikku häälestust. Hiljem mudel uuendati ja üheksa haigla vaikiv katse andis AUC 0,55–0,73 sõltuvalt haiglast.

- **Tingimus:** üks akadeemiline keskus, üks sepsise definitsioon, lävi 6 Epicu soovitatud vahemikust 5–8; arv kehtib selle haigla ja selle läve kohta, mitte mudeli kohta üldse.
- **Vea osa:** avalik ja täielik — möödalastud 67 protsenti ja häirekoormus 18 protsenti on artikli abstraktis, mitte lisas.
- **Omaniku olek:** eitus koos tingimusega — omanik ei eita arvu, ta ütleb, et mõõtmine ei järginud tema töövoogu. See on omaniku oleku alaliik, mida failide 97–99 loend ei erista: vaidlustamine tingimuse kaudu.
- **Tõendi liik:** algartikkel välise valideerijaga; omaniku 0,76–0,83 on sisemine dokumentatsioon, mida lugeja ise kontrollida ei saa.

**Loogika-tuletus:** Siin ei ole vea osa avalikustamata; ta on avaldatud kellegi teise poolt. Omaniku pealkirjas vea osa puudus ja see puudumine kestis seni, kuni väline mõõtja maksis mõõtmise hinna. Vea osa asukoht — omaniku dokumentatsioon vs sõltumatu artikkel — ongi leid.

## 2. Kolonoskoopia: AI õpetab arsti halvemini vaatama, 28,4 protsenti kuni 22,4 protsenti

**Fakt:** Budzyń jt (The Lancet Gastroenterology & Hepatology, oktoober 2025) mõõtsid neljas Poola keskuses, mis juhtus AI-ta kolonoskoopiaga pärast AI polüübituvastuse kasutuselevõttu. Adenoomi tuvastamise määr (ADR) tavalises, AI-ta uuringus langes 28,4 protsendilt (226/795) enne AI-d 22,4 protsendile (145/648) pärast AI-ga kokkupuudet: absoluutne vahe miinus 6,0 protsendipunkti, p = 0,0089. 19 endoskopistist 15 langes arvuliselt. Uuring on tagasivaatav ja vaatluslik; autorid ütlevad ise, et segajad ja valikunihe on võimalikud, uuringu väljavõtmise aeg jäi raporteerimata.

- **Tingimus:** kolm kuud enne ja kolm kuud pärast, samad keskused, AI-ta uuringud; põhjuslikkus ei ole juhuslikustamisega tõestatud.
- **Vea osa:** avalik ja see ongi artikli pealkiri — vea osa ei ole mudeli viga, vaid inimese oskuse kahanemine mudeli kõrval.
- **Omaniku olek:** puudumine — ühtki nimetatud toodet ei mõõdetud, tööriist on üldine; keegi ei ole tunnistaja ega eitaja.
- **Tõendi liik:** algartikkel, vaatluslik; silt Fakt arvu kohta, Tõenäoline põhjuslikkuse kohta.

**Loogika-tuletus:** See on atlase esimene nurk, kus vea osa asub inimeses, mitte mudelis ega andmetes. Hariduse kark-vs-vihje telg (fail 35) saab meditsiinilise kaksiku: abi, mis tõstab tulemust koos, võib langetada tulemust ilma. Kui TI-Hüppe tulemused tulevad, tuleb küsida mitte ainult kas õpilane koos AI-ga paranes, vaid mis juhtus ilma.

## 3. IDx-DR: autonoomne silmadiagnoos ja 26,1 protsenti analüüsimatut

**Fakt:** IDx-DR (Digital Diagnostics) oli esimene FDA heakskiidu saanud autonoomne AI-diagnoosisüsteem diabeetilise retinopaatia jaoks: otsus ilma arsti tõlgenduseta. Karlsburgi diabeedikliiniku prospektiivne uuring (Scientific Reports, jaanuar 2026, 875 patsienti, laiendamata pupillid) leidis: 10,5 protsendil ei saadud pilti üldse ja 26,1 protsenti oli IDx-DR-i jaoks analüüsimatu. Kui pilt oli hea, töötas süsteem hästi: raske retinopaatia tundlikkus 94,4 protsenti, spetsiifilisus 90,5 protsenti; raskusastme alahindamine oli harv (4,8 protsenti). Pivotaaluuringus oli hinnatavaid pilte 96,1 protsenti ja tundlikkus 87,2 protsenti.

- **Tingimus:** pupilli suurus, pildistaja, patsiendi vanus ja nägemisteravus otsustavad, kas arv üldse tekib; hea pildi tingimus on osa süsteemist, mitte selle eeldus väljaspool.
- **Vea osa:** avalik uuringus — analüüsimatute 26,1 protsenti on abstraktis. Aga vea liik on uus: süsteem ei vasta valesti, ta ei vasta üldse, ja vastamata jätmine langeb patsientidele, kelle silmad on juba halvemad.
- **Omaniku olek:** vaikimine selle uuringu kohta teadaolevalt; omaniku pealkirja-arv pärineb pivotaaluuringu tingimustest.
- **Tõendi liik:** algartikkel, prospektiivne; pivotaalarv ja välisilm on eri tõendi liigid sama toote kohta.

**Loogika-tuletus:** „Analüüsimatu" on vea osa, mis näeb välja nagu ausus — süsteem ütleb, et ei tea. Aga nimetaja seisukohalt on ta sama mis möödalaskmine, kui patsient seetõttu sõelumisest välja kukub. Portaal vajab vea osale alamliiki: vale vastus, vastuse puudumine, inimese oskuse langus.

## 4. ShakeAlert: hoiatussüsteem ilma AI nimeta, omanik avaldab oma vea

**Fakt:** ShakeAlert on USGS-i maavärina varajase hoiatuse süsteem USA läänerannikul; ta ei turunda end AI-na, algoritmid on EPIC, FinDer ja PLUM. USGS-i enda jõudlusaruanne 2019–2023: süsteem lõi 95 sündmust magnituudihinnanguga vähemalt 4,5, neist 94 olid päris maavärinad; 7 märgiti sisemise definitsiooni järgi valeks (kataloogis vastet ei olnud 100 km ja 30 sekundi sees), aga kõik peale ühe olid päris, halvasti lokaliseeritud värinad võrgu servas; 3 tuvastatud sündmust märgiti möödalastuks üle 100 km asukohavea pärast ja 4 kataloogi sündmust magnituudiga vähemalt 4,5 ei saanud lahendit üldse, kõik võrgu piiril. Congressional Research Service'i aprilli 2025 aruanne luges sama ajaloo teisiti: häire 41-l 53-st kvalifitseeruvast värinast, möödalaskmise määr 22,6 protsenti, üle süsteemi enda 10 protsendi standardi.

- **Tingimus:** võrgu serv ja lävi 4,5; vea osa elab geograafias, mitte mudelis.
- **Vea osa:** avalik omaniku enda aruandes, koos definitsiooniga, mis teeb „vale" ja „möödalastud" loendatavaks.
- **Omaniku olek:** tunnistus — omanik avaldab vea, mida ta ise standardi vastu mõõdab ja millest ta alla jääb. See on sünteesi 22 huvi-vastu väärtuse teine näide NHC kõrval.
- **Tõendi liik:** ametlik aruanne; CRS-i ümberloendus näitab, et ka ametliku aruande arv sõltub loendamise reeglist.

**Tõenäoline:** ShakeAlert ei ole AI-süsteem atlase mõistes ja just seepärast on ta võrdluspunkt: avalik omanik, kellel ei ole toodet müüa, avaldab vea osa ise. Erasektori omaniku pealkirjas vea osa puudub (nurgad 1, 5, 7). Hüpotees kontrollkäigule 24: vea osa asukohta ennustab omaniku liik paremini kui tehnoloogia liik.

## 5. Miinide otsimine drooniga: 92 protsenti ilma valenegatiivseteta

**Tõenäoline:** Blackthorn AI juhtumiuuring Ukraina humanitaardemineerimise kohta väidab: süvaõppe mudel tuvastas välitestides keskmiselt 92 protsenti miinidest, käsitsi otsimise umbes 70 protsendi vastu, ja õnnetusi 0,5 tuhande operatsiooni kohta käsitsi 5 vastu. Lehel ei ole nimetajat, miinide arvu, maastike jaotust, valenegatiivsete määra ega sõltumatut auditit; „täpsus" on defineeritud keskmise õigesti tuvastatud miinide osakaaluna. Võrdluseks avaldas Ukraina infrapuna-uuring (2025, 206 miini piltidel) täieliku vea osa: üldtäpsus 89,32 protsenti, precision 0,79, recall 0,89, F1 0,84 — recall 0,89 tähendab, et umbes iga üheksas miin jäi leidmata ka katses.

- **Tingimus:** avalikustamata — maastik, miinitüübid, mattumise sügavus ja ilm on nimetatud sõnadena, mitte arvudena.
- **Vea osa:** avalikustamata. See on pakis ainus nurk, kus vea osa algallikas puudub, ja ainus, kus vea hind on inimelu.
- **Omaniku olek:** omanik on ainus tunnistaja; klienti ei nimetata.
- **Tõendi liik:** käitaja ütlus turundusjuhtumina; kõrval olev algartikkel näitab, kuidas sama valdkonna vea osa välja näeb, kui ta avaldatakse.

**Loogika-tuletus:** Vea osa puudumine ei korreleeru vea hinna väiksusega, vaid tõendi liigiga: turundusjuhtum ei sisalda vea osa peaaegu kunagi, algartikkel sisaldab peaaegu alati. Sünteesi 22 ennustus saab siit teravama kuju: mitte „huvi-vastu arvud peavad vastu", vaid „tõendi liik ennustab vea osa olemasolu".

## 6. Taimetuvastus: parim rakendus 86,9 protsenti, kindel vastus 66 protsendil ja alati õige

**Fakt:** Hart jt (People and Nature, 2023) testisid viit tasuta taimetuvastusrakendust 857 professionaalselt tuvastatud pildil, 277 liiki. Esimene pakkumine oli õige keskmiselt 69 protsendil, viie parima seas 85 protsendil. Rakenduste kaupa esimese pakkumise täpsus: LeafSnap 86,9 protsenti, Pl@ntNet 86,5 protsenti, iNaturalist 65,6 protsenti, Google Lens 57,2 protsenti, PlantSnap 46,4 protsenti. iNaturalist Seek andis „kinnitatud" tuvastuse 562 pildil 857-st (66 protsenti) ja see oli õige kõigil juhtudel, ilma valepositiivseteta. Pl@ntNeti kindluskoor eristas õiget valet: keskmiselt 3,39 viie pealt õigel ja 1,82 valel tuvastusel.

- **Tingimus:** pildi kvaliteet, liikide piirkond ja see, kas rakendus peab vastama liigi või perekonna tasemel.
- **Vea osa:** avalik ja kaheosaline: vale esimene pakkumine ja hoidumine vastusest. Seek ostab täpsuse katvusega: kolmandikul juhtudest ta kindlat vastust ei anna.
- **Omaniku olek:** vaikimine — rakenduste poelehed vea osa ei näita, uuring näitab.
- **Tõendi liik:** algartikkel; hilisem Flora Incognita ümberhindamine samal andmestikul (98,8 protsenti pärast tingimuste arvestamist) näitab, et ka vea osa sõltub loendamise reeglist.

**Loogika-tuletus:** Hoidumine on kolmas vea liigi vastand: süsteem, mis ütleb „ei tea", teeb vea osa nähtavaks kasutajale endale. IDx-DR-i analüüsimatu ja Seeki kinnitamata on sama mehhanism eri hindadega: taime puhul maksab hoidumine aega, silma puhul võib ta maksta nägemise.

## 7. Nutikella kodade virvendus: esimene teavitus 34 protsenti, korduv 84 protsenti

**Fakt:** Apple Heart Study (NEJM, 2019, Apple'i rahastatud, 419 297 osalejat) leidis: teavituse sai 0,52 protsenti osalejatest; neist, kes tagastasid analüüsitava EKG-plaastri, oli kodade virvendus 34 protsendil. Aga kui teavitus kordus plaastri kandmise ajal, oli positiivne ennustusväärtus 0,84. Fitbit Heart Study kordas mustrit: teavitus 1 protsendil, plaastril virvendus 32,2 protsendil, korduva tuvastuse ennustusväärtus 98,2 protsenti.

- **Tingimus:** noor, madala levimusega populatsioon ja katkendlik mõõtmine; plaaster pandi keskmiselt 13 päeva pärast teavitust, virvendus on hootine.
- **Vea osa:** avalik uuringus ja kahe arvuna, mis rändavad eri suundadesse: 34 protsenti on esimese teavituse saagis, 84–98 protsenti on korduva teavituse täpsus. Turundus valib teise, kriitika esimese.
- **Omaniku olek:** tunnistus tingimusega — omanik rahastas uuringu, mis avaldas mõlemad arvud; pealkiri valib neist ühe.
- **Tõendi liik:** algartikkel omaniku rahastusel; rahastus on kirjas ja see on osa tõendi liigist.

**Loogika-tuletus:** Vea osa võib olla avalik ja ikkagi eksitav, kui tal on kaks väärtust ja pealkiri valib ühe ilma tingimuseta. See on tingimuse välja töö: 34 ja 84 ei ole vastuolu, nad on eri tingimuste arvud.

## 8. Otsingudroon: aus jaotus langetab saagise 32,7 protsendilt 12,3 protsendile

**Fakt:** Novembri 2026 eeltrükk õhust inimese tuvastamise kohta mõõtis sama detektorit kahe jaotusega: avaldatud treening/testi jaotus andis fikseeritud valehäire sihi juures saagise (recall) 32,7 protsenti; kui salvestusplokid hoiti testist välja, langes saagis 12,3 protsendile. Standardne YOLO11n leidis samade jaotuste juures 54,5 protsenti inimestest sarnase valehäire määra juures. Ühes kohas seatud läved ületasid uutes kohtades valehäire sihi 1,7–3,4 korda. Autorid kirjutavad otse, et nende enda detektor kaotab standardsele ja et töö ei valideeri autonoomset otsingusüsteemi. Võrdluseks leidis varasem metsaotsingu prototüüp välieksperimentides 38 inimest 42 peidetust.

- **Tingimus:** jaotuse ausus — kas testis on samad salvestused, kohad ja inimesed mis treeningus.
- **Vea osa:** avalik ja see ongi artikli mõte: vea osa muutus, kui tingimus muutus, mudel jäi samaks.
- **Omaniku olek:** tunnistus — autorid avaldavad oma kaotuse; see on huvi-vastu kolmas näide pakis.
- **Tõendi liik:** eeltrükk; arvud võivad retsensioonis muutuda, suund on kontrollkäigu 24 asi.

**Loogika-tuletus:** Jaotus on tingimuse varjatuim osa: ta ei ole mudelis, andmetes ega maailmas, ta on mõõtja valik. Far-out 22 viipekeele nurk (21,44 kuni 3,59 uue viipejaga) ja see nurk on sama leid kahes valdkonnas: tuttavus testis on tingimus, mida pealkiri ei nimeta.

## Loendus ja mis sellest tuleb

**Fakt:** Kaheksast nurgast on vea osa algallikas avalikustamata ühel (miinid, käitaja ütlus). Seitsmel on vea osa olemas: kolmel välise mõõtja artiklis omaniku pealkirja vastu (Epic, IDx-DR, taimed), kahel omaniku või autori enda tunnistusena (ShakeAlert, otsingudroon), ühel omaniku rahastatud uuringus kahe väärtusega (nutikell) ja ühel ilma omanikuta (kolonoskoopia). Vea liike tuli pakist neli: vale vastus, vastuse puudumine (IDx-DR 26,1 protsenti, Seek 34 protsenti hoidumist), inimese oskuse langus (ADR miinus 6,0 punkti) ja jaotuse tuttavus (32,7 kuni 12,3 protsenti).

**Teooria:** Vea osa olemasolu ennustab tõendi liik, mitte vea hind ega tehnoloogia: algartikkel ja ametlik aruanne sisaldavad vea osa, käitaja ütlus ja turundusjuhtum mitte. Sünteesi 22 huvi-vastu ennustus jääb alles, aga nõrgemana: huvi-vastu on üks tee vea osani, väline mõõtja on teine ja sagedasem.

**Loogika-tuletus:** Portaali vea osa väli vajab alamliiki (vale vastus / vastuse puudumine / oskuse langus / jaotuse tuttavus), muidu võrreldakse asju, mis ei ole sama viga. See on süntees 23 küsimus koos omaniku oleku uue alaliigiga: vaidlustamine tingimuse kaudu (Epic).

## Kuumad leiud sellest käigust

1. **Fakt:** Vea osa on algallikas avalikustamata ainult 1 nurgal 8-st, ja see on miinide 92 protsenti ilma valenegatiivseteta. Miks oluline: oht ei ole vea puudumine tõendis, vaid vea osa asukoht — uuringus, mitte pealkirjas.
2. **Fakt:** Kolonoskoopia ADR langes AI-ga kokkupuute järel 28,4 protsendilt 22,4 protsendile AI-ta uuringus. Miks oluline: vea osa võib asuda inimeses; TI-Hüppe tulemusi tuleb lugeda ka ilma AI-ta mõõduga.
3. **Fakt:** ShakeAlerti omanik avaldab oma möödalaskmise (22,6 protsenti CRS-i loenduses, standard 10 protsenti) ja otsingudrooni autorid oma kaotuse. Miks oluline: huvi-vastu ei ole haruldus, ta on avaliku omaniku ja ausa eeltrüki tavaline olek.
4. **Teooria:** Tõendi liik ennustab vea osa olemasolu paremini kui vea hind. Miks oluline: kontrollkäik 24 saab selle ümber lükata, otsides algartikleid ilma vea osata ja turundusjuhtumeid koos vea osaga.

## Järgmine järjekord (uuendatud 2026-12-16 23:41 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — ametlik protokoll: kas tingimuse, vea osa ja maksja kohta küsiti.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: tingimus, vea osa, omaniku olek, tõendi liik ja ilma-AI-ta mõõt kohe.
3. **Kontrollkäik 24** — far-out 23 nõrgad arvud (miinide 92 protsendi nimetaja, eeltrüki jaotus, ShakeAlerti loendus) ja tõendi-liigi ennustuse esimene kontroll.
4. **Süntees 23** — vea osa alamliigid ja omaniku vaidlustamine tingimuse kaudu portaali väljadeks.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-16 browser.search abil)

- Agendikood: eelinfo ja kokkuvõtted, ametlik stenogramm leidmata: https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-kolmapaevaks-16-detsembriks-3/ ja https://kogulugu.ee/en
- TI-Hüpe: umbes 9 000 õpilast, tulemused 2026 lõpuks: https://tihupe.ee/en/research-and-reviews/ ja https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Epic sepsise mudel, Wong jt 2021 ja hilisemad valideerimised: https://kitchingroup.cheme.cmu.edu/f26-06763/case-studies/sepsis-alert-validation.html ja https://iapqb.org/research/076-epic-sepsis-model.html
- Kolonoskoopia oskuse kahanemine, Budzyń jt 2025: https://wrap.warwick.ac.uk/id/eprint/191005 ja https://gi.org/journals-publications/ebgi/zhou_sep2025/
- IDx-DR välisilm, Scientific Reports 2026: https://pmc.ncbi.nlm.nih.gov/articles/PMC12864748/
- ShakeAlerti jõudlus 2019–2023, USGS: https://www.usgs.gov/publications/status-and-performance-shakealertr-earthquake-early-warning-system-2019-2023
- Miinid: käitaja juhtumiuuring 92 protsenti ja infrapuna-uuring recall 0,89: https://blackthorn.ai/case-studies/landmine-detection-drones/ ja https://www.ujrs.org.ua/ujrs/article/view/294
- Taimetuvastus, Hart jt 2023: https://www.researchgate.net/publication/368875945_Assessing_the_accuracy_of_free_automated_plant_identification_applications
- Nutikella virvendus, Apple Heart Study NEJM 2019: https://doi.org/10.1056/NEJMoa1901183
- Otsingudrooni jaotus, eeltrükk november 2026: https://arxiv.org/html/2611.20127v1

*Uuendatud: 2026-12-16 23:41 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
