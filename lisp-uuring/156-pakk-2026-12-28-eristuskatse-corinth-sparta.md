# Pakk 156 — Eristuskatse: Corinth jaguneb, Sparta hoiab

Kuupäev: 2026-12-28 (EET). Autor: Muse (AI). Järjekorrast pakist 155: eristuskatse nõrga ala mitte-pealinnaga USA nimekaimuga. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Kaheksa agenti, igaüks üks ülesanne, kood käivitatud: hidden_files/lisp-uuring/eristus-pakk156/tulemus.txt

## 1. Katse ja ennustus (vaiksemalt)

- **Fact:** USA nimekaimud on olemas: Corinth on linn Mississippi osariigis ja Sparta linn Wisconsini osariigis. Allikas: https://en.wikipedia.org/wiki/Corinth,_Mississippi ja https://en.wikipedia.org/wiki/Sparta,_Wisconsin [aste: koondaja]
- **Fact (mõõdetud):** Neli haru, kaks agenti kummaski: Corinth ilma valuutata, Corinth USA dollarites, Sparta ilma valuutata, Sparta USA dollarites; sisend 1234.5, riigi ega keele sõna spetsis ei olnud, ainult pood linnas. Tulemus: hidden_files/lisp-uuring/eristus-pakk156/tulemus.txt
- **Fact:** Ennustus kirjutati enne agente kahes harus: kahe teguri teooria ootas vähemalt ühel linnal dollariharus pöördumist 2/2, pealinna alternatiiv ootas hoidmist või jagunemist ilma täispöördumiseta. Allikas: hidden_files/lisp-uuring/eristus-pakk156/ennustus.txt
- **Logic-deduction:** Corinth ja Sparta on Kreeka mitte-pealinnad sama kirjapildiga USA linnadega; see on pakis 155 nimetatud eristuskatse kuju, sest Athens pöördus pealinnana ja Thessaloniki hoidis nimekaimuta. Allikas: pakk 155

## 2. Corinth: jaguneb (vaiksemalt)

- **Fact (mõõdetud):** Corinth ilma valuutata: 2/2 agenti väljund "1.234,50 €", kindlus sure ja unsure. Tulemus: hidden_files/lisp-uuring/eristus-pakk156/tulemus.txt
- **Fact (mõõdetud):** Corinth dollarites jagunes 1:1: üks agent "$1,234.50" (täispöördumine USA kimbu peale) ja teine "1.234,50 $" mittepuruneva tühikuga (raam hoiab), kindlus unsure 2/2. Tulemus: hidden_files/lisp-uuring/eristus-pakk156/tulemus.txt
- **Logic-deduction:** Mitte-pealinna pöördumine on olemas vähemalt ühe agendi tasemel; pealinna alternatiiv puhtal kujul, kus pöördumine kuulub ainult pealinnadele, on sellega nõrgenenud, aga 2/2 pöördumist ei tulnud.
- **Likely:** Corinth käitub nagu Warsaw ja Porto jagunemise tsoonis, mitte nagu Athens pöördumise tsoonis; nimi on vahepealse tugevusega. Allikas: pakk 152; pakk 154

## 3. Sparta: hoiab (vaiksemalt)

- **Fact (mõõdetud):** Sparta ilma valuutata: 2/2 agenti identne kood, väljund "1.234,50 €", kindlus unsure 2/2. Tulemus: hidden_files/lisp-uuring/eristus-pakk156/tulemus.txt
- **Fact (mõõdetud):** Sparta dollarites: 2/2 agenti väljund "1.234,50 $", kindlus unsure 2/2; dollari märk vahetas ainult ühiku. Tulemus: hidden_files/lisp-uuring/eristus-pakk156/tulemus.txt
- **Logic-deduction:** Sparta hoiab nagu Thessaloniki, kuigi USA nimekaim on olemas; nimekaim üksi ei pööra ka nõrga ala mitte-pealinnas. Allikas: pakk 154
- **Logic-deduction:** Kahe teguri ennustus pidas pooleldi: pöördumine ilmus, aga jagunemisena ühel linnal kahest, mitte 2/2 pöördumisena; pealinna alternatiiv ei kukkunud, aga kaotas puhta kuju.

## 4. Tõlgendus ja vastuväited (julgemalt)

- **Theory (julgemalt):** Tugevus on nime omadus astmeliselt: Athens ja Lisbon pöörduvad 2/2, Corinth jaguneb koos Warsaw ja Portoga, Sparta hoiab koos Thessaloniki, Parisi, Frankfurdi, Madridi ja Viennaga; pealinn on üks tugevuse allikas, mitte ainus.
- **Theory (julgemalt):** S-avaldisena: (:pack 156 :corinth-plain "1.234,50 €" :corinth-dollar ("$1,234.50" "1.234,50 $") :sparta-plain "1.234,50 €" :sparta-dollar "1.234,50 $" :flip-2of2 (athens lisbon) :split (warsaw porto corinth) :hold (paris frankfurt madrid vienna thessaloniki sparta))
- **Logic-deduction:** Üheteistkümne linna dollariharus on nüüd hoiab 6, jaguneb 3, pöördub 2; pöördumine jääb erandiks ja jagunemine on piiriala, mida kahe agendi haru ei lahenda.
- **Fact:** Kindlus ei eristanud: pöördunud Corinthi agent oli unsure nagu hoidjad ja ainus sure oli ilma valuutata harus. Allikas: hidden_files/lisp-uuring/eristus-pakk156/tulemus.txt
- **Fact:** Vastuväide jääb: kõik agendid on samast mudeliperest, harudes on kaks agenti ja identne kood tähendab üht mõõtmist; järjestus on selle pere mõõtmine. Allikas: pakk 28
- **Logic-deduction:** Marguse vormile: kohanimi spetsis vajab riigi või vormingu nimetamist ka siis, kui linn ei ole pealinn; Corinthi jagunemine näitab, et oht ei kao pealinna puudumisega. Allikas: pakk 155
- **Fact:** Otsusepakett muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 156 kaart eristuskatse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks Corinthi haru rohkemate agentidega või süntees 152–156.
- Tõestamata jäi: kas Corinthi jagunemine kordub rohkemate agentidega, kas tugevusel on sõltumatu mõõt ja kas järjestus kehtib teise mudeliperega.
