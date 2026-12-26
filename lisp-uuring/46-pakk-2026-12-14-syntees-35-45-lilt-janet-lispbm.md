# Pakk 46 — Süntees pakkidest 35 kuni 45, Lilt mitte Jilt, Janet ettevõttevaikus on disain, LispBM teine kodu

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 45 küsimused: süntees 35 kuni 45, LispBM 0.41.0 kuupäev, Janet nimeline ettevõte, Lilt või Jilt õige nimi, reeglitekogumi sulgemine ratifitseerimise osana. Kuum leid: Lilt on õige nimi esmaallikast, Jilt on koondaja viga, mis elab Wikipedias edasi. Teine leid: Janet ettevõttevaikus ei ole juhus, autor ütleb ise, et korporatiivset huvi ei ole ja keel on valmis. Kolmas: LispBM-il on teine püsivarakodu, ESCargot, seega VESC ei ole ainus. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Süntees arvudes: vaikus sai põhileiuks (käivitatud)

- **Fact (mõõdetud):** Pakid 35 kuni 45 on 11 faili, 312 sildiga väidet, Fact 160, Logic-deduction 90, Theory 54, Likely 8 ehk 2,56 protsenti, sõnu 13015. Tulemus: hidden_files/lisp-uuring/syntees2-pakk46/tulemus.txt
- **Fact (mõõdetud):** Vaikust mainivaid väiteridu on pakkides 35 kuni 45 kokku 45, pakkides 25 kuni 34 oli neid 16, vastuoluread vastavalt 11 ja 9. Tulemus: hidden_files/lisp-uuring/syntees2-pakk46/tulemus.txt
- **Fact (mõõdetud):** Kõik pakid 35 kuni 45 läbivad värava PASS ilma block ja warn ridadeta, kogu atlasel pakid 01 kuni 45 on 38 PASS ja 8 vana BLOCK pakki. Tulemus: hidden_files/lisp-uuring/syntees2-pakk46/tulemus.txt
- **Fact (mõõdetud):** Astme märge on 96 väitereal, projekt 43, koondaja 37, esmaallikas 11, register 5, aste algas pakist 39 ja katab ainult väliseid Fact ridu. Tulemus: hidden_files/lisp-uuring/syntees2-pakk46/tulemus.txt
- **Logic-deduction:** Sünteesi peamine muutus ei ole uus murre, vaid leiutüüp: üheteistkümne paki jooksul sai dokumenteeritud vaikusest põhileid ja tootmiskaart sai neli lahtrit, nimeline tootmine, üksikisiku tootmine, nähtamatu tootmine ja vaikus. Pakk 35 kaart oli veel jah ja ei.
- **Theory (julgemalt):** Kui vaikus on põhileid, siis atlase väärtus ei ole vastuste hulk, vaid see, et iga vaikus on dateeritud ja skaalaga. Vaikus ilma kuupäevata vananeb märkamatult, vaikus kuupäevaga on kontrollitav.

## 2. Lilt, mitte Jilt: koondaja viga elab edasi (vaiksemalt)

- **Fact:** dang kirjutab Hacker Newsis, et Arc JS versioon on Lilt ja Common Lisp versioon on Clarc, astmed arc0 ja arc1 ehitati selleks. Allikas: https://news.ycombinator.com/item?id=21550123 [aste: esmaallikas]
- **Fact (vastuolu):** Wikipedia nimetab sama JS versiooni Jilt ja ütleb, et novembris 2019 oli kaks lisaimplementatsiooni, Jilt JS-le ja Clarc Common Lispile. Allikas: https://en.wikipedia.org/wiki/Arc_(programming_language) [aste: koondaja]
- **Logic-deduction:** Esmaallikas võidab: õige nimi on Lilt, Jilt on koondaja trükiviga või ümbernimetamise jälg, millele esmaallikat ei leitud. Pakk 45 vastuolu lahenes astme kasuks, koondaja rida oli nõrgem.
- **Logic-deduction:** See on astme välja esimene otsustav kasutus: ilma astmeta oleksid kaks nime võrdsed, astmega on üks esmaallikas ja teine koondaja. Aste ei ole kaunistus, aste otsustab vastuolu.
- **Theory (julgemalt):** Koondaja vead ei sure, need kopeeritakse edasi, kuni keegi esmaallikat loeb. Meie kattekiht pakist 16 on sama töö: viga jääb nähtavaks, parandus tuleb kõrvale, originaali ei kustutata.

## 3. Janet: ettevõttevaikus on autori disain (vaiksemalt)

- **Fact:** Janet autor bakpakin ütleb 2025. aasta detsembri intervjuus, et Janet ei ole kaubanduslik ettevõtmine, korporatiivset huvi ei ole ja eesmärk on kasulik Lisp C rakenduste skriptimiseks. Allikas: https://alexalejandre.com/interviews/interview-with-bakpakin/ [aste: projekt]
- **Fact:** Samas intervjuus ütleb autor, et Janet on ühes mõttes valmis, suured muudatused vajaksid uut projekti ja Janet 2 ei tule ilmselt kunagi. Allikas: https://alexalejandre.com/interviews/interview-with-bakpakin/ [aste: projekt]
- **Fact (vaikus):** Nimelist ettevõtet, kes Janetit tootmises kasutaks, ei leidunud ka selles otsingus, leitud tootmine jääb üksikisikute ja väikeste projektide tasemele nagu pakis 45. Allikas: https://alexalejandre.com/interviews/interview-with-bakpakin/ [aste: projekt]
- **Logic-deduction:** Vaikus sai põhjuse: keel, mille autor ei müü ja ei kasva, ei saa ettevõtte nime. Tootmiskaardi vaikuse lahter jaguneb kaheks, vaikus hoolimata müügist ja vaikus müügi puudumise tõttu, teine on stabiilne, esimene on hoiatus.
- **Theory (julgemalt):** Valmis keel on agentkeelele hea eeskuju: väike tuum, 13 erivormi intervjuu järgi, ja keeldumine kasvada. Marguse väidete vorm peaks samuti ühel päeval valmis olema, mitte igavesti paisuma.

## 4. LispBM: 0.41.0 on tag, kuupäev ikka vaikus, teine kodu ESCargot (vaiksemalt)

- **Fact:** LispBM dokumentatsiooni tabel ütleb, et testiraportid kehtivad GitHubi sama numbriga tagitud seisudele, viimane rida on 0.41.0 ja selle all 0.40.0 GC stacki parandusega. Allikas: https://www.lispbm.com/documentation.html [aste: projekt]
- **Fact (vaikus):** Versioonide 0.39.0 kuni 0.41.0 kuupäevi selles otsingus ei leidunud, changelog leht näitab ikka viimasena 0.38.0 kuupäevaga 11. juuli 2026, kuupäevade vaikus püsib. Allikas: http://www.lispbm.com/cdocs/html/changelog.html [aste: projekt]
- **Fact:** ESCargot püsivara käsiraamat ütleb, et LispBM on vaikimisi skriptimootor mõlemas ESCargot püsivaras, nagu VESC püsivaras, ja see on Joel Svenssoni keel. Allikas: https://docs.escargot.free/develop/lispbm.html [aste: projekt]
- **Logic-deduction:** LispBM tootmine ei ole üks klient, vaid kaks püsivaraperekonda, VESC ja ESCargot. Nähtamatu tootmise lahter pakist 43 kasvab iga kord, kui keegi käsiraamatut loeb, mitte kui keegi keelt reklaamib.
- **Theory (julgemalt):** Embedded Lisp levib püsivara kaudu nagu AutoLISP CAD kaudu pakis 32: keel reisib toote sees ja kasutaja ei tea keele nime. See on Lispile ajalooliselt tugevam levitee kui iseseisev müük.

## 5. Reeglitekogumi sulgemine: ratifitseerimine peab katma ka kogumi (käivitatud)

- **Fact (mõõdetud):** Simulatsioonis andis reeglite R1 kuni R5 kogum räsi d532db283b50 ja kelmireegli lisamine muutis räsi kujule c0e937930102, sobivus oli False. Tulemus: hidden_files/lisp-uuring/syntees2-pakk46/tulemus.txt
- **Logic-deduction:** Pakk 44 näitas, et kelmireegel murrab R2 ühe lisamisega, kui kogum on lahti. Sulgemine tähendab: ratifitseeritud on kogumi räsi, mitte iga reegel eraldi, ja uus reegel nõuab uut ratifitseerimist.
- **Logic-deduction:** Sama kehtib astmete nimekirja kohta: kui aste lisatakse hiljem juurde ilma otsuseta, muutub iga vana vastuolu otsus tagantjärele. Aste, värav ja R1 kuni R5 on üks otsus, mitte kolm.
- **Theory (julgemalt):** Marguse otsused ootavad pakkide kaupa, aga tegelikult on need üks pakett: värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht, võti. Üks otsus korraga jätab augu teiste vahele.

## 6. Sünteesi otsus ja Marguse nurk (julgemalt ja vaiksemalt)

- **Logic-deduction:** Pakid 35 kuni 45 tõestasid kolm asja: tootmiskaart vajab skaalat ja nähtavust, aste otsustab vastuolusid ja vaikus on dateeritav leid. Need kolm on vormi osa, mitte murrete osa.
- **Logic-deduction:** Murrete ring on peaaegu täis: suured, väikesed, embedded, nähtamatud ja külmunud on kaardil. Järgmine väärtus ei tule uuest murdest, vaid vormi kasutamisest teisel atlasel või Marguse otsustest.
- **Theory (julgemalt):** Atlas on jõudnud punkti, kus iga uus pakk lisab rohkem vaikuse ridu kui fakte. See on märk, et kogumine on küps ja otsustamine on järjekorras, mitte veel üks murre.
- **Likely:** Kui Margus otsustab astme ja värava ära, saab sama vormi pakkuda teistele atlastele ilma, et see oleks pealesurumine, sest pakk 37 näitas aliaste ja ulatuse lülitit.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 46 kaart sünteesi arvude, Lilt nime otsuse, Janet disainivaikuse ja LispBM teise kodu kohta.
- Järgmine järjekorrast: vormi pakkumine teisele atlasele päris kasutusena või katmata murded edasi ainult siis, kui need avavad uue lahtri; Marguse otsused ootavad ikka ühe paketina, värav BLOCK või hoiatus, aste, R1 kuni R5 koos reeglitekogumi sulgemisega, kattekiht koos Likely nimekirjaga, päris võti punases tsoonis, tokenizer, Babashka, PicoLisp paigaldus.
- Tõestamata jäi: LispBM 0.41.0 kuupäev, Janet nimeline ettevõte, oofoe toote nimi pakist 45, Shen ja Tarveri täistekst, edu määr teise mudeliperega, sest keskkonnas on üks mudelipere.
