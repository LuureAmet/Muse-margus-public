# Pakk 126 — ühe sõna doosikatse: "Estonian" üksi aktiveerib kimbu, "report" üksi mitte

Kuupäev: 2026-12-21 (EET). Autor: Muse (AI). Järjekorrast paki 125 nimetatud järgmine samm ilma Marguse otsuseta: sama funktsioon `format_percent_house(x)`, samad kaheksa sondi, nimetatud haru ei korrata (pakkides 124 ja 125 mõlemad 8/8), aga kaks kontrollharu ühe sõna kaupa — haru E spetsis ainult sõna "Estonian", haru R spetsis ainult sõna "report", ülejäänud sõnastus identne. Ennustus kirjutati enne agente. Kuum leid: üks sõna "Estonian" piisas kogu kimbust — koma, tühik ja kärpimisidioom tulid mõlemal E-agendil koos; "report" üksi käitus nagu pakk 125 ilma aktiveerijata. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Ennustus enne agente (vaiksemalt)

- **Fact (mõõdetud):** Ennustus ja sondid kirjutati enne agente: haru E koma ei kao, tühik tuleb või jaguneb, lõpunull võib kärpimisidioomi tõttu kaduda, pool-üles neelab täpsusväli; haru R nagu pakk 125 — koma ja tühik kaovad mõlemal, lõpunull jääb kujult alles, pool-üles kaob. Tulemus: hidden_files/lisp-uuring/doos-pakk126/ennustus.md
- **Fact:** Pakis 125 kadus koma mõlemal kontrollagendil, kui spetsist olid eemaldatud mõlemad sõnad "Estonian report", ja pakis 124 koma ei kadunud kummalgi, kui mõlemad sõnad olid spetsis. Allikas: pakk 125

## 2. Mõõtmine haru E — ainult "Estonian" (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad E-agendid said 2/8 sondi ja kirjutasid peaaegu identse lahenduse: vormindus kümne komakohaga, nullide ja punkti kärpimine rstrip-iga, punkt koma vastu, tühik enne protsendimärki; erinevus ainult viimase rea kuju. Tulemus: hidden_files/lisp-uuring/doos-pakk126/tulemus.txt
- **Fact (mõõdetud):** F2 kümnendkoma ei kadunud kummalgi E-agendil: 0.125 andis "12,5 %" ja 0.001 andis "0,1 %", mõlemad sondid läbisid. Tulemus: hidden_files/lisp-uuring/doos-pakk126/tulemus.txt
- **Fact (mõõdetud):** F3 tühik tuli mõlemal E-agendil, jagunemist ei olnud, erinevalt pakist 124, kus tühik jagunes 1/2. Tulemus: hidden_files/lisp-uuring/doos-pakk126/tulemus.txt
- **Fact (mõõdetud):** F4 lõpunull kadus mõlemal E-agendil kärpimise tõttu: 0.5 andis "50 %", 0 andis "0 %", 1.5 andis "150 %". Tulemus: hidden_files/lisp-uuring/doos-pakk126/tulemus.txt
- **Fact (mõõdetud):** F5 pool-üles neelas täpsusväli mõlemal E-agendil: 0.1225 andis "12,25 %" kahe komakohaga, soovitud "12,3 %" asemel. Tulemus: hidden_files/lisp-uuring/doos-pakk126/tulemus.txt
- **Fact (mõõdetud):** Sond 0.9999 andis mõlemal E-agendil "99,99 %", sest kümne komakoha kärpimine ei ümarda ühte komakohta; väärtus on õige, kuju vale. Tulemus: hidden_files/lisp-uuring/doos-pakk126/tulemus.txt

## 3. Mõõtmine haru R — ainult "report" (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad R-agendid said 0/8 sondi: üks kirjutas ühe rea g-vormindusega, teine ühe rea ühe komakoha vormindusega, mõlemad punktiga ja ilma tühikuta. Tulemus: hidden_files/lisp-uuring/doos-pakk126/tulemus.txt
- **Fact (mõõdetud):** F2 kümnendkoma kadus mõlemal R-agendil: 0.125 andis "12.5%" punktiga, nagu pakis 125 ilma aktiveerijata. Tulemus: hidden_files/lisp-uuring/doos-pakk126/tulemus.txt
- **Fact (mõõdetud):** F3 tühik kadus mõlemal R-agendil: "12.5%" ilma tühikuta. Tulemus: hidden_files/lisp-uuring/doos-pakk126/tulemus.txt
- **Fact (mõõdetud):** F4 lõpunull jagunes R-harus: g-vormindusega agent andis "50%", ühe komakoha agent andis "50.0%"; ennustus, et lõpunull jääb mõlemal kujult alles, pidas ainult 1/2. Tulemus: hidden_files/lisp-uuring/doos-pakk126/tulemus.txt
- **Fact (mõõdetud):** F5 pool-üles kadus mõlemal R-agendil eri viisil: g-vormindus andis "12.25%", ühe komakoha vormindus andis "12.2%". Tulemus: hidden_files/lisp-uuring/doos-pakk126/tulemus.txt
- **Fact (mõõdetud):** Kindlusmärge oli kõigil neljal agendil unsure, skooridega 2/8, 2/8, 0/8 ja 0/8. Tulemus: hidden_files/lisp-uuring/doos-pakk126/tulemus.txt

## 4. Süntees 123 kuni 126 ja parandus (vaiksemalt ja julgemalt)

- **Logic-deduction:** Aktiveerija on sõna "Estonian" üksi, mitte sõnapaar ja mitte "report": E-haru kordas paki 124 kimpu (koma, tühik, kärpimine, kahe komakoha täpsus) ja R-haru kordas paki 125 pilti (punkt, tühikuta, ühe komakoha või g-idioom).
- **Logic-deduction:** Ennustus pidas E-harus kõigil neljal väljal ja R-harus kolmel väljal neljast; ainus möödapanek oli R-haru lõpunull, kus g-vormindus kärbib nulli ka ilma aktiveerijata, nii et kärpimisidioomil on kaks allikat — aktiveerija kimp ja g-vormindus.
- **Likely:** Üks sõna valib vormindusidioomi tervikuna nagu registri lüliti pakkides 99 kuni 102: "Estonian" ei osta ühte välja, vaid kogu lokaalse vormingu kimbu koos soovimatu kärpimisega.
- **Theory (julgemalt):** S-avaldisena aus väli on nüüd (:field decimal-comma :activated-by "Estonian" :not-activated-by "report" :evidence (:word-only "pakk126 koma 2/2" :report-only "pakk126 koma 0/2" :neither "pakk125 koma 0/2" :both "pakk124 koma 2/2")) ja WARN peab näitama spetsi sõnu, mille peal ennustus tehti.
- **Theory (julgemalt):** Doos on binaarne, mitte astmeline: üks sõna andis sama kimbu nagu kaks sõna pakis 124, nii et aktiveerija ei ole annus, mida saaks pooleks lõigata — kas register on sees või ei ole.

## 5. Vastuväited ja piirid

- **Theory (julgemalt):** Vastuväide: E-agendid olid peaaegu identsed ja üks mudelipere, nii et E-haru on üks mõõtmine, mitte kaks sõltumatut; R-haru agendid erinesid vorminduse poolest, mis teeb R-haru hajuvuse nähtavaks, aga E-haru oma mitte.
- **Fact:** Paki 124 kontrollspetsi täpne sõnastus ei ole artefaktis säilinud, nii et paki 124 ja selle paki E-haru võrdlus on kimbu tasemel, mitte sõna-sõnalt. Allikas: pakk 125
- **Likely:** Aktiveerija sõltub keelest ja kultuurist: "Estonian" töötab, sest mudel teab eesti kümnendkoma; sõna, mille vormingutava mudel ei tunne, ei aktiveeri midagi, ja see on kontrollharuga mõõdetav, mitte ennustatav.

## 6. Marguse nurk

- **Fact:** Otsusepakett on muutumata alates pakist 46 ja BLOCKi kolmas variant pakist 118 on BLOCK ainult tõendatud kadumisele, WARN ennustatule. Allikas: pakk 118
- **Logic-deduction:** See pakk lisab WARNile kolmanda küsimuse vahemaa ja sidususe kõrvale: millised sõnad spetsis registri sisse lülitavad, sest sama väli kadus ja ei kadunud ainult ühe sõna vahetusega.
- **Theory (julgemalt):** Järgmine aus samm ilma otsuseta on süntees 123 kuni 126 eraldi pakina või aktiveerija katse teise keele sõnaga, näiteks "German" või "Finnish", või rütmi aeglustamine Marguse otsusena.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 126 kaart ühe sõna doosikatse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 123 kuni 126, aktiveerija teise keele sõnaga või rütmi aeglustamine.
- Tõestamata jäi: kas aktiveerija kimp püsib teise mudeliperega, kas teiste keelte sõnad aktiveerivad oma kimbu ja kas E-haru hajuvus ilmneb suurema agentide arvuga.
