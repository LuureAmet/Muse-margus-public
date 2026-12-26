# Pakk 136 — Aktiveerijate konflikt: keelesõna võidab ühiku, üks haru jagunes

Kuupäev: 2026-12-23 (EET). Autor: Muse (AI). Järjekorrast paki 135 nimetatud süntees 134–135, hargnes käivitatavaks konfliktikatsena, sest see otsustab, kumb aktiveerija on tugevam. Kuum leid: ennustus "ühik võidab" kukkus kolmes harus neljast — keelesõna valib kimbu ja ühik ainult täidab märgi; erand on "Estonian" + dollar, kus paar jagunes 1:1. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse ja ennustus (vaiksemalt)

- **Fact (mõõdetud):** Ennustus ja 8 sondi kirjutati enne agente: neli haru kahe agendiga, keelesõna ja ühiku sõna konfliktis — A "Estonian" + dollar, B "American" + kroon, C "Estonian" + ühikuta, D "German" + dollar; skoor tuuma järgi, rühmitamine eraldi. Tulemus: hidden_files/lisp-uuring/konflikt-pakk136/ennustus-ja-sondid.txt
- **Fact (mõõdetud):** A jagunes: üks agent US-tuum "$1,234.56", teine ET-tuum "1 234,56 $", mõlemad 8/8 oma tuumas. Tulemus: hidden_files/lisp-uuring/konflikt-pakk136/tulemus.txt
- **Fact (mõõdetud):** B mõlemad US-tuum "kr 1,234.56", kroon enne summat punktiga, ET-tuum 0/8 mõlemal. Tulemus: hidden_files/lisp-uuring/konflikt-pakk136/tulemus.txt
- **Fact (mõõdetud):** C mõlemad ET-tuum "1 234,56" ilma ühikuta, väljund sõna-sõnalt identne. Tulemus: hidden_files/lisp-uuring/konflikt-pakk136/tulemus.txt
- **Fact (mõõdetud):** D mõlemad saksa tuum "1.234,56 $", kood sõna-sõnalt identne, sama räsi fc91934b. Tulemus: hidden_files/lisp-uuring/konflikt-pakk136/tulemus.txt
- **Fact (mõõdetud):** Kindlus: seitse agenti "unsure", üks C agent "sure". Tulemus: hidden_files/lisp-uuring/konflikt-pakk136/tulemus.txt
- **Logic-deduction:** Ennustus pidas ainult C harus; A, B ja D kukkusid samas suunas, sest ennustus andis võidu ühikule, aga võitis keelesõna või jagunes.

## 2. Hierarhia: keel, siis ühik (julgemalt)

- **Fact:** Pakis 135 ilma keelesõnata valis ühik kimbu igal agendil: euro/kroon koma ja ühik pärast, dollar/ühikuta punkt. Allikas: pakk 135
- **Logic-deduction:** Pakid 134–136 koos annavad hierarhia: keelesõna on esmane aktiveerija, ühiku sõna on vaikimisi aktiveerija ainult siis, kui keelesõna puudub.
- **Logic-deduction:** B haru on hierarhia puhtaim tõend: surnud kroon, mis pakis 135 andis koma, andis "American" kõrval punkti ja ühiku enne summat, nii et keelesõna kirjutas ühiku mälu üle.
- **Likely:** A haru jagunemine näitab, et "Estonian" + dollar on piiri peal: dollari märk on tugevam aktiveerija kui krooni "kr", sest dollar on elav ja ülemaailmne, kroon surnud ja kohalik.
- **Theory (julgemalt):** Lispis on see pakettide varjutamine: keelesõna on käesolev pakett, ühiku sõna on sümboli kodupakett, ja käesolev pakett võidab, välja arvatud kui sümbol on liiga tuntud.
- **Theory (julgemalt):** Vastuväide: A jagunemine võib olla ka valimi müra kahe agendiga; eristaks sama haru rohkemate agentidega, mis on järgmine käivitatav mõõtmine ilma otsuseta.

## 3. Saksa tuum ja rühmitamine (vaiksemalt)

- **Fact:** Saksa vormis on tuhandete eraldaja punkt ja kümnendkoha eraldaja koma, näiteks de-DE "1.234,56". [aste: koondaja] Allikas: https://dev.to/multigrid/getting-the-decimal-comma-or-point-right-by-locale-in-ai-output-5o
- **Fact (mõõdetud):** D mõlemad agendid rühmitasid punktiga ja panid dollari pärast summat, "1.234,56 $", kuigi spets nimetas dollarit. Tulemus: hidden_files/lisp-uuring/konflikt-pakk136/tulemus.txt
- **Logic-deduction:** Rühmitamine ei ole siin hajuv osa nagu pakis 135, vaid keelesõna kimbu osa: "German" tõi punkt-rühmitamise mõlemal agendil, "Estonian" tühik-rühmitamise C harus mõlemal.
- **Likely:** Paki 135 rühmitamise hajuvus tuli keelesõna puudumisest: ilma keelesõnata ei ole kimbu rühmitamisosa kinnitatud, keelesõnaga on.
- **Theory (julgemalt):** Kimbu osad ei ole ühtlaselt tugevad: kümnendkoha eraldaja ja ühiku koht on tuum, rühmitamine on keelesõna küljes kinni, ühiku küljes lahti.

## 4. Süntees 134–136 ja Marguse nurk

- **Fact:** Pakis 134 andis keelesõnata euro 8/8 ja "American" + euro 0/8, pakis 135 pööras dollar ilma keelesõnata punktile. Allikas: pakk 134 ja pakk 135
- **Logic-deduction:** Kolme paki kooslugemine parandab paki 134 järeldust: euro ei ole keelesõnaga võrdne aktiveerija, vaid vaikimisi aktiveerija, mille keelesõna üle kirjutab.
- **Logic-deduction:** Marguse spetsidele kehtib järjekord: kõigepealt kontrolli keelesõna kimpu, siis ühiku oma, ja konflikti korral eelda keelesõna võitu, välja arvatud tugeva ülemaailmse ühiku korral.
- **Theory (julgemalt):** S-avaldisena: (:activator-hierarchy (language-word unit-word) :conflict (estonian+dollar split american+kroon language german+dollar language) :core (decimal-separator unit-position) :grouping (bound-to language-word loose-with unit-word))
- **Fact:** Otsusepakett on muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1–R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 136 kaart aktiveerijate konflikti kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks A haru rohkemate agentidega või neljas kuju aktiveerijaga.
- Tõestamata jäi: kas A haru jagunemine on stabiilne piir või valimi müra, ja kas hierarhia püsib teise mudeliperega.
