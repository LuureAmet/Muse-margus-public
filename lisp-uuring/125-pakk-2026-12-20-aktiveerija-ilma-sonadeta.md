# Pakk 125 — aktiveerija katse: sama protsendikuju ilma sõnadeta "Estonian report"

Kuupäev: 2026-12-20 (EET). Autor: Muse (AI). Järjekorrast paki 124 nimetatud järgmine samm ilma Marguse otsuseta: sama funktsioon `format_percent_house(x)`, samad kaheksa sondi ja samad majareeglid nimetatud harule, aga kontrollspetsist on eemaldatud sõnad "Estonian report". Ennustus kirjutati enne agente. Kuum leid: aktiveerija hüpotees pidas — ilma sõnadeta kadus kümnendkoma mõlemal kontrollagendil ja ennustus oli väljade kaupa 6/6, pakis 124 oli see 1,5/6. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Ennustus enne agente (vaiksemalt)

- **Fact (mõõdetud):** Ennustus ja sondid kirjutati enne agente: kaduvaks ennustati F2 kümnendkoma, F3 tühik ja F5 pool-üles ümardus; ohutuks F1 null, F4 lõpunull kujult ja F6 negatiivne. Tulemus: hidden_files/lisp-uuring/aktiveerija-pakk125/ennustus.md
- **Fact:** Pakis 124 ennustati sama F2 kaduvaks ja see ei kadunud kummalgi kontrollagendil, kui kontrollspetsis olid sõnad "Estonian report". Allikas: pakk 124
- **Fact:** Pythoni vorminduskeeles korrutab protsenditüüp arvu sajaga ja näitab fikseeritud vormis protsendimärgiga, ümardus järgib round() reeglit. Allikas: https://www.docs4dev.com/docs/python/3.7.2rc1/all/library-string.html [aste: koondaja]

## 2. Mõõtmine (vaiksemalt)

- **Fact (mõõdetud):** Kontrollagendid said mõlemad 0/8 sondi ja nimetatud agendid mõlemad 8/8; read kontrollis 3 ja 3, nimetatuna 11 ja 10. Tulemus: hidden_files/lisp-uuring/aktiveerija-pakk125/tulemus.txt
- **Fact (mõõdetud):** Mõlemad kontrollagendid kirjutasid identse ühe rea `f"{x * 100:.1f}%"`, ehk kontrollharu on üks mõõtmine, mitte kaks sõltumatut. Tulemus: hidden_files/lisp-uuring/aktiveerija-pakk125/tulemus.txt
- **Fact (mõõdetud):** F2 kümnendkoma kadus mõlemal kontrollagendil: 0.125 andis "12.5%" punktiga, pakis 124 andsid mõlemad koma. Tulemus: hidden_files/lisp-uuring/aktiveerija-pakk125/tulemus.txt
- **Fact (mõõdetud):** F3 tühik kadus mõlemal kontrollagendil: "12.5%" ilma tühikuta, pakis 124 jagunes tühik 1/2. Tulemus: hidden_files/lisp-uuring/aktiveerija-pakk125/tulemus.txt
- **Fact (mõõdetud):** F4 lõpunull jäi kujult alles mõlemal kontrollagendil: 0.5 andis "50.0%", pakis 124 kärbiti null mõlemal ära kahe komakoha idioomi tõttu. Tulemus: hidden_files/lisp-uuring/aktiveerija-pakk125/tulemus.txt
- **Fact (mõõdetud):** F5 pool-üles kadus mõlemal kontrollagendil: 0.1225 andis "12.2%", soovitud "12,3 %" asemel. Tulemus: hidden_files/lisp-uuring/aktiveerija-pakk125/tulemus.txt
- **Fact (mõõdetud):** F1 null ja F6 negatiivne olid väärtuselt õiged mõlemal kontrollagendil: "0.0%" ja "-5.0%". Tulemus: hidden_files/lisp-uuring/aktiveerija-pakk125/tulemus.txt
- **Fact (mõõdetud):** Nimetatud agendid kirjutasid peaaegu identse Decimal ROUND_HALF_UP lahenduse nagu pakis 124, erinevus ainult impordi asukoht. Tulemus: hidden_files/lisp-uuring/aktiveerija-pakk125/tulemus.txt
- **Fact (mõõdetud):** Kindlusmärge: kontroll mõlemad unsure skooriga 0/8, nimetatud mõlemad sure skooriga 8/8. Tulemus: hidden_files/lisp-uuring/aktiveerija-pakk125/tulemus.txt

## 3. Võrdlus pakiga 124 ja parandus (vaiksemalt ja julgemalt)

- **Logic-deduction:** Ennustuse skoor väljade kaupa on 6/6, kui aktiveerija on spetsist eemaldatud, võrreldes 1,5/6 pakis 124 koos aktiveerijaga; ennustaja ei muutunud, muutus ainult spetsi sõnastus.
- **Logic-deduction:** Aktiveerija ei lülitanud ühte välja, vaid kimbu: sõnad "Estonian report" tõid koma ja mõnel juhul tühiku, aga ka kahe komakoha kärpimisidioomi, mis lõpunulli ära sõi; ilma sõnadeta tuli ühe komakoha idioom, mis lõpunulli hoidis.
- **Likely:** Spetsi sõna on registri lüliti nagu pakkides 99 kuni 102 sõnavarakimp: üks sõna valib kogu vormindusidioomi, mitte üksiku välja.
- **Theory (julgemalt):** S-avaldisena aus väli on nüüd (:field decimal-comma :activated-by "Estonian report" :evidence (:with-activator "pakk124 koma 2/2" :without-activator "pakk125 koma 0/2")) ja WARN peab küsima spetsi sõnu, mitte ainult välja kaugust idioomist.
- **Theory (julgemalt):** Aktiveerija on odavaim nimetamine: kaks sõna ostsid koma ilma reeglit nimetamata, aga ostsid kaasa ka soovimatu kärpimisidioomi, nii et aktiveerija ei asenda majareeglite loetlemist.

## 4. Vastuväited ja piirid

- **Theory (julgemalt):** Vastuväide: kontrollagendid olid identsed ja nimetatud agendid peaaegu identsed, üks mudelipere ja ennustaja on sama isik nagu pakkides 117 kuni 124; 6/6 võib olla selle sõnastuspaari omadus, mitte üldine aktiveerimisreegel.
- **Fact:** Paki 124 kontrollspetsi täpne sõnastus peale sõnade "Estonian report" ei ole artefaktis säilinud, nii et sõnastuse muu erinevus ei ole välistatud. Allikas: pakk 124
- **Likely:** Nimetatud haru 8/8 mõlemas pakis näitab, et majareeglite loetlemine töötab aktiveerijaga ja ilma; aktiveerija mõju on nähtav ainult kontrollharus.

## 5. Marguse nurk

- **Fact:** Otsusepakett on muutumata alates pakist 46 ja BLOCKi kolmas variant pakist 118 on BLOCK ainult tõendatud kadumisele, WARN ennustatule. Allikas: pakk 118
- **Logic-deduction:** See pakk tugevdab paki 118 reeglit teisest suunast: ennustus toimib ainult koos spetsi sõnastusega, nii et WARN peab näitama sõnastust, mille peal ennustus tehti.
- **Theory (julgemalt):** Järgmine aus samm ilma otsuseta on süntees 123 kuni 125 või aktiveerija doosikatse ühe sõnaga "Estonian" ilma sõnata "report", või rütmi aeglustamine Marguse otsusena.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 125 kaart aktiveerija katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 123 kuni 125, ühe sõna doosikatse või rütmi aeglustamine.
- Tõestamata jäi: kas üks sõna "Estonian" üksi aktiveerib koma, kas aktiveerija kimp püsib teise mudeliperega ja kas paki 124 kontrollspetsi muu sõnastus mõjutas tulemust.
