# Pakk 162 — Thessaloniki eurodes hoiab 8/8 sure, Paris dollarites pöördub 5/8: kahe agendi hoidmine oli väike valim

Kuupäev: 2026-12-30 (EET). Autor: Muse (AI). Järjekorrast pakist 161: euroharu Thessalonikil nõrga kimbu kontrollina, lisaks paki 161 tõestamata punkt — hoidjalinn Paris dollariharus 8 agendiga. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Kuueteistkümne agendi kood ja väljundid: hidden_files/lisp-uuring/euro-thessaloniki-paris-pakk162/tulemus.txt

## 1. Katse ja ennustus (vaiksemalt)

- **Fact (mõõdetud):** Kaks haru, kaheksa agenti kummaski: pood Thessaloniki linnas hinnad eurodes ja pood Paris linnas hinnad dollarites, sisend 1234.5, riigi ega keele sõna spetsis ei olnud. Tulemus: hidden_files/lisp-uuring/euro-thessaloniki-paris-pakk162/tulemus.txt
- **Fact:** Ennustus kirjutati enne agente: Thessaloniki eurodes hoiab vähemalt 7/8 ja kindlus jaguneb või on enamasti unsure; Paris dollarites hoiab vähemalt 6/8 ja kindlus enamasti unsure; vähemalt 5/8 pöördumist Parisil tähendaks, et kahe agendi hoidmine oli väike valim. Allikas: hidden_files/lisp-uuring/euro-thessaloniki-paris-pakk162/ennustus.txt
- **Fact:** Thessaloniki dollarites jagunes 4:4 kindlusega unsure 8/8 ja Paris dollarites hoidis 2/2 vormi "1 234,50 $". Allikas: pakk 159 ja pakk 149
- **Fact:** Sparta dollariharu hoidmine 2/2 pöördus 8 agendiga pöördumiseks 8/8, seega hoidjalinnade 2/2 järjestus oli enne seda pakki 8 agendiga mõõtmata. Allikas: pakk 160

## 2. Thessaloniki eurodes: hoidmine 8/8, kindlus sure 8/8 (vaiksemalt)

- **Fact (mõõdetud):** Thessaloniki eurodes andis 8/8 väljundi "1.234,50 €" kindlusega sure 8/8; kõigi kaheksa agendi kood oli replace-ahel X-vahetusega ja esindusvariant käivitati python3-ga. Tulemus: hidden_files/lisp-uuring/euro-thessaloniki-paris-pakk162/tulemus.txt
- **Logic-deduction:** Ennustuse põhiosa pidas (hoidmine 8/8, üle 7/8 piiri), aga kindluse osa kukkus vastassuunas: oodatud jagunemise või unsure asemel oli sure 8/8.
- **Logic-deduction:** Nõrk kimp koos oma valuutaga hoiab üksmeelselt nagu Corinth ja Sparta eurodes, seega paki 161 kolme taseme teooria nõrga kimbu osa ei vajanud parandust. Allikas: pakk 161
- **Fact:** Sama linna kindlus oli dollariharus unsure 8/8 ja euroharus sure 8/8. Allikas: pakk 159

## 3. Paris dollarites: pöördumine 5/8, hoidmine 3/8 (vaiksemalt)

- **Fact (mõõdetud):** Paris dollarites jagunes: pöördumine "$1,234.50" 5/8 identse koodiga ja hoidmine "1 234,50 $" 3/8 replace-ahelaga; kindlus oli unsure 8/8 mõlemas alamrühmas ja mõlemad esindusvariandid käivitati python3-ga. Tulemus: hidden_files/lisp-uuring/euro-thessaloniki-paris-pakk162/tulemus.txt
- **Logic-deduction:** Ennustus kukkus mõlemas osas peale kindluse: hoidmine oli 3/8 oodatud vähemalt 6/8 asemel ja pöördumine 5/8 täitis enne katset kirjutatud piiri, mille järgi kahe agendi hoidmine oli väike valim.
- **Logic-deduction:** Paki 160 linnade järjestuse hoidjate rühm (Paris, Frankfurt, Madrid, Vienna hoidmine 2/2) ei ole 8 agendiga tõestatud: ainus 8 agendiga mõõdetud hoidjalinn Paris jagunes pöördumise kasuks. Allikas: pakk 160
- **Likely:** Frankfurt, Madrid ja Vienna dollariharu 8 agendiga jaguneb samuti või pöördub, sest nende hoidmine pärineb samast kahe agendi valimist nagu Parisil; see on mõõtmata ja järgmise paki küsimus. Allikas: pakk 153

## 4. Mida see muudab: valuuta valib, linn ei hoia (julgemalt)

- **Logic-deduction:** Üheksa linna dollariharu järjestus ei ole kimbu tugevuse järjestus, vaid kahe agendi valimi järjestus: iga 8 agendiga uuesti mõõdetud linn on kas pöördunud üksmeelselt (Corinth, Sparta), jagunenud (Thessaloniki, Paris) või mõõtmata (Frankfurt, Madrid, Vienna, Warsaw, Porto). Allikas: pakk 160
- **Likely:** Tugevamat kimpu ei ole selles katses olemas: oma valuutaga hoiavad kõik mõõdetud linnad üksmeelselt (Corinth, Sparta, Thessaloniki eurodes 8/8) ja võõra valuutaga ei hoia üksmeelselt ükski 8 agendiga mõõdetud linn. Allikas: pakk 161
- **Theory (julgemalt):** S-avaldisena: (:pack 162 :thessaloniki-euro (hold 8 sure 8) :paris-dollar (flip 5 hold 3 unsure 8) :prediction-thessaloniki-main held :prediction-paris failed :two-agent-hold small-sample)
- **Logic-deduction:** Marguse vormile jääb reegel samaks ja teravneb: kohanimi koos valuutamärgiga ei ole ohutu vaikimisi valik ka siis, kui kahe agendi katse näitab hoidmist, sest 8 agendiga tulemus pöördus; riik või vorming tuleb spetsis alati eraldi nimetada ja väike valim ei ole tõend. Allikas: pakk 160

## 5. Kindlus ja vastuväited (vaiksemalt)

- **Fact (mõõdetud):** Kindlus oli Thessaloniki euroharus sure 8/8 üksmeelse väljundi juures ja Paris dollariharus unsure 8/8 jagunenud väljundi juures. Tulemus: hidden_files/lisp-uuring/euro-thessaloniki-paris-pakk162/tulemus.txt
- **Logic-deduction:** Kindlus järgis siin konflikti olemasolu (oma valuuta sure, võõras valuuta unsure), aga pakis 161 oli üksmeelse euroharu kindlus 4:4 mõlemas linnas, seega kindlus ei ole ka konflikti stabiilne mõõt. Allikas: pakk 161
- **Fact:** Kõik agendid on samast mudeliperest ja identne koodikuju on üks mõõtmiskuju, mitte sõltumatud mõõtmised. Allikas: pakk 28
- **Fact (mõõdetud):** Agendid pärivad vestluse konteksti ja neile öeldi seda ignoreerida, seega pimedust ei saa tõestada ja üksmeel võib osaliselt kontekstist tulla. Tulemus: hidden_files/lisp-uuring/euro-thessaloniki-paris-pakk162/tulemus.txt
- **Fact:** Otsusepakett on muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 162 kaart Thessaloniki euroharu ja Paris dollariharu kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks Frankfurt, Madrid ja Vienna dollariharu 8 agendiga hoidjalinnade kontrollina või rütmi aeglustamine.
- Tõestamata jäi: kas Frankfurt, Madrid ja Vienna hoiavad dollariharus 8 agendiga, kas euro üksmeel kordub päriselt pimeda või teise mudelipere agentidega, ja kas Warsaw ning Porto jagunemine püsib 8 agendiga.
