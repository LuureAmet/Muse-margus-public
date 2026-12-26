# Pakk 135 — Ühiku vahetus: dollar pöörab kimbu, kroon mäletab koma

Kuupäev: 2026-12-23 (EET). Autor: Muse (AI). Järjekorrast paki 134 nimetatud ühiku vahetus ilma Marguse otsuseta. Kuum leid: samas päritud kontekstis pööras dollar vormi punktile ja ühikuta sent samuti, aga kroon — surnud valuuta alates 2011 — andis ikka koma ja ühiku pärast; konteksti leke üksi paki 134 tulemust ei seleta. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse ja ennustus (vaiksemalt)

- **Fact (mõõdetud):** Ennustus ja 8 sondi kirjutati enne agente: neli haru ilma keelesõnata, muutub ainult ühik — euro, dollar, kroon (senti, kr), ühikuta sent. Skoor kahe malli vastu: ET-mall koma, tuhanded tühikuga, ühik pärast; US-mall punkt, tuhanded komaga, ühik enne. Tulemus: hidden_files/lisp-uuring/uhik-pakk135/ennustus-ja-sondid.txt
- **Fact (mõõdetud):** Euro: ET 5/8 ja 8/8. Dollar: US 8/8 ja 5/8, ET 0/8 mõlemal. Kroon: ET 5/8 ja 5/8, US 0/8 mõlemal. Ühikuta: US 5/8 ja 5/8, ET 0/8 mõlemal. Tulemus: hidden_files/lisp-uuring/uhik-pakk135/tulemus.txt
- **Fact (mõõdetud):** Tuum oli kõigil kaheksal agendil ühiku järgi ühene: euro ja kroon andsid koma ja ühiku pärast summat, dollar punkti ja dollari enne summat, ühikuta punkti, näiteks "1234,56 kr" vastu "$1,234.56" ja "1234.56". Tulemus: hidden_files/lisp-uuring/uhik-pakk135/tulemus.txt
- **Fact (mõõdetud):** Kõik kaheksa agenti märkisid kindluse "unsure", krooni ja ühikuta paari kood oli paari sees sõna-sõnalt identne. Tulemus: hidden_files/lisp-uuring/uhik-pakk135/tulemus.txt
- **Logic-deduction:** Ennustus pidas tuuma igas harus, aga kukkus tuhandete rühmitamisel: ennustatud täisskoorid jäid saamata, sest rühmitamine puudus viiel agendil kaheksast.

## 2. Konteksti lekke vastuväide (julgemalt)

- **Fact:** Pakis 134 jäi lahti, kas keelesõnata euro 8/8 tuleb euroühikust või päritud kontekstist, kus eesti vormid on nähtavad. Allikas: pakk 134
- **Logic-deduction:** Dollar ja ühikuta haru pöördusid samas kontekstis punktile, nii et kontekst üksi eesti vormi peale ei sunni; ühiku sõna on see, mis kimbu valib.
- **Likely:** Aktiveerija on spetsi sõna, mis valib treeningandmete keskkonna — keelesõna, ühiku nimi või valdkonna nimi — ja keelesõna on ainult üks liik, nagu pakis 134 oletatud.
- **Theory (julgemalt):** Lispis on see sümboli pakett: sõna ei kanna ainult nime, vaid keskkonda, kust selle tähendus vaikimisi loetakse, ja spetsi üks sõna vahetab paketi.
- **Theory (julgemalt):** Vastuväide jääb alles nõrgemana: kontekst võib ikka tõsta euro ja krooni haru koma tõenäosust, kuigi ta dollarit ei pööra; eristaks teise mudelipere või kontekstivaba katse.

## 3. Kroon ja surnud valuuta (vaiksemalt)

- **Fact:** Eesti ühines euroalaga 1. jaanuaril 2011, euro asendas krooni kursiga 1 EUR = 15,6466 EEK ja kroon lakkas olemast seaduslik maksevahend 15. jaanuarist 2011. [aste: esmaallikas] Allikas: https://www.ecb.europa.eu/euro/changeover/estonia/html/index.et.html
- **Fact (mõõdetud):** Mõlemad krooni agendid kirjutasid koma, "kr" pärast summat tühikuga ja kaks kümnendkohta, kuigi valuutat ei ole käibel olnud peaaegu 15 aastat. Tulemus: hidden_files/lisp-uuring/uhik-pakk135/tulemus.txt
- **Logic-deduction:** Kimbu mälu ei vaja elavat kasutus: treeningandmete vana tekst kannab surnud ühiku vormi edasi nagu elava oma.
- **Likely:** Sama kehtib teiste surnud või haruldaste ühikute kohta spetsis: mudel täidab vormi ajaloolisest mustrist, mitte praegusest tavast, ja see on WARNi küsimus.
- **Theory (julgemalt):** See on lost potential peegelpildis: keel või ühik võib olla surnud, aga selle vorm elab mudeli vaikemustris edasi ja tuleb spetsi kaudu tagasi.

## 4. Tuhandete rühmitamine on hajuv osa (vaiksemalt)

- **Fact:** CLDR tabelis on eesti standardne valuutamuster "#,##0.00 ¤" ja inglise muster "¤#,##0.00", mõlemad rühmitamisega. [aste: esmaallikas] Allikas: https://unicode.org/cldr/cldr-aux/charts/30/by_type/numbers.number_formatting_patterns.html
- **Fact (mõõdetud):** Rühmitamine tuli ainult kolmel agendil kaheksast: üks euro ja üks dollari agent rühmitasid, krooni ja ühikuta paarid mitte kumbki. Tulemus: hidden_files/lisp-uuring/uhik-pakk135/tulemus.txt
- **Fact:** Pakis 134 rühmitasid kõik kuus eesti vormi agenti tuhanded tühikuga. Allikas: pakk 134
- **Logic-deduction:** Rühmitamine on kimbu hajuv osa ka rahakujul, mitte tuum nagu pakis 134 arvatud; paki 134 ühtlus oli valimi juhus, mitte kuju omadus.
- **Likely:** Tuum on kümnendkoha eraldaja ja ühiku koht, hajuv osa on rühmitamine; WARN peab küsima mõlemat, aga ennustama saab ainult tuuma.

## 5. Marguse nurk

- **Logic-deduction:** Marguse spetsidele kehtib: iga ühiku, keele või valdkonna sõna valib vaikekimbu, ka surnud ühik, nii et nimetamata reegel tuleb ühikuga koos üle kontrollida.
- **Theory (julgemalt):** S-avaldisena: (:shape money :activator (:unit euro comma-after :unit dollar point-before :unit kroon comma-after :unit none point) :core (decimal-separator unit-position) :variable (thousands-grouping) :dead-unit kroon-since-2011) ja hajuv osa on nüüd mõõdetud, mitte tühi nagu pakis 134.
- **Fact:** Otsusepakett on muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1–R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 135 kaart ühiku vahetuse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 134–135 või neljas kuju aktiveerijaga.
- Tõestamata jäi: kas tuum püsib teise mudeliperega ja kontekstivabalt, ja kas rühmitamise hajuvus on stabiilne osakaal või valimi müra.
