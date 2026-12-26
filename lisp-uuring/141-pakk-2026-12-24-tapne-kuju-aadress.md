# Pakk 141 — Pluss sisendis päästis kõik koodid, täpne kuju tegi rühmituse halvemaks, aadress kuuenda kujuna

Kuupäev: 2026-12-24 (EET). Autor: Muse (AI). Järjekorrast paki 140 nimetatud täpse kujuga riigikoodi lause koos plussiga sisendiga, lisaks aadress kuuenda kujuna ja kellaaja kordus. Kuum leid: plussiga sisendiga säilisid kõik riigikoodid kõigis kolmes harus 6/6, ka nimetamata kontrollis — päästja oli pluss andmetes, mitte lause. Täpse kuju haru oli ainus, mille rühmitus läks halvemaks. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Telefon plussiga sisendiga (vaiksemalt)

- **Fact (mõõdetud):** Ennustus kirjutati enne agente: E täpne kuju, N nimetamine, C nimetamata kontroll, igas 2 agenti, sondid plussiga. Tulemus: hidden_files/lisp-uuring/tapne-kuju-pakk141/ennustus-ja-sondid.txt
- **Fact (mõõdetud):** Kõik 6 telefonagenti säilitasid +372, +358 ja +44 plussiga ning kodumaistele numbritele koodi ei lisatud. Tulemus: hidden_files/lisp-uuring/tapne-kuju-pakk141/tulemus.txt
- **Fact (mõõdetud):** N ja C haru väljundid olid identsed kõigil neljal agendil, kaasa arvatud Soome "+358 40 123 4567" ja UK "+44 20 7123 4567" rühmitus. Tulemus: hidden_files/lisp-uuring/tapne-kuju-pakk141/tulemus.txt
- **Logic-deduction:** Ennustus kukkus kontrolli osas: C ei moonutanud midagi, seega täpse kuju ja nimetamislause mõju on jälle mõõtmata. Pakis 140 kadusid koodid ilma plussita 0/9 välismaist, siin plussiga 6/6 alles — muutus oli sisendis, mitte spetsis.
- **Likely:** Pluss on paketi märk, nagu pakis 140 teooria ütles: märgiga andmed loetakse õigesti ka ilma lauseta, märgita andmeid ei päästa ka nimetamislause.

## 2. Täpne kuju tegi rühmituse halvemaks (julgemalt)

- **Fact (mõõdetud):** E haru mõlemad agendid rühmitasid sõna-sõnalt neljakaupa: "6123 456", "+358 4012 3456 7", "+44 2071 2345 67", samas kui N ja C andsid "612 3456" ja riigipõhise rühmituse. Tulemus: hidden_files/lisp-uuring/tapne-kuju-pakk141/tulemus.txt
- **Logic-deduction:** Täpne kuju ostis täpselt nimetatud asja (kood alles, neljased blokid) ja kaotas nimetamata asja (riigi oma rühmitus), nagu klassi nõude hind pakkides 87-90: nõue ostab nimetatud klassi, ülejäänu hajub või halveneb.
- **Theory (julgemalt):** Lispis: makro, mis kirjutab laienduse iga sammu ette, kaotab selle, mida vaikemuster teadis. Täpne kuju on hea seal, kus vaikemuster on mõõdetult vale, ja halb seal, kus vaikemuster oli õige — keeluosa reegel pakist 82 kehtib ka täpse kuju kohta.

## 3. Aadress kuuenda kujuna (vaiksemalt)

- **Fact (mõõdetud):** ET ja keelesõnata haru andsid identselt "Pikk 12, 10133 Tallinn" kõigil neljal agendil. Tulemus: hidden_files/lisp-uuring/tapne-kuju-pakk141/tulemus.txt
- **Fact (mõõdetud):** US haru pööras järjekorra: "12 Pikk, Tallinn 10133", üks agent lisas koma linna järele. Tulemus: hidden_files/lisp-uuring/tapne-kuju-pakk141/tulemus.txt
- **Fact:** Eesti aadressis on tänav enne majanumbrit ja viiekohaline sihtnumber linna ees [aste: koondaja]. Allikas: https://addressguard.io/address-format/estonia/
- **Fact:** UPU Eesti aadressijuhis ütleb sihtnumber 5 numbrit kohanime vasakul [aste: esmaallikas]. Allikas: https://www.upu.int/UPU/media/upu/PostalEntitiesFiles/addressingUnit/estEn.pdf
- **Logic-deduction:** Keelesõnata aadress ei pöördunud USA vormi, erinevalt keelesõnata telefonist pakis 140: andmete kuju (Tallinn, Tartu, viiekohaline sihtnumber) aktiveeris eesti kimbu. Andmete kuju aktiveerib ainult siis, kui kuju on üheselt ühe riigi oma.
- **Likely:** Jagunev väli aadressil on järjekord, ja see jaguneb keelesõna järgi puhtalt: ET/NL ühtne, US pööratud.

## 4. Kellaaeg pöördus koolonile (vaiksemalt)

- **Fact (mõõdetud):** ET kordusharu mõlemad agendid andsid kooloniga "00:00", "01:05", "13:05", "23:59". Tulemus: hidden_files/lisp-uuring/tapne-kuju-pakk141/tulemus.txt
- **Fact:** Pakis 140 andis ET haru punktiga "13.05" mõlemal agendil. Allikas: pakk 140
- **Logic-deduction:** Vastuolu pakiga 140 on otsene: punkt ei püsinud teises jooksus. Jaotus elab jooksude vahel, nagu pakkides 132 ja 140; ühe jooksu 2/2 ei ole vaikemustri tõend.
- **Likely:** Koolon on CLDR vorm pakist 140 ja punkt igapäevane vorm; kumbki võib jooksu võita, seega kellaaja eraldaja tuleb spetsis nimetada, kui see loeb.

## 5. Marguse nurk ja vastuväide

- **Fact (mõõdetud):** Kindlus oli sure 3/14 ja unsure 11/14, ka identsete väljundite peal. Tulemus: hidden_files/lisp-uuring/tapne-kuju-pakk141/tulemus.txt
- **Logic-deduction:** Marguse spetsidele: kõige odavam parandus ei ole lause, vaid andmete märk — anna telefon plussiga, aadress sihtnumbriga, kuupäev üheselt. Lause kirjuta ainult välja kohta, kus vaikemuster on mõõdetult vale, ja täpne kuju ainult sinna, kus selle hind on mõõdetud.
- **Theory (julgemalt):** S-avaldisena: (:pack 141 :phone (plus-in-data saves 6/6 :exact-form grouping-worse) :address (et nl same :us reversed) :time (colon :contradicts pack-140) :confidence (sure 3/14))
- **Fact:** Otsusepakett on muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 141 kaart plussiga sisendi, täpse kuju hinna ja aadressi kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 134-141 või seitsmes kuju aktiveerijaga.
- Tõestamata jäi: kas muster püsib teise mudeliperega, kas aadressi keelesõnata kimp püsib välismaiste linnanimedega ja kumb kellaaja vorm jooksusageduses võidab.
