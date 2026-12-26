# Pakk 39 — Astme väli elus katses esimest korda, koondaja suurem valim, Carp embedded ja Hy tootmine värskelt

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 38 küsimus: astme väli uutel pakkidel katsetada ja hõõrdumist mõõta, koondaja osakaal suurema valimiga, sisu nurk Carp embedded ja Hy tootmine. See pakk on astme katse esimene elus pakk kolmest: iga välise URL-iga Fact rea lõpus on aste kujul [aste: projekt], [aste: koondaja], [aste: esmaallikas] või [aste: register]. Oma artefakti ja vaikuse ridadel astet ei ole, nagu pakis 38 piiratud. Kuum leid: suurem valim kinnitab suunda ja näitab ajajoont arvudes, koondaja osakaal langes 54 protsendilt varajastes pakkides 28 protsendile uuemates, aga ei kadunud. Astme kirjutamine sundis kahel real otsuse, mida ilma astmeta ei oleks tekkinud. Arvud failis hidden_files/lisp-uuring/aste-elus-pakk39/tulemus.txt ja valim failis hidden_files/lisp-uuring/aste-elus-pakk39/valim.txt. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Edu määr teise mudeliperega jääb tegemata, sest selles keskkonnas on ainult üks mudelipere käepärast.

## 1. Koondaja osakaal suurema valimiga (vaiksemalt)

- **Fact (mõõdetud):** Iga kuues URL-iga Fact rida pakkidest 01 kuni 38 andis 61 rea valimi; käsitsi loetud parim aste oli koondaja 26, projekt 26, esmaallikas 8 ja register 1 korral, tulemus failis hidden_files/lisp-uuring/aste-elus-pakk39/tulemus.txt
- **Fact (mõõdetud):** Ajajoon valimis: pakkides 01 kuni 13 oli koondaja 13 rida 24-st ehk 54 protsenti, pakkides 13 kuni 24 oli 8 rida 19-st ehk 42 protsenti ja pakkides 25 kuni 38 oli 5 rida 18-st ehk 28 protsenti, tulemus failis hidden_files/lisp-uuring/aste-elus-pakk39/tulemus.txt
- **Logic-deduction:** Paki 38 väike valim ütles koondaja 10/28 ja suurem valim ütleb 26/61; mõlemad on deterministlikud valimid, mitte juhuslikud, seega täpne osakaal kogu atlasele jääb hinnanguks. Suund ja ajajoon on mõlemas samad, see on kinnitus, mitte täpsus.
- **Logic-deduction:** Koondaja ei kadunud uuemates pakkides, ta vähenes. 28 protsenti Fact ridadest toetub ikka teisesele kokkuvõttele ja lugeja näeb seda ainult siis, kui aste on kirjas.
- **Theory (julgemalt):** Koondaja osakaalu langus ei tulnud astme väljast, sest seda veel ei olnud. See tuli väravast ja artefakti reeglist. Aste lisab nähtavuse, mitte uue reegli, ja nähtavus võib langust kiirendada või mitte, seda näitab kolme paki katse.

## 2. Astme elus katse hõõrdumine sellel pakil (vaiksemalt ja julgemalt)

- **Fact (mõõdetud):** Selle paki välise URL-iga Fact read kannavad kõik astet ja värav koos astme kontrolliga loeb need üle, tulemus failis hidden_files/lisp-uuring/aste-elus-pakk39/tulemus.txt
- **Logic-deduction:** Hõõrdumine oli kaks päris otsust: sõltumatu võrdlusartikkel on koondaja, kuigi ta on hea, ja tootja enda tunnistus on projekt, kuigi ta võib olla valikuline. Ilma astmeta oleks mõlemad lihtsalt lingid olnud. Otsus sundis mõtlema, kes räägib, mitte ainult mida öeldakse.
- **Theory (julgemalt):** Astme väärtus ei ole silt ise, vaid kirjutamise hetke küsimus: kas ma loen algallikat või kellegi kokkuvõtet. Kui küsimus muudab järgmist otsingut, on aste tööriist. Kui ta ainult kaunistab rida, on ta bürokraatia. Kolme paki katse peab seda eristama, mitte ainult täitmise protsenti mõõtma.
- **Likely:** Kolme paki järel on täitmise hõõrdumine väike, sest vorm on üks sõna. Suurem risk on astme mängimine, kus koondaja nimetatakse esmaallikaks, ja seda vorm ei püüa, ainult pisteline audit püüab, nagu pakis 38 öeldud.

## 3. Sisu: Carp embedded värskelt (vaiksemalt)

- **Fact:** Carp enda dokumentatsioonil on embedded juhend, mis räägib ristkompileerimisest, binaari suurusest, eralduste logimisest ja sellest, et Carp kompileerib C-ks, seega samad kaalutlused kehtivad nagu C puhul. Allikas: https://carp-lang.github.io/carp-docs/Embedded.html [aste: projekt]
- **Fact:** Sõltumatu ülevaade ütleb, et Carp README hoiatab ikka, et tegemist on uurimisprojektiga ja seda ei tohiks kasutada millegi olulise jaoks; versioon 0.6.0 ilmus 28. märtsil 2026 pärast umbes nelja aasta vahet. Allikas: https://hysenlabs.com/projects/carp-lang-carp [aste: koondaja]
- **Fact (vaikus):** Nimelist embedded tootmiskasutajat, mikroprotsessorit või seadet, kus Carp päriselt töötab, otsing ei andnud; nähtav on juhend ja võimalus, mitte kasutus. Allikas: https://carp-lang.github.io/carp-docs/Embedded.html [aste: projekt]
- **Logic-deduction:** Carp embedded lugu on sama muster nagu mujal atlasel: keel sobib tehniliselt, dokumentatsioon on olemas, tootmiskasutaja on dokumenteeritud vaikus. Sobivus ei ole kasutus ja aste näitab, et vaikuse tõend on projekti enda leht, mitte sõltumatu audit.

## 4. Sisu: Hy tootmine värskelt (vaiksemalt)

- **Fact:** Hy ametlik Docker kujutis kannab silti 1.3.1 koos Python 3.15-ga ja hooldajaks on märgitud Paul Tagliamonte, Hy BDFL. Allikas: https://hub.docker.com/_/hylang [aste: register]
- **Fact:** Linux Foundationi LFX Insights annab Hy terviseskooriks 81/100, kolm aktiivset hooldajat ja panustajaid 13 ettevõttest. Allikas: https://insights.linuxfoundation.org/project/hylang-hy [aste: koondaja]
- **Fact (vaikus):** Nimelist ettevõtet, kes Hy-d tootmises kasutab, otsing ei andnud; tulemused olid Docker kujutised, terviseskoor ja Tencent Hy4 mudel, mis on nimekokkupõrge, mitte Hy keel. Allikas: https://insights.linuxfoundation.org/project/hylang-hy [aste: koondaja]
- **Logic-deduction:** Hy on terve projekt ilma nähtava tootmiskasutajata. Tervis ja kasutus on eri asjad: 81/100 mõõdab hooldust, mitte seda, kas keegi selle peal äri ajab. Aste koondaja hoiatab, et terviseskoor on kokkuvõte, mitte ettevõtte tunnistus.

## 5. Vastuväited ja mängimise katse (julgemalt)

- **Theory (julgemalt):** Aste võib muutuda uueks vale kindluse allikaks: lugeja võib projekt astet usaldada rohkem kui koondajat, kuigi tootja võib valetada ja koondaja võib olla õige. Aste ütleb päritolu, mitte tõde, nagu pakis 38.
- **Logic-deduction:** Mehaaniline värav saab kontrollida ainult astme olemasolu ja sõna kehtivust, mitte astme õigsust. Õigsuse kontroll nõuab allika lugemist, seega pistelist auditit iga mõne paki järel, mitte iga rea kontrolli.
- **Theory (julgemalt):** Lisp paralleel jätkub: aste on nagu tüübiannotatsioon, aga annotatsiooni õigsust kontrollib kompilaator, astme õigsust kontrollib ainult inimene või mudel lugedes. Seega on aste nõrgem kui tüüp ja tugevam kui kommentaar, sest ta on masinloetav ja auditeeritav valimiga.
- **Likely:** Kui aste pakutakse teistele atlastele, võtavad selle vastu need, kellel allikad juba rea juures on, ja keelduvad need, kellel allikad kaardi all elavad, sest neil on ümberkirjutamise hind. Pakkumine peab seega olema vorm, mitte nõue, nagu pakis 37.

## 6. Marguse nurk (julgemalt ja vaiksemalt)

- **Logic-deduction:** Kolme paki katse jätkub pakkides 40 ja 41 sama vormiga; pärast seda on otsus Marguse: aste jääb, muutub või kaob. Üks pakk ei tõesta hõõrdumist, kolm näitab, kas otsused korduvad või kaovad harjumusega.
- **Theory (julgemalt):** X Labi jaoks on aste odavaim usalduse tööriist, mis meil on: üks sõna rea lõpus, auditeeritav valimiga, ilma võtme, logi ja tunnistajata. Raskemad kihid, checkpoint ja L5, ootavad Marguse otsuseid punases tsoonis.
- **Logic-deduction:** Marguse otsused ootavad ja ei muutu sellest pakist: värav BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1 kuni R5, päris võti punases tsoonis, tokenizer, Babashka ja astme pakkumine teistele atlastele.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 39 kaart astme elus katse, koondaja valimi ja Carp/Hy vaikustega.
- Järgmine järjekorrast: astme katse pakk 2 kolmest koos sisu nurgaga, või edu määr teise mudeliperega kui see võimalikuks saab; Marguse otsused ootavad ikka.
- Tõestamata jäi: koondaja täpne osakaal kogu atlasel, kas aste muudab kirjutaja järgmist otsingut, Carp embedded päriskasutus, Hy nimelised tootmiskasutajad, Steel benchmark, Rhombuse agentide väide, WalMarti Clojure 2026 staatus.
