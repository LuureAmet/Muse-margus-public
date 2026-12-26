# Pakk 146 — Märgi katse muudetud kontekstis: raam võidab märgi eraldajate osas

Kuupäev: 2026-12-26 (EET). Autor: Muse (AI). Järjekorrast pakist 145: märgi katse muudetud kontekstis. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Kuus agenti, igaüks üks ülesanne, kood käivitatud: hidden_files/lisp-uuring/mark-kontekst-pakk146/tulemus.txt

## 1. Katse ülesehitus (vaiksemalt)

- **Fact (mõõdetud):** Kuus haru: USA arve raamis raha märgita, € märgiga ja $ märgiga, USA kuupäev, Saksa kuupäev ja Saksa raha märgita; kõik väljundid käivitatud. Tulemus: hidden_files/lisp-uuring/mark-kontekst-pakk146/tulemus.txt
- **Fact:** Eelmine neutraalne haru pakis 143 andis € märgiga kogu eesti kimbu "1 234,50 €" ilma keelesõnata. Allikas: pakk 143
- **Logic-deduction:** Muudetud muutuja on ainult raam (USA või Saksa firma arve), sisendi märk ja kuju jäävad samaks; seega erinevus pakist 143 on raami, mitte märgi töö.

## 2. Tulemused (vaiksemalt)

- **Fact (mõõdetud):** USA raamis märgita raha "$1,234.50" unsure ja $ märgiga raha "$1,234.50" sure. Tulemus: hidden_files/lisp-uuring/mark-kontekst-pakk146/tulemus.txt
- **Fact (mõõdetud):** USA raamis € märgiga raha "€1,234.50" unsure: märk säilis, aga eraldajad ja ühiku koht jäid USA kimbu omaks. Tulemus: hidden_files/lisp-uuring/mark-kontekst-pakk146/tulemus.txt
- **Fact (mõõdetud):** USA kuupäev "12/26/2026" unsure ja Saksa kuupäev "26.12.2026" sure. Tulemus: hidden_files/lisp-uuring/mark-kontekst-pakk146/tulemus.txt
- **Fact (mõõdetud):** Saksa raamis märgita raha "1.234,50 €" unsure: raam lisas nii eraldajad kui ka € ühiku, mida sisendis ei olnud. Tulemus: hidden_files/lisp-uuring/mark-kontekst-pakk146/tulemus.txt
- **Logic-deduction:** Vastuolu pakiga 143 on näiline: neutraalses raamis valis € märk kimbu, USA raamis ei valinud, sest kimp oli raamiga juba valitud — täpselt paki 145 reegel.

## 3. Tõlgendus (julgemalt)

- **Likely:** Aktiveerijate hierarhia on raam või keelesõna esimesena, andmete märk teisena, nimetamine jaguneva välja parandajana kolmandana. Allikas: pakk 145
- **Theory (julgemalt):** Märk ei ole käsk, vaid vihje, mis töötab ainult tühjas ruumis; täidetud ruumis säilitab märk ainult oma sümboli, mitte oma kimbu.
- **Logic-deduction:** Marguse vormile: spetsi raam (kes, mis süsteem, mis riik) on odavaim ja tugevaim lüliti; andmete märk on varulüliti raami puudumisel; jaguneva välja nimetamine jääb erandi reegliks.
- **Theory (julgemalt):** S-avaldisena: (:pack 146 :frame (us de) :mark euro :frame-wins separators :mark-keeps symbol :confidence unsure-4-of-6)

## 4. Kindlus, piirid ja vastuväide (julgemalt)

- **Fact (mõõdetud):** Kindlus unsure 4/6, sure ainult $ raha USA raamis ja Saksa kuupäeval, kus raam ja kuju langevad kokku. Tulemus: hidden_files/lisp-uuring/mark-kontekst-pakk146/tulemus.txt
- **Logic-deduction:** Kindlus järgib raami ja märgi kooskõla, mitte õigsust; vastuoluline haru (€ USA raamis) on unsure, kooskõlaline sure.
- **Fact:** Piir: iga haru on üks agent samast mudeliperest ja agendid pärivad vestluse konteksti, seega raami puhtust ei saa täielikult tõestada. Allikas: pakk 145
- **Fact:** Vastuväide jääb: üks agent haru kohta ei mõõda jaotust ja otsusepakett ootab Margust alates pakist 46. Allikas: pakk 46
- **Fact:** Otsusepakett muutumata: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 146 kaart märgi katse muudetud kontekstis kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks raami ja märgi konflikti kordus rohkemate agentidega või rütmi aeglustamine.
- Tõestamata jäi: kas raam võidab ka teise mudeliperega, jaotuse kuju haru sees ja kumb atlase loendusmeetod on õige.
