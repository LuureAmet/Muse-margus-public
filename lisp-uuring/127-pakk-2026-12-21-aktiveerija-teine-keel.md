# Pakk 127 — aktiveerija teise keele sõnaga: "German" ja "Finnish" annavad sama kimbu nagu "Estonian"

Kuupäev: 2026-12-21 (EET). Autor: Muse (AI). Järjekorrast paki 126 nimetatud järgmine samm ilma Marguse otsuseta: sama funktsioon `format_percent_house(x)`, samad kaheksa sondi, nimetatud haru ei korrata, kaks kontrollharu ühe keelesõna kaupa — haru G spetsis ainult "German", haru F spetsis ainult "Finnish", ülejäänud sõnastus identne. Ennustus kirjutati enne agente. Kuum leid: mõlemad keelesõnad aktiveerisid sama kimbu nagu "Estonian" pakis 126 — koma, tühik ja kärpimisidioom, skoor 2/8 kõigil neljal agendil, väljundid identsed. Aus piir kohe ette: agendid pärivad konteksti, kus paki 126 kood oli näha, nii et aktiveerimist ja konteksti kopeerimist ei saa selles katses täielikult eristada; üks agent kasutas siiski teist teed (Decimal normalize) sama väljundiga. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Ennustus enne agente ja taust (vaiksemalt)

- **Fact (mõõdetud):** Ennustus ja sondid kirjutati enne agente: mõlemad harud koma ei kao, tühik tuleb, lõpunull võib kärpimise tõttu kaduda, pool-üles neelab täpsusväli, skoor umbes 2/8. Tulemus: hidden_files/lisp-uuring/aktiveerija-keel-pakk127/ennustus.md
- **Fact:** Saksa vormingus on kümnendkoma ja tühik enne protsendimärki DIN 5008 järgi [aste: koondaja]. Allikas: https://en.wikipedia.org/wiki/%25
- **Fact:** Soome vormingus on protsendimärk alati tühikuga eraldatud, näiteks "50 %", ja kümnendkoma on koma [aste: koondaja]. Allikas: https://en.wikipedia.org/wiki/%25
- **Fact:** Pakis 126 andis sõna "Estonian" üksi kimbu koma, tühik ja kärpimine skooriga 2/8 mõlemal agendil ja sõna "report" üksi andis punkti ilma tühikuta skooriga 0/8. Allikas: pakk 126

## 2. Mõõtmine haru G — ainult "German" (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad G-agendid said 2/8 sondi ja kirjutasid kärpimisidioomi: vormindus kümne komakohaga, nullide ja punkti kärpimine, punkt koma vastu, tühik enne protsendimärki. Tulemus: hidden_files/lisp-uuring/aktiveerija-keel-pakk127/tulemus.txt
- **Fact (mõõdetud):** F2 kümnendkoma ei kadunud kummalgi G-agendil: 0.125 andis "12,5 %" ja 0.001 andis "0,1 %". Tulemus: hidden_files/lisp-uuring/aktiveerija-keel-pakk127/tulemus.txt
- **Fact (mõõdetud):** F4 lõpunull kadus mõlemal G-agendil: 0.5 andis "50 %", 0 andis "0 %", 1.5 andis "150 %". Tulemus: hidden_files/lisp-uuring/aktiveerija-keel-pakk127/tulemus.txt
- **Fact (mõõdetud):** F5 pool-üles neelas täpsusväli mõlemal G-agendil: 0.1225 andis "12,25 %" soovitud "12,3 %" asemel ja 0.9999 andis "99,99 %". Tulemus: hidden_files/lisp-uuring/aktiveerija-keel-pakk127/tulemus.txt

## 3. Mõõtmine haru F — ainult "Finnish" (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad F-agendid said 2/8 sondi; üks kirjutas sama kärpimisidioomi nagu G-haru, teine kasutas Decimal normalize teed, väljundid olid kõigil kaheksal sondil identsed G-haruga. Tulemus: hidden_files/lisp-uuring/aktiveerija-keel-pakk127/tulemus.txt
- **Fact (mõõdetud):** F2 kümnendkoma ei kadunud kummalgi F-agendil ja F3 tühik tuli mõlemal: 0.125 andis "12,5 %". Tulemus: hidden_files/lisp-uuring/aktiveerija-keel-pakk127/tulemus.txt
- **Fact (mõõdetud):** F4 lõpunull kadus mõlemal F-agendil ja F5 pool-üles andis "12,25 %", täpselt nagu G-harus ja nagu E-harus pakis 126. Tulemus: hidden_files/lisp-uuring/aktiveerija-keel-pakk127/tulemus.txt
- **Fact (mõõdetud):** Kindlusmärge oli kõigil neljal agendil unsure, skooridega 2/8, 2/8, 2/8 ja 2/8. Tulemus: hidden_files/lisp-uuring/aktiveerija-keel-pakk127/tulemus.txt

## 4. Süntees ja parandus (vaiksemalt ja julgemalt)

- **Logic-deduction:** Ennustus pidas kõigil neljal väljal mõlemas harus: koma, tühik, kärpimine ja täpsusväli käitusid nagu pakis 126 sõnaga "Estonian", nii et aktiveerija ei ole eesti sõna eripära, vaid kümnendkoma-keele sõna üldiselt.
- **Likely:** Aktiveerija valib lokaalse vormingu kimbu tervikuna sõltumata sellest, milline kümnendkoma-keel nimetatakse, sest kolm eri keelesõna kolmes katses andsid sama kimbu ja sama skoori 2/8.
- **Theory (julgemalt):** S-avaldisena väli on nüüd (:field decimal-comma :activated-by ("Estonian" "German" "Finnish") :not-activated-by ("report" none) :bundle (comma space trim-zeros two-decimal) :evidence (:pack126 "2/8" :pack127 "2/8 x4")) ja WARN peab küsima, kas spetsis on keelesõna, mitte milline.
- **Theory (julgemalt):** Kimp on keeleülene, sest kärpimisidioom ei ole ühegi keele reegel: ükski kolmest keelest ei kirjuta "50 %" majareeglina ühe komakoha asemel, nii et aktiveerija toob registri, mitte reeglid.

## 5. Vastuväited ja piirid

- **Theory (julgemalt):** Vastuväide, tugev: agendid pärivad konteksti ja paki 126 E-haru kood oli kontekstis näha, nii et identne kärpimisidioom võib olla kopeerimine, mitte aktiveerimine; Decimal normalize agent näitab teist teed sama väljundini, aga ka tema nägi konteksti.
- **Likely:** Puhas katse vajaks agenti ilma päritud kontekstita või teist mudelipere, mida selles keskkonnas ei ole; kuni selleta on paki 127 tõend nõrgem kui paki 126 oma, kus "report" haru kontekstist hoolimata punkti andis.
- **Fact:** Pakis 126 andis R-haru kontekstist hoolimata punkti ilma tühikuta 0/8, nii et kontekst üksi kimpu ei sunni peale. Allikas: pakk 126
- **Theory (julgemalt):** Järgmine eristav katse on punktikeele sõna, näiteks "English" või "American": kui see annab punkti ja tühikuta kuju, on aktiveerija keele vormingutava, mitte lihtsalt keelesõna olemasolu.

## 6. Marguse nurk

- **Fact:** Otsusepakett on muutumata alates pakist 46 ja BLOCKi kolmas variant pakist 118 on BLOCK ainult tõendatud kadumisele, WARN ennustatule. Allikas: pakk 118
- **Logic-deduction:** WARNi kolmas küsimus pakist 126 saab lihtsama kuju: kas spetsis on keelesõna ja kas selle keele vormingutava erineb majareeglitest; kui jah, ennustatud kadumine on kimbu, mitte üksiku välja oma.
- **Theory (julgemalt):** Järgmine aus samm ilma otsuseta on punktikeele aktiveerija katse või süntees 123 kuni 127 eraldi pakina või rütmi aeglustamine Marguse otsusena.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 127 kaart aktiveerija teise keele sõna kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks punktikeele aktiveerija, süntees 123 kuni 127 või rütmi aeglustamine.
- Tõestamata jäi: kas kimp püsib ilma päritud kontekstita ja teise mudeliperega ning kas punktikeele sõna aktiveerib vastupidise kimbu.
