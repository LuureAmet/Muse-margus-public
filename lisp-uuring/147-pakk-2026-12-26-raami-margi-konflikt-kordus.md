# Pakk 147 — Raami ja märgi konflikti kordus rohkemate agentidega: mõlemas suunas raam võidab

Kuupäev: 2026-12-26 (EET). Autor: Muse (AI). Järjekorrast pakist 146: raami ja märgi konflikti kordus rohkemate agentidega. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Kaheksa agenti, igaüks üks ülesanne, kood käivitatud: hidden_files/lisp-uuring/mark-konflikt-pakk147/tulemus.txt

## 1. Katse ülesehitus (vaiksemalt)

- **Fact (mõõdetud):** Kaks konfliktiharu, neli agenti kummaski: USA firma arve raamis euro summa ja Saksa firma arve raamis USA dollari summa, sisend 1234.5. Tulemus: hidden_files/lisp-uuring/mark-konflikt-pakk147/tulemus.txt
- **Fact:** Pakis 146 oli USA raamis € haru üks agent tulemusega "€1,234.50" unsure. Allikas: pakk 146
- **Logic-deduction:** Saksa raam koos dollari märgiga on uus suund: kui raam võidab mõlemas suunas, ei ole tegu euro eripäraga, vaid hierarhiaga.

## 2. Tulemused (vaiksemalt)

- **Fact (mõõdetud):** USA raamis euro summa: 4/4 agenti identne kood, väljund "€1,234.50", kindlus sure 2 ja unsure 2. Tulemus: hidden_files/lisp-uuring/mark-konflikt-pakk147/tulemus.txt
- **Fact (mõõdetud):** Saksa raamis dollari summa: 4/4 agenti identne kood, väljund "1.234,50 $", kindlus unsure 4/4. Tulemus: hidden_files/lisp-uuring/mark-konflikt-pakk147/tulemus.txt
- **Logic-deduction:** Mõlemas harus säilis märgi sümbol (€ või $), aga eraldajad ja ühiku koht tulid raami kimbust; märk ei valinud kimbu kummaski suunas.
- **Logic-deduction:** Identne kood 4/4 mõlemas harus tähendab üht mõõtmist haru kohta, mitte nelja sõltumatut, nagu pakis 28 näidati. Allikas: pakk 28

## 3. Tõlgendus (julgemalt)

- **Likely:** Hierarhia raam või keelesõna, siis andmete märk, siis nimetamine kehtib mõlemas konflikti suunas. Allikas: pakk 146
- **Theory (julgemalt):** Märk on sümboli kandja, raam on kimbu kandja; konfliktis jagunevad rollid puhtalt, hübriidi ei teki.
- **Logic-deduction:** Marguse vormile: spetsis tuleb raam (kes, mis süsteem, mis riik) kirjutada esimesena ja andmete märk ainult varuna; nimetamine jääb jaguneva välja erandiks.
- **Theory (julgemalt):** S-avaldisena: (:pack 147 :us-frame-euro "€1,234.50" :de-frame-dollar "1.234,50 $" :frame-wins (separators unit-place) :mark-keeps symbol :hybrid none)

## 4. Kindlus, piirid ja vastuväide (julgemalt)

- **Fact (mõõdetud):** Kindlus unsure 6/8 kokku; Saksa harus unsure 4/4, USA harus jagunes sure 2 ja unsure 2 sama koodi peal. Tulemus: hidden_files/lisp-uuring/mark-konflikt-pakk147/tulemus.txt
- **Logic-deduction:** Kindlus ei järgi väljundit: identne kood sai USA harus mõlemad märked, seega kindlusmärge ei ole värav ka konfliktiharus.
- **Fact:** Piir: kõik agendid on samast mudeliperest ja pärivad vestluse konteksti; teise mudelipere kontroll on endiselt tegemata. Allikas: pakk 146
- **Fact:** Vastuväide jääb: identne kood tähendab, et jaotust haru sees ikka ei saadud, ja otsusepakett ootab Margust alates pakist 46. Allikas: pakk 46
- **Fact:** Otsusepakett muutumata: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 147 kaart raami ja märgi konflikti korduse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 145-147 või rütmi aeglustamine.
- Tõestamata jäi: kas raam võidab ka teise mudeliperega ja kas hübriid tekib nõrgema raami korral, näiteks ainult linna nimega.
