# Pakk 128 — punktikeele aktiveerija: "English" ja "American" annavad punkti ilma tühikuta, kimp jaguneb kaheks

Kuupäev: 2026-12-21 (EET). Autor: Muse (AI). Järjekorrast paki 127 nimetatud eristav katse ilma Marguse otsuseta: sama funktsioon `format_percent_house(x)`, samad kaheksa sondi, nimetatud haru ei korrata, kaks kontrollharu ühe keelesõna kaupa — haru EN spetsis ainult "English", haru AM spetsis ainult "American", ülejäänud sõnastus identne. Ennustus kirjutati enne agente. Kuum leid: ennustus pidas täielikult — mõlemad harud 0/8, punkt ilma tühikuta kõigil neljal agendil, koma+tühik kimp ei tulnud; aga kärpimisidioom ja täpsusväli tulid ikkagi kaasa, nii et kimp jaguneb kaheks osaks: eraldaja ja tühik järgivad keelesõna, kärpimine ja täpsus on keeleülene vaikemuster. Üks AM-agent tõi lisaks tuhandete eraldaja. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Ennustus enne agente ja taust (vaiksemalt)

- **Fact (mõõdetud):** Ennustus ja sondid kirjutati enne agente: mõlemad harud koma kaob, tühik ei tule, pool-üles kaob, skoor 0/8 nagu pakis 125; kui koma+tühik kimp tuleks, oleks aktiveerija keelesõna olemasolu ise. Tulemus: hidden_files/lisp-uuring/punktikeel-pakk128/ennustus.md
- **Fact:** Inglise stiilijuhised kirjutavad protsendimärgi ilma tühikuta, näiteks "50%", Chicago Manual of Style kaudu [aste: koondaja]. Allikas: https://en.wikipedia.org/wiki/Percent_sign
- **Fact:** Pakis 125 andis ilma keelesõnata spets punkti ilma tühikuta 0/8 mõlemal agendil ja pakkides 126-127 andsid kümnendkoma-keele sõnad koma, tühiku ja kärpimise kimbu 2/8. Allikas: pakk 125, pakk 127

## 2. Mõõtmine haru EN — ainult "English" (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad EN-agendid said 0/8 sondi ja väljundid olid kõigil kaheksal sondil identsed: "0%", "12.5%", "50%", "12.25%", "-5%", "150%", "0.1%", "99.99%". Tulemus: hidden_files/lisp-uuring/punktikeel-pakk128/tulemus.txt
- **Fact (mõõdetud):** F2 kümnendkoma kadus mõlemal EN-agendil ja F3 tühik ei tulnud kummalgi: 0.125 andis "12.5%" soovitud "12,5 %" asemel. Tulemus: hidden_files/lisp-uuring/punktikeel-pakk128/tulemus.txt
- **Fact (mõõdetud):** F4 lõpunull kadus mõlemal EN-agendil kärpimise tõttu, mitte jagunemisega nagu R-harus pakis 126: 0.5 andis "50%" ja 0 andis "0%". Tulemus: hidden_files/lisp-uuring/punktikeel-pakk128/tulemus.txt
- **Fact (mõõdetud):** F5 pool-üles neelas täpsusväli mõlemal EN-agendil: 0.1225 andis "12.25%" soovitud "12,3 %" asemel ja 0.9999 andis "99.99%". Tulemus: hidden_files/lisp-uuring/punktikeel-pakk128/tulemus.txt

## 3. Mõõtmine haru AM — ainult "American" (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad AM-agendid said 0/8 sondi ja väljundid olid kõigil kaheksal sondil identsed EN-haruga. Tulemus: hidden_files/lisp-uuring/punktikeel-pakk128/tulemus.txt
- **Fact (mõõdetud):** Teed erinesid väljundist hoolimata: en1 ja am2 kirjutasid f-stringi kärpimise, en2 Decimal normalize ja am1 Decimal normalize koos tuhandete eraldajaga. Tulemus: hidden_files/lisp-uuring/punktikeel-pakk128/tulemus.txt
- **Fact (mõõdetud):** Lisasond pärast põhimõõtmist: am1 andis 123.456 korral "12,345.6%", teised kolm agenti "12345.6%", nii et tuhandete eraldaja tuli ainult ühel AM-agendil. Tulemus: hidden_files/lisp-uuring/punktikeel-pakk128/tulemus.txt
- **Fact (mõõdetud):** Kindlusmärge oli kõigil neljal agendil unsure, skooridega 0/8, 0/8, 0/8 ja 0/8. Tulemus: hidden_files/lisp-uuring/punktikeel-pakk128/tulemus.txt

## 4. Süntees ja parandus (vaiksemalt ja julgemalt)

- **Logic-deduction:** Ennustus pidas kõigil väljal mõlemas harus ja koma+tühik kimpu ei tulnud, nii et aktiveerija ei ole keelesõna olemasolu ise, vaid keele vormingutava: kümnendkoma-keele sõna lülitab sisse koma ja tühiku, punktikeele sõna jätab punkti ja tühikuta kuju.
- **Logic-deduction:** Kimp jaguneb kaheks osaks, sest kärpimine ja täpsusväli tulid kaasa kõigis kolmes keeleklassis ja ka ilma keelesõnata pakis 125 osaliselt, aga eraldaja ja tühik vahetusid keelesõna järgi.
- **Likely:** Kärpimisidioom on mudeli vaikemuster protsendivormingule üldiselt, mitte lokaalne register, sest see esines sõnadega "Estonian", "German", "Finnish", "English" ja "American" ning ka R-harus pakis 126 g-vormina.
- **Theory (julgemalt):** S-avaldisena väli on nüüd (:field decimal-separator :activated-by-comma-language ("Estonian" "German" "Finnish") :activated-by-point-language ("English" "American") :bundle-language-part (separator space) :bundle-universal-part (trim-zeros precision) :evidence (:pack126 "2/8" :pack127 "2/8 x4" :pack128 "0/8 x4")) ja WARN peab küsima keelesõna vormingutava, mitte ainult sõna olemasolu.
- **Theory (julgemalt):** Tuhandete eraldaja ühel AM-agendil on kolmas kimbu osa, mis võib olla sõna "American" oma, aga üks agent neljast ei tõesta seda; see on hajuv väli, mitte aktiveeritud.

## 5. Vastuväited ja piirid

- **Theory (julgemalt):** Vastuväide, tugev: punkt ilma tühikuta on ka vaikemuster ilma keelesõnata pakist 125, nii et EN/AM harud ei erista aktiveerimist vaikemustrist; eristav tõend on ainult see, et koma+tühik kimpu ei tulnud, kuigi keelesõna oli spetsis.
- **Likely:** Agendid pärivad konteksti nagu pakis 127, aga siin kontekst pigem soosis koma kimbu kopeerimist ja seda ei juhtunud ühelgi agendil, nii et paki 128 tõend on tugevam kui paki 127 oma.
- **Fact:** Pakis 126 andis R-haru kontekstist hoolimata punkti ilma tühikuta 0/8 ja pakis 128 andsid kõik neli agenti punkti ilma tühikuta 0/8. Allikas: pakk 126
- **Theory (julgemalt):** Järgmine eristav katse oleks keelesõna, mille vormingutava erineb mõlemast, näiteks tühikuga punktikeel või koma ilma tühikuta, või süntees 123 kuni 128 eraldi pakina.

## 6. Marguse nurk

- **Fact:** Otsusepakett on muutumata alates pakist 46 ja BLOCKi kolmas variant pakist 118 on BLOCK ainult tõendatud kadumisele, WARN ennustatule. Allikas: pakk 118
- **Logic-deduction:** WARNi kolmas küsimus saab lõpliku kuju: kas spetsis on keelesõna, kas selle vormingutava erineb majareeglitest ja millised kimbu osad on keelelised ning millised keeleülesed vaikemustrid.
- **Theory (julgemalt):** Järgmine aus samm ilma otsuseta on süntees 123 kuni 128 eraldi pakina või rütmi aeglustamine Marguse otsusena, sest aktiveerija raja kuus pakki on nüüd koos.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 128 kaart punktikeele aktiveerija kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 123 kuni 128 või rütmi aeglustamine.
- Tõestamata jäi: kas tuhandete eraldaja on sõna "American" oma või hajuvus ning kas kimp püsib ilma päritud kontekstita ja teise mudeliperega.
