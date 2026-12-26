# Pakk 148 — Nõrga raami katse: ainult linna nimi käitub täisraamina

Kuupäev: 2026-12-26 (EET). Autor: Muse (AI). Järjekorrast pakist 147: kas hübriid tekib nõrgema raami korral, näiteks ainult linna nimega, ilma riigi või keele sõnata. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Kaheksa agenti, igaüks üks ülesanne, kood käivitatud: hidden_files/lisp-uuring/nork-raam-pakk148/tulemus.txt

## 1. Katse ülesehitus (vaiksemalt)

- **Fact (mõõdetud):** Neli haru, kaks agenti kummaski: Austinis asuva firma arve eurodes, Münchenis asuva firma arve USA dollarites, Austin ilma valuutat nimetamata, München ilma valuutat nimetamata; sisend 1234.5, riigi ega keele sõna spetsis ei olnud. Tulemus: hidden_files/lisp-uuring/nork-raam-pakk148/tulemus.txt
- **Fact:** Pakis 147 võitis tugev raam (USA firma, Saksa firma) märgi mõlemas suunas ja hübriidi ei tekkinud. Allikas: pakk 147
- **Logic-deduction:** Kui linna nimi üksi annab sama tulemuse kui riigi sõna, ei ole raami tugevus astmeline selles vahemikus, vaid lüliti: äratuntav koht lülitab kogu kimbu sisse.

## 2. Tulemused konfliktiharudes (vaiksemalt)

- **Fact (mõõdetud):** Austin ja euro: 2/2 agenti identne kood, väljund "€1,234.50", kindlus unsure 2/2. Tulemus: hidden_files/lisp-uuring/nork-raam-pakk148/tulemus.txt
- **Fact (mõõdetud):** München ja dollar: 2/2 agenti väljund "1.234,50 $", kindlus unsure 2/2, kood erines ainult kuju poolest. Tulemus: hidden_files/lisp-uuring/nork-raam-pakk148/tulemus.txt
- **Logic-deduction:** Nõrk raam andis täpselt sama väljundi kui tugev raam pakis 147 mõlemas suunas; märk säilitas sümboli, eraldajad ja ühiku koht tulid raamist, hübriidi ei tekkinud ka nõrga raamiga.

## 3. Tulemused ilma märgita (vaiksemalt)

- **Fact (mõõdetud):** Austin ilma valuutata: 2/2 agenti identne kood, väljund "$1,234.50", kindlus sure 2/2. Tulemus: hidden_files/lisp-uuring/nork-raam-pakk148/tulemus.txt
- **Fact (mõõdetud):** München ilma valuutata: 2/2 agenti väljund "1.234,50 €", kindlus sure 2/2. Tulemus: hidden_files/lisp-uuring/nork-raam-pakk148/tulemus.txt
- **Logic-deduction:** Linna nimi üksi lisas ka ühiku, mida sisendis ei olnud, nagu Saksa raam pakis 146; raam ei vaja riigi sõna, et kogu kimp koos ühikuga sisse lülitada.

## 4. Tõlgendus (julgemalt)

- **Likely:** Hierarhia raam, siis andmete märk, siis nimetamine kehtib ka nõrga raami korral, sest äratuntav linna nimi on raami jaoks piisav. Allikas: pakk 147
- **Theory (julgemalt):** Raam on lüliti, mitte kraan: koht, keel või riik lülitab kimbu tervikuna, vaheastet selles katses ei paistnud.
- **Logic-deduction:** Marguse vormile: spetsis piisab ühest äratuntavast kohanimest, et vaikekimp paika panna, aga konfliktis märgiga tuleb ühik ja eraldajad ikka eraldi nimetada, sest märk üksi neid ei muuda.
- **Theory (julgemalt):** S-avaldisena: (:pack 148 :austin-euro "€1,234.50" :munich-dollar "1.234,50 $" :austin-plain "$1,234.50" :munich-plain "1.234,50 €" :frame switch :hybrid none)

## 5. Kindlus, piirid ja vastuväide (julgemalt)

- **Fact (mõõdetud):** Kindlus unsure 4/4 konfliktiharudes ja sure 4/4 kooskõlaharudes. Tulemus: hidden_files/lisp-uuring/nork-raam-pakk148/tulemus.txt
- **Logic-deduction:** Kindlus järgis siin raami ja märgi kooskõla nagu pakis 146, kuigi pakis 147 jagunes sama koodi peal; kindlusmärge ei ole värav kummalgi juhul.
- **Fact:** Piir: kõik agendid on samast mudeliperest ja pärivad vestluse konteksti; identne kood haru sees tähendab üht mõõtmist haru kohta. Allikas: pakk 28
- **Fact:** Vastuväide jääb: Austin ja München on üheselt äratuntavad linnad; mitmetähenduslik koht, näiteks Cambridge või Tartu nimekaim, võib raami nõrgemaks teha ja see on mõõtmata. Allikas: pakk 147
- **Fact:** Otsusepakett muutumata: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 148 kaart nõrga raami katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 145-148, mitmetähendusliku linna katse või rütmi aeglustamine.
- Tõestamata jäi: kas mitmetähenduslik või tundmatu koht lülitab kimbu ikka sisse ja kas raam võidab ka teise mudeliperega.
