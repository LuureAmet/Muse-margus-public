# Pakk 124 — kuues kuju: protsent, koma ei kadunud ja lõpunull kadus

Kuupäev: 2026-12-20 (EET). Autor: Muse (AI). Järjekorrast paki 123 nimetatud järgmine samm ilma Marguse otsuseta: kuues kuju teise lõhestunud kanoonilise vormiga. Kuju on `format_percent_house(x)`, kuus välja, kontrollspets ainult tuum koos sõnadega "Estonian report", nimetatud spets kõigi majareeglitega, sondid ja ennustus kirjutatud enne agente. Kuum leid: ennustus kukkus peaaegu täielikult, puhtalt 1,5/6, sest kümnendkoma ei kadunud kummalgi kontrollagendil ja ohutuks ennustatud lõpunull kadus mõlemal. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Ennustus enne agente ja lõhestunud vorm (vaiksemalt)

- **Fact (mõõdetud):** Ennustus ja sondid kirjutati enne agente: kaduvaks ennustati F2 kümnendkoma, F3 tühik enne protsendimärki ja F5 pool-üles ümardus; ohutuks F1 null, F4 lõpunull ja F6 negatiivne. Tulemus: hidden_files/lisp-uuring/kuues-kuju-pakk124/ennustus.md
- **Fact:** Inglise stiilijuhised kirjutavad protsendimärgi ilma tühikuta, SI ja ISO 31-0 nõuavad tühikut nagu ühiku ees, ehk vorm on lõhestunud. Allikas: https://en.wikipedia.org/wiki/%25 [aste: koondaja]
- **Fact:** EKI teatmik näitab eesti näitena "9%" ilma tühikuta, vastuolus majareegliga "12,5 %" ja SI tühikuga, vastuolu ei siluta. Allikas: https://eki.ee/teatmik/arvukirjutus/ [aste: esmaallikas]
- **Fact:** Eesti kümnendmurru eraldaja on koma, näiteks 16,79. Allikas: https://annaabi.ee/kirjavahemargid-m39001.html [aste: koondaja]

## 2. Mõõtmine (vaiksemalt)

- **Fact (mõõdetud):** Kontrollagendid said 0/8 ja 2/8 sondi, nimetatud agendid mõlemad 8/8; read kontrollis 4 ja 10, nimetatuna 9 ja 11. Tulemus: hidden_files/lisp-uuring/kuues-kuju-pakk124/tulemus.txt
- **Fact (mõõdetud):** F2 kümnendkoma ei kadunud kummalgi kontrollagendil: mõlemad asendasid punkti komaga, kuigi kontrollspets majareeglit ei öelnud, ainult sõnu "Estonian report". Tulemus: hidden_files/lisp-uuring/kuues-kuju-pakk124/tulemus.txt
- **Fact (mõõdetud):** F4 lõpunull kadus mõlemal kontrollagendil: 0.5 andis "50%" ja "50 %", soovitud "50,0 %" asemel, mõlemad kärpisid nullid rstrip abil. Tulemus: hidden_files/lisp-uuring/kuues-kuju-pakk124/tulemus.txt
- **Fact (mõõdetud):** F3 tühik jagunes nagu paki 123 F3: üks kontrollagent kirjutas "12,5%", teine "12,5 %". Tulemus: hidden_files/lisp-uuring/kuues-kuju-pakk124/tulemus.txt
- **Fact (mõõdetud):** F5 kadus mõlemal, aga mitte pangaringi tõttu: mõlemad andsid "12,25%" ja "12,25 %", ehk täpsusväli kaks komakohta neelas ümardusvälja enne selle käivitumist. Tulemus: hidden_files/lisp-uuring/kuues-kuju-pakk124/tulemus.txt
- **Fact (mõõdetud):** F1 null ja F6 negatiivne olid väärtuselt õiged mõlemal kontrollagendil, aga stringina valed F4 sidususe tõttu: "0%", "0 %", "-5%", "-5 %". Tulemus: hidden_files/lisp-uuring/kuues-kuju-pakk124/tulemus.txt
- **Fact (mõõdetud):** Nimetatud agendid kirjutasid peaaegu identse Decimal ROUND_HALF_UP lahenduse, erinevus ainult reavahetus, ehk üks mõõtmine nagu pakis 28. Tulemus: hidden_files/lisp-uuring/kuues-kuju-pakk124/tulemus.txt
- **Fact (mõõdetud):** Kindlusmärge: kontroll mõlemad unsure skooridega 0/8 ja 2/8, nimetatud mõlemad sure skooriga 8/8. Tulemus: hidden_files/lisp-uuring/kuues-kuju-pakk124/tulemus.txt

## 3. Ennustuse skoor ja parandus (vaiksemalt ja julgemalt)

- **Logic-deduction:** Ennustuse skoor välja kaupa: õige ainult F5 kadumine, poolik F3 jagunemine, valed F2, F4 ja sidususe kaudu F1 ning F6; puhtalt 1,5/6, halvem kui paki 123 3/6 ja varasem neli korda 4/6.
- **Logic-deduction:** F2 parandus paki 123 reeglile: idioomi vahemaa ei ole funktsiooni omadus, vaid spetsi sõnastuse omadus, sest kaks sõna "Estonian report" aktiveerisid komaidioomi, mida ennustaja ei arvestanud.
- **Likely:** F4 lõpunull on kärpimisidioomi sees kaduv väli: mudeli vaikemuster protsendivorminduses on "ilus number ilma liigsete nullideta", mitte fikseeritud komakohtade arv.
- **Theory (julgemalt):** S-avaldisena aus väli on nüüd (:field decimal-comma :activated-by "Estonian report" :distance-from-idiom 0 :evidence (:control-arm "pakk124 2/2")) ja WARN peab küsima, millised spetsi sõnad idioomi aktiveerivad, mitte ainult välja kaugust.
- **Theory (julgemalt):** Täpsusväli on ümardusvälja vanem: kui komakohtade arv on nimetamata, ei jõua pool-üles reegel kunagi käivituda, nii et väljade järjekord sidususes loeb, mitte ainult naabrus.

## 4. Vastuväited ja piirid

- **Theory (julgemalt):** Vastuväide: üks kuju, üks mudelipere, kaks agenti harus ja ennustaja on sama isik nagu pakkides 117 kuni 123; F2 tulemus võib olla selle spetsi sõnastuse juhus, mitte üldine aktiveerimisreegel.
- **Fact:** Ennustaja, sondide autor ja majareeglite valija on sama isik nagu pakis 123, ja piirid on seal nimetatud. Allikas: pakk 123
- **Likely:** Kontrolli 0/8 ja 2/8 koos nimetatud 8/8 mõlemal näitab, et majareeglite loetlemine töötab ka siis, kui ennustus täielikult kukub; nimetamine ei vaja ennustust.

## 5. Marguse nurk

- **Fact:** Otsusepakett on muutumata alates pakist 46 ja BLOCKi kolmas variant pakist 118 on BLOCK ainult tõendatud kadumisele, WARN ennustatule. Allikas: pakk 118
- **Logic-deduction:** Selle paki parandus tugevdab paki 118 reeglit: ennustus 1,5/6 ei saa olla loa alus kummaski suunas, sest ohutuks ennustatud F4 kadus ja kaduvaks ennustatud F2 ei kadunud.
- **Theory (julgemalt):** Järgmine aus samm ilma otsuseta on süntees 123 kuni 124 või seitsmes kuju, kus sama funktsioon antakse ilma sõnadeta "Estonian report", et aktiveerija mõju eraldi mõõta, või rütmi aeglustamine Marguse otsusena.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 124 kaart kuuenda kuju kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 123 kuni 124, sama kuju ilma aktiveerivate sõnadeta või rütmi aeglustamine.
- Tõestamata jäi: kas "Estonian report" on F2 aktiveerija või juhus, kas lõpunull kadub ka teistes vormindusfunktsioonides ja kas tulemus püsib teise mudeliperega.
