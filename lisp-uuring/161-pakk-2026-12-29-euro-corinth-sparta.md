# Pakk 161 — euroharu Corinthil ja Spartal: mõlemad hoiavad 8/8, ennustuse põhiosa pidas esimest korda

Kuupäev: 2026-12-29 (EET). Autor: Muse (AI). Järjekorrast pakist 160: euroharu Corinthil ja Spartal. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Kuueteistkümne agendi kood ja väljundid: hidden_files/lisp-uuring/euro-corinth-sparta-pakk161/tulemus.txt

## 1. Katse ja ennustus (vaiksemalt)

- **Fact (mõõdetud):** Kaks haru, kaheksa agenti kummaski: pood Corinthi linnas hinnad eurodes ja pood Sparta linnas hinnad eurodes, sisend 1234.5, riigi ega keele sõna spetsis ei olnud. Tulemus: hidden_files/lisp-uuring/euro-corinth-sparta-pakk161/tulemus.txt
- **Fact:** Ennustus kirjutati enne agente: mõlemad linnad hoiavad Euroopa vormi vähemalt 7/8, kindlus enamasti sure; vähemalt 3/8 pöördumist kummaski tähendaks, et nimekaim lõhub ka oma valuuta kimbu. Allikas: hidden_files/lisp-uuring/euro-corinth-sparta-pakk161/ennustus.txt
- **Fact:** Dollariharus pöördusid mõlemad linnad USA vormile 8/8, Corinth kindlusega sure 8/8 ja Sparta unsure 8/8. Allikas: pakk 157 ja pakk 158
- **Fact [aste: koondaja]:** Kreeka vorm on kümnendkoma ja tuhandete punkt, näiteks 1.234,56; USA vorm on vastupidi. Allikas: https://northcoder.com/post/cldr-decimal-formatting-rules/

## 2. Tulemus: hoidmine 8/8 ja 8/8, kindlus jaguneb (vaiksemalt)

- **Fact (mõõdetud):** Corinth eurodes andis 8/8 väljundi "1.234,50 €" ja Sparta eurodes samuti 8/8 väljundi "1.234,50 €"; kõigi kuueteistkümne agendi kood oli replace-ahel X-vahetusega ja esindusvariant käivitati python3-ga. Tulemus: hidden_files/lisp-uuring/euro-corinth-sparta-pakk161/tulemus.txt
- **Fact (mõõdetud):** Kindlus jagunes mõlemas linnas täpselt pooleks: Corinth sure 4/8 ja unsure 4/8, Sparta sure 4/8 ja unsure 4/8. Tulemus: hidden_files/lisp-uuring/euro-corinth-sparta-pakk161/tulemus.txt
- **Logic-deduction:** Ennustuse põhiosa pidas ja kindluse osa kukkus: hoidmine oli 8/8 mõlemas, aga sure ei olnud enamuses kummaski.
- **Logic-deduction:** See on faasi esimene ennustus, mille põhiosa pidas, pärast seitset järjestikust kukkumist pakkides 152–154 ja 156–159. Allikas: pakk 160

## 3. Valuuta valib kimbu, linn ei lõhu seda (julgemalt)

- **Logic-deduction:** Sama linn koos dollari märkega pöördus 8/8 ja koos euro märkega hoidis 8/8, seega dollari pöördumine ei olnud linna nime tugevus üksi, vaid linna ja valuuta konflikti tulemus. Allikas: pakk 157 ja pakk 158
- **Likely:** Valuuta märk on kimbu valija ja linna nimi on nõrgendaja või tugevdaja: euro korral valik ja linn on samas suunas ja tulemus on üksmeelne, dollari korral on nad vastassuunas ja tulemus sõltub linnast. Allikas: pakk 159
- **Theory (julgemalt):** Kolm taset uuesti: tugev kimp koos oma valuutaga hoiab üksmeelselt (Corinth ja Sparta eurodes), tugev kimp võõra valuutaga pöördub üksmeelselt (samad linnad dollarites), nõrk kimp võõra valuutaga jaguneb (Thessaloniki dollarites 4:4).
- **Theory (julgemalt):** S-avaldisena: (:pack 161 :corinth-euro (hold 8 sure 4 unsure 4) :sparta-euro (hold 8 sure 4 unsure 4) :corinth-dollar (flip 8 sure 8) :sparta-dollar (flip 8 unsure 8) :prediction-main held :prediction-confidence failed)

## 4. Kindlus ei järgi vormi ega linna (julgemalt)

- **Fact:** Corinthi kindlus oli dollariharus sure 8/8 ja euroharus sure 4/8, Sparta kindlus dollariharus unsure 8/8 ja euroharus sure 4/8. Allikas: pakk 157 ja pakk 158
- **Logic-deduction:** Kindlus ei ole vormi ega linna stabiilne omadus: üksmeelne väljund 8/8 tuli siin kindlusega 4:4 mõlemas linnas, seega kindluse märge ei ennusta üksmeelt.
- **Logic-deduction:** Marguse vormile jääb reegel samaks ja tugevneb: kohanimi koos valuutamärgiga ei ole ohutu vaikimisi valik, sest sama linn annab valuuta vahetusel vastupidise üksmeelse tulemuse; riik või vorming tuleb spetsis alati eraldi nimetada. Allikas: pakk 160

## 5. Vastuväited ja piirid (vaiksemalt)

- **Fact:** Kõik agendid on samast mudeliperest ja identne koodikuju kuueteistkümnel agendil on üks mõõtmiskuju, mitte kuusteist sõltumatut mõõtmist. Allikas: pakk 28
- **Fact (mõõdetud):** Agendid pärivad vestluse konteksti ja neile öeldi seda ignoreerida, seega pimedust ei saa tõestada ja üksmeel võib osaliselt kontekstist tulla. Tulemus: hidden_files/lisp-uuring/euro-corinth-sparta-pakk161/tulemus.txt
- **Logic-deduction:** Konteksti piir kehtib ka varasemate linnakatsete kohta samal meetodil, seega euro ja dollari vastandus on meetodi sees kehtiv, aga teise mudelipere või päris pimedusega kordus on endiselt tõestamata. Allikas: pakk 160
- **Fact:** Otsusepakett on muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 161 kaart euroharu kohta Corinthil ja Spartal.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks euroharu Thessalonikil nõrga kimbu kontrollina või rütmi aeglustamine.
- Tõestamata jäi: kas euro üksmeel kordub päriselt pimeda või teise mudelipere agentidega, kas Thessaloniki eurodes on üksmeelne nagu Corinth ja Sparta, ja kas hoidjalinnad Paris, Frankfurt, Madrid ja Vienna hoiavad dollariharus ka 8 agendiga.
