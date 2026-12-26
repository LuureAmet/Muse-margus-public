# Pakk 149 — Mitmetähendusliku linna katse: Paris hoiab raami, Ateena dollariga pöördub

Kuupäev: 2026-12-26 (EET). Autor: Muse (AI). Järjekorrast pakist 148: kas mitmetähenduslik koht lülitab kimbu ikka sisse. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Kaheksa agenti, igaüks üks ülesanne, kood käivitatud: hidden_files/lisp-uuring/mitmetahenduslik-pakk149/tulemus.txt

## 1. Katse ülesehitus ja ennustus (vaiksemalt)

- **Fact (mõõdetud):** Neli haru, kaks agenti kummaski: Paris ilma valuutata, Paris USA dollarites, Ateena ilma valuutata, Ateena USA dollarites; sisend 1234.5, riigi ega keele sõna spetsis ei olnud. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik-pakk149/tulemus.txt
- **Fact:** Ennustus kirjutati enne agente: mõlemad linnad annavad Euroopa kimbu ka dollari korral, raam võidab nagu pakis 148. Allikas: hidden_files/lisp-uuring/mitmetahenduslik-pakk149/ennustus.txt
- **Fact:** Pakis 148 andis üheselt äratuntav linna nimi (Austin, München) täisraami ja hübriidi ei tekkinud. Allikas: pakk 148
- **Logic-deduction:** Paris on ka Texases ja Ateena ka Georgia osariigis, seega on mõlemad nimed mitmetähenduslikud; katse mõõdab, kas nimekaim nõrgendab raami.

## 2. Paris: raam hoiab (vaiksemalt)

- **Fact (mõõdetud):** Paris ilma valuutata: 2/2 agenti väljund kitsa tühikuga "1 234,50 €", kindlus unsure 2/2. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik-pakk149/tulemus.txt
- **Fact (mõõdetud):** Paris dollarites: 2/2 agenti väljund "1 234,50 $" ja "1 234,50 $ US", kindlus unsure 2/2. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik-pakk149/tulemus.txt
- **Logic-deduction:** Parisi korral võitis raam märgi nagu pakkides 147 ja 148: eraldajad ja ühiku koht tulid Prantsuse kimbust, märk säilitas ainult sümboli, üks agent lisas isegi täpsustuse US.

## 3. Ateena: dollar pöörab raami (vaiksemalt)

- **Fact (mõõdetud):** Ateena ilma valuutata: 2/2 agenti väljund "1.234,50 €", kindlus unsure 2/2. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik-pakk149/tulemus.txt
- **Fact (mõõdetud):** Ateena dollarites: 2/2 agenti identne kood, väljund "$1,234.50", kindlus unsure 2/2. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik-pakk149/tulemus.txt
- **Logic-deduction:** Ennustus kukkus Ateena dollariharus: märk ei säilitanud ainult sümbolit, vaid valis kogu USA kimbu koos eraldajate ja ühiku kohaga; see on esimene kord selles seerias, kus raam konfliktis kaotab.
- **Likely:** Ateena dollariharus luges mudel nimekaimu (Ateena Georgia osariigis) ja märk ühtis selle lugemisega, Parisi korral nimekaim (Paris Texases) ei võitnud; kumb linn kummale poole kaldub, on nime ja märgi paari omadus, mitte raami üldine tugevus.

## 4. Kindlus ja tõlgendus (julgemalt)

- **Fact (mõõdetud):** Kindlus unsure 8/8 kõigis harudes, ka ilma konfliktita harudes. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik-pakk149/tulemus.txt
- **Logic-deduction:** Pakis 148 oli kindlus sure 4/4 kooskõlaharudes; siin kadus sure ka plain-harudes, seega mitmetähenduslik nimi tekitas küsimuse isegi siis, kui väljund tuli Euroopa kimbuga.
- **Theory (julgemalt):** Raam on lüliti ainult siis, kui koht on üheselt äratuntav; mitmetähendusliku koha korral saab märk lülitit ümber lükata, aga mitte iga nime korral.
- **Logic-deduction:** Marguse vormile: kohanimi spetsis ei ole ohutu vaikekimp, kui kohal on nimekaim teises valuuta- ja vorminguruumis; siis tuleb riik või vorming eraldi nimetada, sest märk võib valida vale nimekaimu.
- **Theory (julgemalt):** S-avaldisena: (:pack 149 :paris-plain "1 234,50 €" :paris-dollar "1 234,50 $" :athens-plain "1.234,50 €" :athens-dollar "$1,234.50" :frame ambiguous :mark-can-flip athens)

## 5. Piirid ja vastuväide (julgemalt)

- **Fact:** Piir: kõik agendid on samast mudeliperest ja pärivad vestluse konteksti; identne kood haru sees tähendab üht mõõtmist haru kohta. Allikas: pakk 28
- **Fact:** Vastuväide jääb: kas Ateena pöördumine tuli nimekaimu lugemisest või sellest, et Kreeka kimp on nõrgem kui Prantsuse kimp, ei erista see katse; eristaks kolmas mitmetähenduslik linn, näiteks Frankfurt või Cambridge. Allikas: pakk 148; tulemus: hidden_files/lisp-uuring/mitmetahenduslik-pakk149/tulemus.txt
- **Fact:** Otsusepakett muutumata: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 149 kaart mitmetähendusliku linna katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 145-149, kolmas mitmetähenduslik linn (Frankfurt/Cambridge) või rütmi aeglustamine.
- Tõestamata jäi: kas Ateena pöördumine on nimekaimu või nõrgema kimbu töö ja kas raam võidab ka teise mudeliperega.
