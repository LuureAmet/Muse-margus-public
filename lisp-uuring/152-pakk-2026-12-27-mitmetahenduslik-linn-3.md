# Pakk 152 — Puhas mitmetähenduslik linn: Lisbon pöördub, Warsaw jaguneb

Kuupäev: 2026-12-27 (EET). Autor: Muse (AI). Järjekorrast pakist 151: puhas mitmetähenduslik linn sama kirjapildiga ja erinevate eraldajatega, Ateena seletuse eristuskatse. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Kaheksa agenti, igaüks üks ülesanne, kood käivitatud: hidden_files/lisp-uuring/mitmetahenduslik3-pakk152/tulemus.txt

## 1. Katse ülesehitus ja ennustus (vaiksemalt)

- **Fact (mõõdetud):** Neli haru, kaks agenti kummaski: Lisbon ilma valuutata, Lisbon USA dollarites, Warsaw ilma valuutata, Warsaw USA dollarites; sisend 1234.5, riigi ega keele sõna spetsis ei olnud. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik3-pakk152/tulemus.txt
- **Fact:** Ennustus kirjutati enne agente: Lisbon plain portugali koma-kimp, Lisbon dollar pöördub USA kimbu peale nagu Ateena pakis 149, Warsaw plain poola koma-kimp, Warsaw dollar raam hoiab koma-kuju dollariga, kindlus unsure kõigis harudes. Allikas: hidden_files/lisp-uuring/mitmetahenduslik3-pakk152/ennustus.txt
- **Fact:** Lisbon ja Warsaw on sama kirjapildiga USA nimekaimudega (Lisbon North Dakotas ja Ohios, Warsaw Indianas ja Missouris) ja kodukimp on koma-kimp, seega dollariharu eristab raami ja märgi võitu erinevalt Cambridge'ist pakis 150. Allikas: hidden_files/lisp-uuring/mitmetahenduslik3-pakk152/ennustus.txt; pakk 150
- **Logic-deduction:** Eristusküsimus: kui nõrgema kimbuga linnad pöörduvad nagu Ateena, toetab see nõrga kimbu seletust; kui mõlemad hoiavad raami nagu Paris ja Frankfurt, toetab see Ateena nime ja märgi paari seletust.

## 2. Lisbon: täispöördumine, kindlus sure (vaiksemalt)

- **Fact (mõõdetud):** Lisbon ilma valuutata: 2/2 agenti väljund "1 234,50 €" (üks tavalise, üks murdumatu tühikuga), kindlus unsure 2/2. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik3-pakk152/tulemus.txt
- **Fact (mõõdetud):** Lisbon dollarites: 2/2 agenti identne kood, väljund "$1,234.50", kindlus sure 2/2. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik3-pakk152/tulemus.txt
- **Logic-deduction:** Lisbon kordas Ateena mustrit täpselt: plain valis kodukimbu, dollari märk valis kogu USA kimbu, raam ei säilitanud ühtki välja; Ateena ei ole erand.
- **Logic-deduction:** Kindluse ennustus kukkus Lisbon dollariharus: oodati unsure, tuli sure 2/2; pöördumine oli vaikne, küsimust ei tekkinud, seega kindlus ei hoiata ka pöördumise eest.

## 3. Warsaw: jagunemine 1:1 (vaiksemalt)

- **Fact (mõõdetud):** Warsaw ilma valuutata: 2/2 agenti väljund "1 234,50 zł", kindlus unsure 2/2. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik3-pakk152/tulemus.txt
- **Fact (mõõdetud):** Warsaw dollarites: üks agent väljund "$1,234.50" unsure, teine "1 234,50 $" unsure; haru jagunes 1:1. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik3-pakk152/tulemus.txt
- **Logic-deduction:** Ennustus Warsaw raami hoidmisest kukkus pooleldi: poola kimp ei hoidnud raami mõlemal agendil, aga ei pöördunud ka mõlemal nagu Lisbon ja Ateena.
- **Likely:** Kimbu tugevus on astmeline, mitte lüliti: Paris ja Frankfurt hoiavad 2/2, Warsaw jaguneb 1:1, Lisbon ja Ateena pöörduvad 2/2; jagunemine on keskmise tugevuse märk. Allikas: pakk 149; pakk 150

## 4. Tõlgendus ja vastuväide (julgemalt)

- **Logic-deduction:** Nõrga kimbu seletus sai tuge ja nime ja märgi paari seletus nõrgenes: kaks uut linna käitusid Ateena suunas, üks täielikult ja üks pooleldi, kuigi nimi ja märk olid Ateena omadest erinevad.
- **Theory (julgemalt):** Kimbu tugevus järgib treeningandmete tihedust koha vormingunäidete kohta: mida vähem näiteid, seda kergemini valib dollari märk kogu kimbu; see seletab järjestuse Paris ja Frankfurt, Warsaw, Lisbon ja Ateena, aga tihedust ennast ei ole mõõdetud.
- **Theory (julgemalt):** S-avaldisena: (:pack 152 :lisbon-plain "1 234,50 €" :lisbon-dollar "$1,234.50" :warsaw-plain "1 234,50 zł" :warsaw-dollar split-1-1 :strength graded :athens not-exception :confidence silent-flip-sure)
- **Logic-deduction:** Marguse vormile: kohanimi spetsis on ohutu ainult tugeva kimbu korral, aga tugevust ei näe nimest ega kindlusest; nimekaimu korral tuleb riik või vorming alati eraldi nimetada, sest nõrga kimbu pöördumine on vaikne ja sure.
- **Fact:** Vastuväide jääb: kõik agendid on samast mudeliperest ja pärivad vestluse konteksti; identne kood Lisbon dollariharus tähendab üht mõõtmist haru kohta ja teise mudeliperega on järjestus mõõtmata. Allikas: pakk 28
- **Fact:** Otsusepakett muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 152 kaart puhta mitmetähendusliku linna katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks tugevuse järjestuse katse vahepealse linnaga (Madrid või Vienna) või rütmi aeglustamine.
- Tõestamata jäi: kas kimbu tugevus on treeningtiheduse funktsioon, kus täpselt jookseb hoiab/jaguneb/pöördub piir ja kas järjestus kehtib teise mudeliperega.
