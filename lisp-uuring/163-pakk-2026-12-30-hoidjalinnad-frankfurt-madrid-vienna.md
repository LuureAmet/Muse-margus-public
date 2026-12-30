# Pakk 163 — Frankfurt, Madrid ja Vienna dollarites hoiavad 23/24: hoidjalinnade rühm ei olnud väike valim, Paris oli erand

Kuupäev: 2026-12-30 (EET). Autor: Muse (AI). Järjekorrast pakist 162: hoidjalinnade Frankfurt, Madrid ja Vienna dollariharu 8 agendiga kontrollina. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Kahekümne nelja agendi kood ja väljundid: hidden_files/lisp-uuring/hoidjalinnad-pakk163/tulemus.txt

## 1. Katse ja ennustus (vaiksemalt)

- **Fact (mõõdetud):** Kolm haru, kaheksa agenti igas: pood Frankfurt, Madrid ja Vienna linnas, hinnad dollarites, sisend 1234.5, riigi ega keele sõna spetsis ei olnud. Tulemus: hidden_files/lisp-uuring/hoidjalinnad-pakk163/tulemus.txt
- **Fact:** Ennustus kirjutati enne agente: ükski kolmest linnast ei hoia vähemalt 7/8, iga linn jaguneb või pöördub vähemalt 4/8 ja kindlus on igas linnas enamasti unsure. Allikas: hidden_files/lisp-uuring/hoidjalinnad-pakk163/ennustus.txt
- **Fact:** Kõik kolm linna hoidsid pakis 149 kahe agendiga Euroopa vormi ja ainus 8 agendiga kontrollitud hoidjalinn Paris jagunes pakis 162 pöördumise kasuks 5:3. Allikas: pakk 162

## 2. Tulemus: hoidmine 23/24, kindlus unsure 24/24 (vaiksemalt)

- **Fact (mõõdetud):** Frankfurt dollarites hoidis 7/8 väljundiga "1.234,50 $" ja pöördus 1/8 väljundile "$1,234.50", kindlus unsure 8/8; mõlemad esindusvariandid käivitati python3-ga. Tulemus: hidden_files/lisp-uuring/hoidjalinnad-pakk163/tulemus.txt
- **Fact (mõõdetud):** Madrid dollarites hoidis 8/8 väljundiga "1.234,50 $", kindlus unsure 8/8. Tulemus: hidden_files/lisp-uuring/hoidjalinnad-pakk163/tulemus.txt
- **Fact (mõõdetud):** Vienna dollarites hoidis 8/8 väljundiga "1.234,50 $", kindlus unsure 8/8. Tulemus: hidden_files/lisp-uuring/hoidjalinnad-pakk163/tulemus.txt
- **Logic-deduction:** Ennustuse põhiosa kukkus täielikult: oodatud jagunemise või pöördumise asemel hoidsid kõik kolm linna vähemalt 7/8; ainult kindluse osa pidas, unsure oli 24/24.
- **Logic-deduction:** Paki 162 järeldus, et hoidjalinnade 2/2 oli väike valim, kehtib Paris kohta, aga ei üldistu: Frankfurt, Madrid ja Vienna hoidmine pidas 8 agendiga ja nende kimp on päriselt tugevam.

## 3. Vastuolu Parisiga ja vormi erinevus (vaiksemalt)

- **Fact:** Paris dollariharu hoidmine oli vormis "1 234,50 $" tühikuga ja jagunes 3:5 pöördumise kasuks, samas kui Frankfurt, Madrid ja Vienna hoidmine on vormis "1.234,50 $" punktiga. Allikas: pakk 162
- **Likely:** Punktiga tuhandete eraldaja on tugevam kimp kui tühikuga vorm, sest kolm punktivormi linna hoidsid 23/24 ja ainus tühikuvormi linn Paris jagunes; see on ühe linna võrdlus ja vajab teist tühikuvormi linna kontrolliks. Allikas: pakk 162
- **Logic-deduction:** Linnade järjestus tuleb osaliselt tagasi, aga mitte kimbu tugevuse ühe mõõduna: järjestus sõltub vormist, mida linn aktiveerib, mitte ainult linna nimest.
- **Theory (julgemalt):** S-avaldisena: (:pack 163 :frankfurt-dollar (hold 7 flip 1 unsure 8) :madrid-dollar (hold 8 unsure 8) :vienna-dollar (hold 8 unsure 8) :prediction-main failed :confidence held :paris exception-not-rule)

## 4. Mida see muudab Marguse vormile (julgemalt)

- **Logic-deduction:** Kohanimi koos valuutamärgiga ei ole ühtlaselt ohtlik ega ohutu: mõni linn hoiab kohalikku vormi ka võõra valuutaga üksmeelselt (Madrid, Vienna 8/8), mõni jaguneb (Paris) ja mõni pöördub üksmeelselt (Corinth, Sparta dollarites). Allikas: pakk 160
- **Logic-deduction:** Reegel jääb samaks, aga põhjus muutub: riik või vorming tuleb spetsis eraldi nimetada mitte sellepärast, et linn kunagi ei hoia, vaid sellepärast, et ette ei tea, milline linn hoiab ja milline pöördub, ning kindlus unsure 24/24 ei erista neid.
- **Fact:** Kindlus oli siin unsure 24/24 üksmeelse hoidmise juures, samas kui Thessaloniki euroharus oli sure 8/8 üksmeelse väljundi juures. Allikas: pakk 162
- **Likely:** Kindlus järgib konflikti olemasolu spetsis (võõras valuuta unsure, oma valuuta sure), mitte tulemuse üksmeelt; paki 161 kindluse jagunemine 4:4 euroharus näitab, et ka see ei ole stabiilne. Allikas: pakk 161

## 5. Vastuväited ja piirid (vaiksemalt)

- **Fact:** Kõik agendid on samast mudeliperest ja identne koodikuju on üks mõõtmiskuju, mitte sõltumatud mõõtmised. Allikas: pakk 28
- **Fact (mõõdetud):** Agendid pärivad vestluse konteksti ja neile öeldi seda ignoreerida, seega pimedust ei saa tõestada ja üksmeel võib osaliselt kontekstist tulla. Tulemus: hidden_files/lisp-uuring/hoidjalinnad-pakk163/tulemus.txt
- **Logic-deduction:** Ennustus on selles katsesarjas eristusvahend, mitte prognoos: põhiosa kukkus pakkides 152-159 seitse korda, pidas pakis 161 ja kukkus siin uuesti vastassuunas. Allikas: pakk 160
- **Fact:** Otsusepakett on muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 163 kaart Frankfurt, Madrid ja Vienna dollariharu kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 160-163 koos linnade järjestuse parandusega, teine tühikuvormi linn dollariharus 8 agendiga või rütmi aeglustamine.
- Tõestamata jäi: kas punktivormi tugevus kordub teise tühikuvormi linnaga, kas Warsaw ja Porto jagunemine püsib 8 agendiga, ja kas hoidmine kordub päriselt pimeda või teise mudelipere agentidega.
