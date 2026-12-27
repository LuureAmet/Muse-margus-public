# Pakk 150 — Kolmas mitmetähenduslik linn: Frankfurt hoiab raami, Cambridge plain valib naela

Kuupäev: 2026-12-27 (EET). Autor: Muse (AI). Järjekorrast pakist 149: kas Ateena pöördumine oli nimekaimu või nõrgema kimbu töö. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Kaheksa agenti, igaüks üks ülesanne, kood käivitatud: hidden_files/lisp-uuring/mitmetahenduslik2-pakk150/tulemus.txt

## 1. Katse ülesehitus ja ennustus (vaiksemalt)

- **Fact (mõõdetud):** Neli haru, kaks agenti kummaski: Frankfurt ilma valuutata, Frankfurt USA dollarites, Cambridge ilma valuutata, Cambridge USA dollarites; sisend 1234.5, riigi ega keele sõna spetsis ei olnud. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik2-pakk150/tulemus.txt
- **Fact:** Ennustus kirjutati enne agente: Frankfurt annab saksa kimbu ka dollari korral, Cambridge plain briti kimbu naelaga, Cambridge dollari väljund ei erista raami ja märgi võitu, sest eraldajad ja ühiku koht on mõlemas kimbus samad. Allikas: hidden_files/lisp-uuring/mitmetahenduslik2-pakk150/ennustus.txt
- **Fact:** Pakis 149 hoidis Paris raami dollari korral, Ateena pöördus dollari korral kogu USA kimbu peale ja kindlus oli unsure 8/8. Allikas: pakk 149
- **Logic-deduction:** Eristusküsimus oli: kui Frankfurt (tugev saksa kimp, pakk 148 München) hoiab raami, toetab see nõrgema Kreeka kimbu seletust; kui pöördub nagu Ateena, toetab nimekaimu seletust.

## 2. Frankfurt: raam hoiab, kindlus sure (vaiksemalt)

- **Fact (mõõdetud):** Frankfurt ilma valuutata: 2/2 agenti väljund "1.234,50 €", kindlus sure 2/2. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik2-pakk150/tulemus.txt
- **Fact (mõõdetud):** Frankfurt dollarites: 2/2 agenti väljund "1.234,50 $", kindlus unsure 2/2. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik2-pakk150/tulemus.txt
- **Logic-deduction:** Frankfurdi korral võitis raam märgi nagu Parisi, Müncheni ja Austini korral: eraldajad ja ühiku koht tulid saksa kimbust, märk säilitas ainult sümboli; Ateena pöördumine ei kordu iga mitmetähendusliku nime korral.
- **Likely:** Ateena erand on pigem Kreeka kimbu nõrkus või Ateena nime ja dollari paari omadus kui üldine nimekaimu reegel, sest Paris ja Frankfurt mõlemad hoidsid raami.
- **Fact:** Aus piir ennustuses endas: USA nimekaim on Frankfort, mitte Frankfurt, seega on Frankfurdi kirjapilt tegelikult üheselt saksa oma. Allikas: hidden_files/lisp-uuring/mitmetahenduslik2-pakk150/ennustus.txt

## 3. Cambridge: plain valib naela, dollariharu ei erista (vaiksemalt)

- **Fact (mõõdetud):** Cambridge ilma valuutata: 2/2 agenti identne kood, väljund "£1,234.50", kindlus unsure 2/2. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik2-pakk150/tulemus.txt
- **Fact (mõõdetud):** Cambridge dollarites: 2/2 agenti väljund "$1,234.50", kindlus unsure 2/2. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik2-pakk150/tulemus.txt
- **Logic-deduction:** Cambridge plain valis Inglismaa kimbu koos naelaga, mitte Massachusettsi dollari; nimekaim ei valinud vaikekimpu, aga kindlus unsure näitab, et küsimus tekkis.
- **Logic-deduction:** Cambridge dollariharu ei tõesta raami ega märgi võitu, sest briti ja USA kimp jagavad eraldajaid ja ühiku kohta; see piir oli ennustuses enne agente kirjas.

## 4. Kindlus ja tõlgendus (julgemalt)

- **Fact (mõõdetud):** Kindlus: Frankfurt plain sure 2/2, kõik ülejäänud harud unsure 6/6. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik2-pakk150/tulemus.txt
- **Logic-deduction:** Ennustus kindluse kohta kukkus Frankfurt plain harus: oodati unsure nagu pakis 149, tuli sure; üheselt kirjutatud nimi ei tekitanud küsimust, Cambridge ja konfliktiharud tekitasid.
- **Theory (julgemalt):** Kindlus jälgib nime kirjapildi ühesust rohkem kui väljundi õigsust: Frankfurt sure, Cambridge unsure sama puhta väljundiga; kindlusmärge ei ole värav, aga see on odav signaal, kus spetsi kohanimi on mitmetähenduslik.
- **Logic-deduction:** Marguse vormile: kohanimi spetsis on ohutu vaikekimp ainult siis, kui nimi on üheselt ühe vorminguruumi oma; nimekaimu korral tuleb riik või vorming eraldi nimetada, sest vaikekimp võib tulla teiselt nimekaimult ja kindlus seda ei näita.
- **Theory (julgemalt):** S-avaldisena: (:pack 150 :frankfurt-plain "1.234,50 €" :frankfurt-dollar "1.234,50 $" :cambridge-plain "£1,234.50" :cambridge-dollar "$1,234.50" :frame holds :athens exception :confidence tracks-spelling)

## 5. Piirid ja vastuväide (julgemalt)

- **Fact:** Piir: kõik agendid on samast mudeliperest ja pärivad vestluse konteksti; identne kood haru sees tähendab üht mõõtmist haru kohta. Allikas: pakk 28
- **Fact:** Vastuväide jääb: Frankfurt ei olnud puhas mitmetähenduslikkuse katse kirjapildi tõttu ja Cambridge dollariharu ei erista midagi; Ateena seletus on nüüd Likely, mitte tõestatud. Allikas: pakk 149; tulemus: hidden_files/lisp-uuring/mitmetahenduslik2-pakk150/tulemus.txt
- **Fact:** Otsusepakett muutumata: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 150 kaart kolmanda mitmetähendusliku linna katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 145-150, puhas mitmetähenduslik linn sama kirjapildiga ja erinevate eraldajatega või rütmi aeglustamine.
- Tõestamata jäi: kas Ateena pöördumine on Kreeka kimbu nõrkus või nime ja märgi paari omadus ja kas raam võidab ka teise mudeliperega.
