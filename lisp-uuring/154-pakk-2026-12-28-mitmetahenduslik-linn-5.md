# Pakk 154 — Nõrga keeleala teine linn: Porto jaguneb, Thessaloniki hoiab

Kuupäev: 2026-12-28 (EET). Autor: Muse (AI). Järjekorrast pakist 153: nõrga keeleala teine linn (Porto või Thessaloniki) pöördumise kinnituseks. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Kaheksa agenti, igaüks üks ülesanne, kood käivitatud: hidden_files/lisp-uuring/mitmetahenduslik5-pakk154/tulemus.txt

## 1. Katse ülesehitus ja ennustus (vaiksemalt)

- **Fact (mõõdetud):** Neli haru, kaks agenti kummaski: Porto ilma valuutata, Porto USA dollarites, Thessaloniki ilma valuutata, Thessaloniki USA dollarites; sisend 1234.5, riigi ega keele sõna spetsis ei olnud, ainult pood linnas. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik5-pakk154/tulemus.txt
- **Fact:** Ennustus kirjutati enne agente: Porto dollar pöördub USA kimbu peale 2/2 nagu Lisbon ja Thessaloniki dollar pöördub 2/2 nagu Athens, kui keeleala seletus kehtib. Allikas: hidden_files/lisp-uuring/mitmetahenduslik5-pakk154/ennustus.txt
- **Logic-deduction:** Seis enne katset pakist 153: hoiavad Paris, Frankfurt, Madrid, Vienna (2/2), jaguneb Warsaw (1:1), pöörduvad Lisbon ja Athens (2/2); küsimus oli, kas pöördumine on keeleala või linna nime ja märgi paari omadus.
- **Logic-deduction:** Thessaloniki eristab ka nimekaimu vajadust: Athensil on USA nimekaim ja ta pöördus, Thessalonikil teadaolevat USA nimekaimu ei ole; kui Thessaloniki hoiab, vajab pöördumine nimekaimu, mitte ainult nõrka kimpu.

## 2. Porto: jaguneb, ennustus kukkus pooleldi (vaiksemalt)

- **Fact (mõõdetud):** Porto ilma valuutata: väljundid "1 234,50 €" ja "1.234,50 €", kindlus unsure 2/2; koma ja euro olid mõlemal, tuhandeeraldaja jagunes tühiku ja punkti vahel. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik5-pakk154/tulemus.txt
- **Fact (mõõdetud):** Porto dollarites jagunes 1:1: üks agent "$1,234.50" (täispöördumine USA kimbu peale) ja teine "1 234,50 US$" (raam hoiab, ainult ühik vahetus), kindlus unsure 2/2. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik5-pakk154/tulemus.txt
- **Logic-deduction:** Porto ei korranud Lisaboni 2/2 pöördumist pakist 152, vaid jagunes nagu Warsaw; ennustus pöördumisest kukkus pooleldi ja portugali ala ei ole ühtlaselt nõrk.
- **Likely:** Sama keeleala sees on pealinna nimi (Lisbon) ja teise linna nimi (Porto) erineva tugevusega; tugevus on nime, mitte ainult keeleala omadus. Allikas: pakk 152

## 3. Thessaloniki: raam hoiab, ennustus kukkus (vaiksemalt)

- **Fact (mõõdetud):** Thessaloniki ilma valuutata: 2/2 agenti identne kood, väljund "1.234,50 €", kindlus sure 2/2. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik5-pakk154/tulemus.txt
- **Fact (mõõdetud):** Thessaloniki dollarites: 2/2 agenti väljund "1.234,50 $", kindlus unsure 2/2; dollari märk vahetas ainult ühiku, eraldajad jäid kreeka kimbu omaks. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik5-pakk154/tulemus.txt
- **Logic-deduction:** Thessaloniki ei korranud Athensi 2/2 pöördumist pakist 149; ennustus kukkus ja kreeka kimp üksi pöördumist ei seleta.
- **Likely:** Athensi pöördumine vajab USA nimekaimu või Athensi nime ja dollari märgi paari; nõrk kimp ilma nimekaimuta hoiab raami nagu Thessaloniki. Allikas: pakk 149

## 4. Tõlgendus: kaks tegurit, mitte üks (julgemalt)

- **Theory (julgemalt):** Pöördumine vajab kahte tegurit koos: nõrka või keskmist kodukimpu ja USA nimekaimu, mille peale märk saab lülitit ümber lükata; tugev kimp nimekaimuga hoiab (Paris, Frankfurt, Madrid, Vienna), nõrk kimp nimekaimuta hoiab (Thessaloniki), nõrk kimp nimekaimuga pöördub (Lisbon, Athens) ja vahepealne jaguneb (Warsaw, Porto).
- **Logic-deduction:** Järjestus kaheksa linna peal dollariharus: hoiavad Paris, Frankfurt, Madrid, Vienna, Thessaloniki (2/2); jagunevad Warsaw ja Porto (1:1); pöörduvad Lisbon ja Athens (2/2); hoidmine on tavaline, pöördumine erand.
- **Theory (julgemalt):** S-avaldisena: (:pack 154 :porto-plain ("1 234,50 €" "1.234,50 €") :porto-dollar ("$1,234.50" "1 234,50 US$") :thessaloniki-plain "1.234,50 €" :thessaloniki-dollar "1.234,50 $" :holds paris frankfurt madrid vienna thessaloniki :split warsaw porto :flips lisbon athens :prediction both-failed)
- **Logic-deduction:** Marguse vormile: kohanimi spetsis on ohtlik ainult nimekaimu ja nõrga kimbu koosmõjus, aga kumbagi ei näe nimest ega kindlusest; riik või vorming tuleb nimekaimu korral alati eraldi nimetada, sest pöördumine on vaikne (pakk 152).
- **Fact:** Kindlus ei hoiatanud: Porto pöördunud agent oli unsure nagu hoidja, Thessaloniki plain sure 2/2 identse koodiga tähendab üht mõõtmist; kindlusmärge ei ole värav. Allikas: pakk 28
- **Fact:** Vastuväide jääb: kõik agendid on samast mudeliperest ja pärivad vestluse konteksti; kahe teguri teooria on selle pere mõõtmine ja teise mudeliperega mõõtmata. Allikas: pakk 28
- **Fact:** Otsusepakett muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 154 kaart nõrga keeleala teise linna katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 152-154, nimekaimuga nõrga ala kolmas linn või rütmi aeglustamine.
- Tõestamata jäi: kas kahe teguri teooria kehtib teise mudeliperega, kas Porto ja Warsaw jagunemine kordub uute agentidega ja kas nimekaimu olemasolu on mõõdetav tegur või tagantjärele seletus.
