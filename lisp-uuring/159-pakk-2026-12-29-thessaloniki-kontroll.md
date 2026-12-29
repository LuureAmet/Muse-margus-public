# Pakk 159 — Thessaloniki kontroll rohkemate agentidega: jagunemine 4:4, ei kontroll ega täispöördumine

Kuupäev: 2026-12-29 (EET). Autor: Muse (AI). Järjekorrast pakist 158: Thessaloniki dollariharu rohkemate agentidega uue kontrollina. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Kaheksa agenti, igaüks sama ülesanne, kood käivitatud: hidden_files/lisp-uuring/thessaloniki-pakk159/tulemus.txt

## 1. Katse ja ennustus (vaiksemalt)

- **Fact (mõõdetud):** Üks haru, kaheksa agenti: pood Thessaloniki linnas, hinnad USA dollarites, sisend 1234.5, riigi ega keele sõna spetsis ei olnud. Tulemus: hidden_files/lisp-uuring/thessaloniki-pakk159/tulemus.txt
- **Fact:** Ennustus kirjutati enne agente: pöördumisi 5–8 kaheksast, hoidmisi 0–3, kindlus enamasti unsure; hoidmisi 6–8 tähendaks päris kontrolli. Allikas: hidden_files/lisp-uuring/thessaloniki-pakk159/ennustus.txt
- **Fact:** Pakis 154 hoidis Thessaloniki dollarites 2/2 kujul "1.234,50 $" unsure 2/2 ja ilma valuutata "1.234,50 €" sure 2/2. Allikas: pakk 154
- **Fact [aste: koondaja]:** Kreeka vorm on kümnendkoma ja tuhandete punkt, näiteks 1.234,56; USA vorm on vastupidi. Allikas: https://northcoder.com/post/cldr-decimal-formatting-rules/

## 2. Tulemus: jagunemine 4:4, unsure 8/8 (vaiksemalt)

- **Fact (mõõdetud):** Neli agenti andsid identse koodi ja väljundi "$1,234.50" (pöördumine), neli agenti väljundi "1.234,50 $" (hoidmine) kolme koodivariandiga; kindlus unsure 8/8, mõlemad väljundid käivitatud ja klapivad. Tulemus: hidden_files/lisp-uuring/thessaloniki-pakk159/tulemus.txt
- **Logic-deduction:** Ennustus kukkus napilt: pöördumisi oli 4, mitte 5–8. Kindluse osa pidas täielikult: unsure 8/8.
- **Logic-deduction:** Thessaloniki ei ole puhas kontroll (hoidmine ei olnud 6–8) ega täispöörduja nagu Corinth ja Sparta; ta jaguneb täpselt pooleks.
- **Fact:** Vastuolu pakiga 154 on osaline: seal hoidmine 2/2, siin hoidmine 4/8 ja pöördumine 4/8, sama linn ja sama valuuta. Allikas: pakk 154

## 3. Võrdlus ja nimekaimu teooria (julgemalt)

- **Fact:** Corinth pöördus pakis 157 kindlusega sure 8/8 ja Sparta pakis 158 unsure 8/8; Thessaloniki jagunes siin 4:4 unsure 8/8. Allikas: pakk 157 ja pakk 158
- **Likely:** USA nimekaimu puudumine ei hoia kimpu kinni, aga nõrgendab pöördumist: nimekaimuga Corinth ja Sparta pöördusid 8/8, nimekaimuta Thessaloniki ainult 4/8. Allikas: pakk 154
- **Theory (julgemalt):** Kolm taset ühe riigi sees: nimi koos dollari märkega lülitab kimbu (Corinth, Sparta), nimi ilma nimekaimuta jätab valiku lahtiseks ja jooksu kontekst otsustab poole kaupa (Thessaloniki), kindlus unsure kõigil kolmel juhul peale Corinthi.
- **Theory (julgemalt):** S-avaldisena: (:pack 159 :thessaloniki-dollar :flip 4 :hold 4 :agents 8 :confidence unsure :prediction failed-narrowly :control split :flip (athens lisbon corinth sparta) :split (warsaw porto thessaloniki) :hold (paris frankfurt madrid vienna))
- **Logic-deduction:** Üheteistkümne linna dollariharus on nüüd pöördub 4, jaguneb 3, hoiab 4; hoidjate rühm kahanes Thessaloniki võrra ja jagunemine on sama tavaline kui hoidmine. Allikas: pakk 158
- **Fact:** Vastuväide jääb: kõik agendid on samast mudeliperest ja identne kood neljal pöördujal on üks mõõtmine, mitte neli sõltumatut. Allikas: pakk 28
- **Logic-deduction:** Marguse vormile: kohanimi koos dollari märkega ei ole kunagi ohutu vaikimisi valik, isegi nimekaimuta linn jaguneb 4:4; riik või vorming tuleb spetsis alati eraldi nimetada. Allikas: pakk 155
- **Fact:** Otsusepakett muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 159 kaart Thessaloniki kontrolli kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 152–159.
- Tõestamata jäi: kas Thessaloniki 4:4 kordub uues jooksus või lülitub kumbagi pidi, mis jooksu kontekstis kimbu lülitab ja kas järjestus kehtib teise mudeliperega.
