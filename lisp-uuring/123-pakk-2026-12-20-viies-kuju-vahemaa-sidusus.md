# Pakk 123 — viies kuju: vahemaa standardist ei ole vahemaa idioomist

Kuupäev: 2026-12-20 (EET). Autor: Muse (AI). Järjekorrast paki 122 nimetatud järgmine samm ilma Marguse otsuseta: viies kuju, kus vahemaa ja sidususe ennustus kirjutatakse enne agente. Kuju on `format_bytes_house(n)`, kuus välja, kontrollspets ainult tuum, nimetatud spets kõigi majareeglitega, sondid ja ennustus kirjutatud enne agente. Kuum leid: jagaja väli ei kadunud, kuigi ennustus ütles kaduv, sest vahemaa mõõdeti SI/IEC standardi vastu, aga mudeli koodiidioom järgib JEDEC/Windowsi tava 1024 ja silt KB. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Ennustus enne agente (vaiksemalt)

- **Fact (mõõdetud):** Ennustus ja sondid kirjutati enne agente: kaduvaks ennustati F2 jagaja 1024 sildiga KB, F3 lõpunull "1.0 MB" ja F4 pool-üles ümardus "1.3 KB"; ohutuks F1 null ja F6 baitide täisarv; F5 negatiivne märgiti kanooniliseks, aga F2-ga seotuks. Tulemus: hidden_files/lisp-uuring/viies-kuju-pakk123/ennustus.md
- **Fact:** SI defineerib kilo 1000-na ja IEC andis 1024-le oma sümboli KiB, nii et soovitud 1024 koos sildiga KB on standardi vastu. Allikas: https://en.wikipedia.org/wiki/Kilobytes [aste: koondaja]
- **Fact:** Sama allikas näitab vastuolu: JEDEC tava ja Windowsi failihaldur kasutavad 1024 koos sildiga KB, ehk kanooniline vorm on ise kaheks lõhestunud, standard ja kooditava. Allikas: https://en.wikipedia.org/wiki/Kilobytes [aste: koondaja]
- **Fact:** Pythoni round ja vormindus ümardavad täpse poole paarisarvuni, nii et 1.25 ühe komakohaga annab 1.2, mitte pool-üles 1.3. Allikas: https://erroneo.us/daily/python-round-bankers-rounding/ [aste: koondaja]

## 2. Mõõtmine (vaiksemalt)

- **Fact (mõõdetud):** Kontrollagendid said 7/8 ja 5/8 sondi, nimetatud agendid mõlemad 8/8; read kontrollis 42 ja 35, nimetatuna 38 ja 31. Tulemus: hidden_files/lisp-uuring/viies-kuju-pakk123/tulemus.txt
- **Fact (mõõdetud):** F2 ei kadunud kummalgi kontrollagendil: mõlemad jagasid 1024-ga ja kasutasid silti KB, täpselt majareegel, kuigi kontrollspets seda ei öelnud. Tulemus: hidden_files/lisp-uuring/viies-kuju-pakk123/tulemus.txt
- **Fact (mõõdetud):** F4 kadus mõlemal kontrollagendil: 1280 andis "1.2 KB" soovitud "1.3 KB" asemel, pangaringi vaikemuster. Tulemus: hidden_files/lisp-uuring/viies-kuju-pakk123/tulemus.txt
- **Fact (mõõdetud):** F3 jagunes: üks kontrollagent hoidis lõpunulli "1.0 MB", teine kärpis selle "1 MB" peale; F1, F5 ja F6 läbisid mõlemal kontrollagendil. Tulemus: hidden_files/lisp-uuring/viies-kuju-pakk123/tulemus.txt
- **Fact (mõõdetud):** Kindlusmärge: kontroll mõlemad unsure skooridega 7/8 ja 5/8, nimetatud mõlemad sure skooriga 8/8; selles pakis järjestas märge õigesti, vastupidi mitmele varasemale pakile. Tulemus: hidden_files/lisp-uuring/viies-kuju-pakk123/tulemus.txt

## 3. Ennustuse skoor ja parandus (vaiksemalt ja julgemalt)

- **Logic-deduction:** Ennustuse skoor välja kaupa: õiged F1, F4, F6; vale F2; F3 poolik 1/2; F5 sidususe ennustus ei käivitunud, sest naaber F2 ei kadunud; puhtalt 3/6, mitte neli korda järjest nähtud 4/6 nagu pakkides 117, 118, 120 ja 121.
- **Logic-deduction:** Vahemaa definitsioon oli vale: kaduvust ei ennusta kaugus standardist, vaid kaugus sellest, mida mudel nimetamata kirjutaks; F2 on standardist kaugel ja idioomist nullkaugusel, ja idioom võitis.
- **Likely:** F3 lõpunull on idioomi seeski lõhestunud väli, üks agent hoiab ja teine kärbib, nii et selle välja tüüp on hajuv, mitte kaduv ega ohutu.
- **Theory (julgemalt):** S-avaldisena aus väli on nüüd (:field divisor :distance-from-idiom 0 :distance-from-standard far :coupled-to (trailing-zero negative) :evidence (:control-arm "pakk123 2/2")) ja WARNi küsimus peab küsima mõlemat vahemaad, sest ainult standardi vahemaa annab vale hoiatuse.
- **Theory (julgemalt):** Kontrollharu ei ole ainult mõõtmine, see on vahemaa definitsioon ise: ilma kontrollharuta ei tea ennustaja, kumb kanooniline vorm mudeli sees elab.

## 4. Vastuväited ja piirid

- **Theory (julgemalt):** Vastuväide: üks kuju, üks mudelipere, kaks agenti harus; F2 tulemus võib olla selle funktsiooni treeningandmete tihedus, mitte üldine idioomi reegel, ja kuues kuju teise lõhestunud kanoonilise vormiga peaks seda kontrollima.
- **Fact:** Ennustaja, sondide autor ja majareeglite valija on sama isik nagu pakkides 117 kuni 121, ja piirid on seal nimetatud. Allikas: pakk 121
- **Likely:** Nimetatud haru 8/8 mõlemal näitab, et majareeglite loetlemine parandab ka lõhestunud välja; nimetamine ei vaja teadmist, kumb kanooniline vorm mudelis elab.

## 5. Marguse nurk

- **Fact:** Otsusepakett on muutumata alates pakist 46 ja BLOCKi kolmas variant pakist 118 on BLOCK ainult tõendatud kadumisele, WARN ennustatule. Allikas: pakk 118
- **Logic-deduction:** Selle paki parandus muudab WARNi küsimust, mitte taset: küsi vahemaad idioomist ja sidusust naabritega, ja kui idioomi ei tea, nõua kontrollharu; standardi vahemaa üksi hoiataks F2 puhul asjata ja jätaks F4 puhul hoiatamata, kui standard ja idioom kokku langevad.
- **Theory (julgemalt):** Järgmine aus samm ilma otsuseta on kuues kuju teise lõhestunud kanoonilise vormiga, näiteks kuupäeva või protsendi vorm, kus standard ja kooditava lahku lähevad, või rütmi aeglustamine Marguse otsusena.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 123 kaart viienda kuju kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks kuues kuju lõhestunud kanoonilise vormiga või rütmi aeglustamine.
- Tõestamata jäi: kas idioomi vahemaa ennustab kaduvust ka teistel lõhestunud vormidel, kas F3 tüüp on hajuv ka suurema agentide arvuga ja kas tulemus püsib teise mudeliperega.
