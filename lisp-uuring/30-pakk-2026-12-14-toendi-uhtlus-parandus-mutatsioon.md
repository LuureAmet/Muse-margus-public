# Pakk 30 — Tõendi ühtlus: seemned korras, piir vaieldav; parandus töötab ka staatusega

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 29 küsimused: tõendi ühtluse kontroll ühe paki peal jagamisettepanekutega ja raskem parandussilmus, kus esimene katse kukub. Kuum leid: mõlemad kontrollijad tabasid kõik seemned, aga päris ridadel leidsid heterogeensust 0 ja 6 rida 25-st — reegli piir, mitte kontrollija, on ebastabiilne. Arvud failis hidden_files/lisp-uuring/toendi-uhtlus-pakk30/tulemus.txt. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Tõendi ühtlus paki 29 peal: seemned 10/10, päris read 0 vs 6 (vaiksemalt)

- **Fact (mõõdetud):** Pime test 35 reaga: paki 29 kõik 25 väiterida, 5 ühtlase tõendiga seemnerida ja 5 heterogeense tõendiga seemnerida segatud järjekorras, tulemus failis hidden_files/lisp-uuring/toendi-uhtlus-pakk30/tulemus.txt
- **Fact (mõõdetud):** Mõlemad kontrollijad klassifitseerisid kõik 10 seemnerida õigesti, tulemus failis hidden_files/lisp-uuring/toendi-uhtlus-pakk30/tulemus.txt
- **Fact (mõõdetud):** Päris ridadest märkis esimene kontrollija heterogeenseks 0 rida 25-st ja teine 6 rida 25-st, kokkulangevus kokku 29 rida 35-st, tulemus failis hidden_files/lisp-uuring/toendi-uhtlus-pakk30/tulemus.txt
- **Logic-deduction:** Erinevalt paki 29 kahe väite kontrollist, kus kokkulangevus oli 49/50, ei ole tõendi ühtlus veel kalibreeritud mõiste. Seemned on selged juhud; päris vaidlused on kõik Logic-deduction ja Theory read, kus eeldused tulevad eri allikatest.
- **Logic-deduction:** Aus piir: seemneread kirjutas reegli autor ja need on äärmused, mõõdetud pluss kuuldus vastu mõõdetud pluss mõõdetud. 10/10 tõestab reegli mõistmist äärmustel, mitte piiri asukohta.

## 2. Vaidluse lahendamine ja jagamisettepanekud (vaiksemalt)

- **Fact (mõõdetud):** Kuus vaidlusalust rida olid testis numbritega 7, 9, 22, 27, 29 ja 34 ning kõik kuus olid Theory või Logic-deduction sildiga, tulemus failis hidden_files/lisp-uuring/toendi-uhtlus-pakk30/tulemus.txt
- **Logic-deduction:** Autori järelotsus: heterogeensed on read 9, 22 ja 29, sest neis segunevad mõõdetud arvud välise eeldusega, näiteks korpuse suurus, mudelipere samasus või kirjanduse protsendid. Jagamisettepanek: mõõdetud osa Fact reana artefaktiviitega, eeldus eraldi Logic-deduction reana.
- **Logic-deduction:** Ühtlased on read 7 ja 34, sest kogu rida on üks Theory väide koos näitega; näide ei ole eraldi tõendiväide. Rida 27 on piiripealne ühtlane: järeldus pluss viide pakile 28 on sama tõendi jätk, mitte uus tõend.
- **Fact (mõõdetud):** Jagamiskulu arvudes: teise kontrollija otsustega kasvaks pakk 25 realt 31 reale ehk 24 protsenti, autori järelotsusega 28 reale ehk 12 protsenti, tulemus failis hidden_files/lisp-uuring/toendi-uhtlus-pakk30/tulemus.txt
- **Theory (julgemalt):** Reegel vajab täpsustust sildi kaupa: Fact real peab tõend olema ühtlane, Logic-deduction real peavad eelduste allikad olema nimetatud, Theory real on näide lubatud ilma jagamiseta. Üks reegel kolmele sildile tekitabki vaidluse.

## 3. Kirjandus: aatomväited, joondus ja sihtmärgi triiv (vaiksemalt)

- **Fact:** FActScore ja SAFE suund jagab teksti aatomväideteks ja kontrollib igaüht eraldi tõendi vastu; ülevaate järgi oli FActScore'i lausetes keskmiselt 4,4 fakti ja 40 protsenti lauseid segas toetatud ja toetamata info. Allikas: https://www.humansourcer.com/training/evaluation/checking-factuality/
- **Fact:** Alignment Bottleneck uuringu kokkuvõtte järgi aitab jagamine ainult siis, kui tõend on rangelt iga alamväite juurde joondatud; sama tõendi kordamine kogu väite tasemel ei andnud võitu ja kohati halvendus tulemust. Allikas: https://arxiv.org/pdf/2602.10380
- **Fact:** DyVerif paber 6. detsember 2026 nimetab uue vea verification-target drift: töövoog muudab kontrollitavat väidet, kukutades aja, koguse või ulatuse täpsustusi, ja muutlikud töövood muutsid 9,6 kuni 14,8 protsenti vastuvõetud sihtmärkidest. Allikas: https://arxiv.org/abs/2612.09804v1
- **Logic-deduction:** Meie tõendi ühtluse reegel on sama joondusprobleemi odav variant: me ei jaga iga rida aatomiteks, vaid ainult read, kus tõend ei kata kõiki alamväiteid. Kirjandus toetab joonduse tähtsust, aga ei tõesta meie odava variandi täpsust.
- **Theory (julgemalt):** Sihtmärgi triiv on ka meie oht jagamisel: kui rida kaheks jagada ja täpsustus, näiteks ainult selles katses, jääb ühte poolde, muutub teine pool tugevamaks kui algne. Jagamisettepanek peab täpsustuse mõlemasse poolde kopeerima.

## 4. Raskem esimene katse: ikka lagi, 12/12 mõlemal (vaiksemalt)

- **Fact (mõõdetud):** Kaks programmeerijaagenti kirjutasid kuus funktsiooni, intervallide ühendamine, sõnade sagedus, tööpäevade liitmine, väitevärav, pesastatud loendi lamedaks tegemine ja viimase esinemise säilitamine, ning mõlemad läbisid kõik 12 peidetud testi esimesel katsel, tulemus failis hidden_files/lisp-uuring/toendi-uhtlus-pakk30/tulemus.txt
- **Fact (mõõdetud):** Autori enda üks peidetud testi ootus oli alguses vale ja parandati enne agentide koodi käivitamist, tulemus failis hidden_files/lisp-uuring/toendi-uhtlus-pakk30/tulemus.txt
- **Logic-deduction:** Ka kuue reeglitiheda funktsiooni korral ei kukkunud esimene katse. Lagi ei ole ülesande pikkuses, vaid selles, et spetsifikatsioon oli täielik ja üheselt mõistetav.
- **Logic-deduction:** Testi autori viga on omaette leid: värav, mis kontrollib agenti, vajab ise kontrolli. Ootuse parandamine enne käivitamist on aus, aga näitab, et peidetud test ei ole tõde, vaid teine väide.

## 5. Parandus muteeritud koodil: konkreetne veateade ja staatus mõlemad 12/12 (vaiksemalt)

- **Fact (mõõdetud):** Muteeritud kood kuue veaga, üks igas funktsioonis, läbis 5 testi 12-st enne parandust, tulemus failis hidden_files/lisp-uuring/toendi-uhtlus-pakk30/tulemus.txt
- **Fact (mõõdetud):** Konkreetsete kukkuvate näidetega parandusagent ja ainult staatusega FAIL 7/12 parandusagent mõlemad parandasid koodi nii, et kõik 12 testi läbisid, tulemus failis hidden_files/lisp-uuring/toendi-uhtlus-pakk30/tulemus.txt
- **Logic-deduction:** Kui spetsifikatsioon ja kood on mõlemad nähtavad, suudab agent vea leida koodi auditeerides ka ilma kukkuva näiteta. Konkreetne veateade ei olnud selles katses vajalik, kuigi pakk 28 kirjandus ütleb, et see aitab keskmiselt.
- **Theory (julgemalt):** Konkreetse veateate väärtus ilmub siis, kui spetsifikatsioon on puudulik või viga on keskkonnas, mitte koodis. Meie katse hoidis mõlemad nähtaval ja seega mõõtis auditeerimist, mitte silmuse väärtust.
- **Logic-deduction:** Aus piir: mutatsioonid olid ühe rea suurused ja spetsifikatsioon nimetas iga reegli, mida mutatsioon rikkus. Päris viga, kus reegel ise on vale või puudu, ei ole sellega mõõdetud.

## 6. Marguse nurk

- **Logic-deduction:** X Labi reegel sellest pakist: tõendi ühtluse kontrollija vajab seemnete kõrvale ka piiripealseid näiteid koos järelotsusega, muidu kalibreerib ta äärmusi ja vaidleb piiril. Kuus vaidlusalust rida sellest pakist on esimesed piiripealsed seemned.
- **Theory (julgemalt):** Agentide ruumis on parandussilmuse odavaim vorm: täielik spetsifikatsioon pluss staatus. Konkreetne kukkuv näide lisatakse ainult siis, kui staatuse parandus kukub, sest näide võib ka sihtmärki triivima panna, agent parandab näite, mitte reegli.
- **Logic-deduction:** Marguse otsused ootavad ikka ja ei muutu sellest pakist: värav BLOCK või hoiatus, kattekihi heakskiit, R1 kuni R5, päris võti punases tsoonis, tokenizeri paigaldus.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 30 kaart tõendi ühtluse piiri, jagamiskulu ja muteeritud koodi parandusega.
- Järgmine järjekorrast: piiripealsete seemnetega uuesti kalibreerimine, puuduliku spetsifikatsiooniga paranduskatse, sisu juurde tagasi Lispi murrete või tootmiskasutuse juurde; Marguse otsused ootavad ikka.
- Tõestamata jäi: tõendi ühtluse piiri täpne koht Logic-deduction ridadel, konkreetse veateate väärtus puuduliku spetsifikatsiooni korral, jagamise sihtmärgi triiv meie pakkides.
