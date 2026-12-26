# Pakk 73 — keeluosa katse unless/threading klassil: vaikemuster ei olnud ka siin vale

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 72 pakutud katse: keeluosa klassil, kus vaikemuster on juba mõõdetult vale, kontrollharuga. Kuum leid: eeldus kukkus teist korda järjest — unless ja threading vormi ei kirjutanud ükski neljast agendist ka ilma keeluta, kuigi pakis 51 kukkusid mõlemad; vahe on ülesande tüüp, mitte klass. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse ehitus (vaiksemalt)

- **Fact:** Hyrule käsiraamat loetleb unless makro ja threading makrod -> ning ->> Hyrule teegi osana, mitte Hy tuumana. Allikas: https://hylang.org/hyrule/doc/v1.1.0 [aste: esmaallikas]
- **Fact:** Hy enda käsiraamat ütleb when makro juures, et loogiliselt eitatud versiooni jaoks vaata Hyrule unless makrot. Allikas: https://hylang.org/hy/doc/v1.2.0/api#placeholder-macros [aste: esmaallikas]
- **Fact (mõõdetud):** Hy 1.3.1 keskkonnas kukkusid kõik neli vormi NameError veaga: unless, when-not, -> ja ->>. Tulemus: hidden_files/lisp-uuring/keeld-unless-pakk73/tulemus.txt
- **Fact:** Pakis 51 kukkus unless makro HySyntaxError veaga ja threading vorm NameError veaga, mõlemad ilma keeluta kirjutatuna. Allikas: pakk 51

## 2. Kaks haru, neli agenti, kuus funktsiooni (käivitatud)

- **Fact (käivitatud):** Kontrollharu kaks agenti said kuus funktsiooni ilma keeluta ja keelu haru kaks agenti sama ülesande koos unless, when-not, -> ja ->> keeluga koos põhjuse ja asenduskujuga. Tulemus: hidden_files/lisp-uuring/keeld-unless-pakk73/tulemus.txt
- **Fact (mõõdetud):** Keelatud vormide esinemine oli null kõigis neljas failis, ka kontrollharus. Tulemus: hidden_files/lisp-uuring/keeld-unless-pakk73/tulemus.txt
- **Fact (käivitatud):** Testid läbis kontrollharu 10/12 ja keelu haru 10/12; kukkumised olid kolm ujukoma esitusviga 112.00000000000001 oodatud 112.0 asemel ja üks Clojure assoc vorm kontrollharu agendil A. Tulemus: hidden_files/lisp-uuring/keeld-unless-pakk73/tulemus.txt
- **Fact (mõõdetud):** Kindlusmärged: sure 18/22 läbis, unsure 2/2 läbis; koond pakkidest 55 kuni 73 on sure 151/186 ja unsure 40/54. Tulemus: hidden_files/lisp-uuring/keeld-unless-pakk73/tulemus.txt

## 3. Miks eeldus kukkus teist korda (julgemalt ja vaiksemalt)

- **Logic-deduction:** Klass ei ole vale vaikemuster üksi; vale on klassi ja ülesande tüübi paar. Makroülesandes pakis 51 kirjutas agent unless vormi, funktsiooniülesandes siin ei kirjutanud keegi, sest toruülesanded lahendati Pythoni stiilis pesastatud map ja filter vormidega.
- **Theory (julgemalt):** Mudel valib registri ülesande järgi: funktsioon kutsub Pythoni registri, makro kutsub Clojure registri, ja Clojure vormid lekivad ainult teises registris. See seletaks ka paki 63 defmacro destruktureerimise ja paki 65 väljamõeldud mudelinimed.
- **Fact (mõõdetud):** Uus lekkevorm ilmus kontrollharus ilma keeluta: assoc sõnastiku uuendamiseks, mida Hy tuumas ei ole, märgitud sure. Tulemus: hidden_files/lisp-uuring/keeld-unless-pakk73/tulemus.txt
- **Logic-deduction:** Keeluosa mõju ei ole ka siin mõõdetav, sest kontrollharu ei teinud keelatud viga; kolm järjestikust katset pakkides 69 kuni 73 näitavad, et keeluosa kasu tõestamine vajab ülesannet, kus kontrollharu kukub samas katses, mitte varasemas pakis.

## 4. Vastuväited ja piirid (ausalt)

- **Logic-deduction:** Ujukoma kukkumised on osaliselt autori testiviga: 112.00000000000001 on õige arvutus vale esitusega ja ainult üks agent vältis seda teise tehtejärjekorraga; ranges stringivõrdluses loevad nad kukkumiseks, sisuliselt on nad piiripealsed.
- **Logic-deduction:** Neli agenti samast mudeliperest on osaliselt üks mõõtmine ja mõlemad harud kirjutasid peaaegu identse koodi, nagu pakis 72.
- **Theory (julgemalt):** Registriteooria ennustab, et makroülesanne unless või threading vormiga kutsub lekke tagasi ka siis, kui funktsiooniülesanne seda ei tee; see on järgmine odav katse, aga selle väärtus ilma Marguse otsuseta kahaneb.
- **Logic-deduction:** See pakk ei tõesta, et keeluosa ei tööta; see tõestab, et varasema paki kukkumine ei kandu automaatselt uude ülesande tüüpi, mis on katse disaini õppetund, mitte keeluosa viga.

## 5. Marguse nurk

- **Logic-deduction:** Agentruumi reeglite jaoks täpsustus: reegel kehtib registri kohta, mitte ainult klassi kohta; reegel ilma ülesande tüübita on poolik.
- **Likely:** Marguse otsusepakett ei muutu selle pakiga; värav, aste, R1 kuni R5, kattekiht, vormi pakkumine, võti, tokenizer, Babashka ja paigaldused ootavad ikka ühe paketina.
- **Theory (julgemalt):** Kui iga reegel kannaks registrit ja kontrollharu tulemust, saaks reegleid eemaldada samamoodi nagu spetsilause osi, ja alles jääksid ainult need, mille leke on samas registris mõõdetud.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 73 kaart unless/threading keeluosa katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks registriteooria katse makroülesandega, kus unless leke pakis 51 mõõdeti.
- Tõestamata jäi: keeluosa mõju üheski klassis kontrollharuga samas katses, registriteooria ja edu määr teise mudeliperega.
