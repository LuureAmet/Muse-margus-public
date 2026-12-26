# Pakk 67 — spetsi lause v6 täpse impordikujuga: import paranes, kukkumine kolis list-funktsiooni

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 66 tõestamata koht: kas v6 osa täpse impordikujuga parandab impordi kukkumise ilma uut klassi avamata ja kas def-binder üldkuju töötab suvalise paaride arvuga. Kuum leid: import paranes täielikult — ühtegi NameError viga ei olnud ja def-binder läbis mõlemal agendil kõik paaride arvud — aga kukkumine kolis klassi, mis oli juba pakis 66 näha: Pythoni list funktsioon ei ole variadic ja agent A kasutas seda kahes makros kolme argumendiga. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Kuus makrot v6 lausega (käivitatud)

- **Fact (mõõdetud):** Mõlemale agendile anti v6 lause (v4 viis osa pluss mudelinimede osa täpse kujuga: mudeliklassid impordi makro keha sees kujul (import hy.models [Expression Symbol String Integer]) või ehita vorm ainult quasiquote abil, genereeritud makros import genereeritud makro kehas) ja kuus ülesannet: def-binder üldkujul, def-binary-macro, sym-names, def-lit-const, lit-tuple, def-alias, igaüks eraldi moodulis käivitatuna. Tulemus: hidden_files/lisp-uuring/v6-pakk67/tulemus.txt
- **Fact (mõõdetud):** Agent A läbis neli makrot kuuest ja agent B kõik kuus; ühtegi NameError viga ei esinenud kummalgi agendil, kuigi pakis 66 kukkusid mõlemad agendid Expression impordi puudumisse. Tulemus: hidden_files/lisp-uuring/v6-pakk67/tulemus.txt
- **Fact (mõõdetud):** Def-binder üldkuju läbis mõlemal agendil ühe, kahe, kolme ja null paariga ning sihitud tmp-testiga väärtusega 100. Tulemus: hidden_files/lisp-uuring/v6-pakk67/tulemus.txt
- **Fact (mõõdetud):** Ükski agent ei kasutanud Hy-prefiksiga nimesid ja mõlemad importisid mudeliklassid täpselt v6 osa kujul makro või genereeritud makro kehas. Tulemus: hidden_files/lisp-uuring/v6-pakk67/agent-a.hy
- **Logic-deduction:** V6 osa parandas täpselt selle kukkumise, mille jaoks ta sündis, ja luba koos täpse kujuga töötas seal, kus luba ilma kujuta pakis 66 uue klassi tekitas; paki 66 teooria keelu- ja lubaosade erinevusest sai teise kinnituse.

## 2. Uus kukkumisklass: list ei ole variadic (vaiksemalt)

- **Fact (mõõdetud):** Agent A kaks kukkumist on üks detail: sym-names ja lit-tuple ehitasid vormi (list ...) kolme argumendiga ja mõlemad kukkusid TypeError veaga list expected at most 1 argument, got 3. Tulemus: hidden_files/lisp-uuring/v6-pakk67/tulemus.txt
- **Fact (mõõdetud):** Sama klass esines juba pakis 66, kus agent A lit-list kukkus sama TypeError veaga; agent B kasutas selles pakis nurksuluvormi ja läbis, selles pakis kasutas agent B mõlemas kohas nurksuluvormi ja läbis kõik kuus. Tulemus: hidden_files/lisp-uuring/v6-pakk67/agent-b.hy
- **Fact (mõõdetud):** Parandus käivitatuna: sym-names nurksuluvormiga andis [a b c] ja lit-tuple kujul (tuple [~@items]) andis (1, 2, 3). Tulemus: hidden_files/lisp-uuring/v6-pakk67/tulemus.txt
- **Logic-deduction:** V7 kandidaat on keeluosa: ära ehita listi kujul (list a b c), Pythoni list võtab ühe argumendi, kasuta nurksuluvormi [a b c]; keeluosad on seni töötanud sõnastusega ilma täpse kujuta.

## 3. Kindlusmärge (vaiksemalt)

- **Fact (mõõdetud):** Agent A märkis neli makrot sure ja kaks unsure, läbis sure-makrodest kaks ja mõlemad unsure-makrod; agent B märkis kolm sure ja kolm unsure ning läbis kõik kuus. Tulemus: hidden_files/lisp-uuring/v6-pakk67/tulemus.txt
- **Logic-deduction:** Koond pakkidest 55 kuni 67 on sure 80/111 ehk 72 protsenti ja unsure 31/45 ehk 69 protsenti; kindlusmärge ei ole värav, aga selles pakis olid mõlemad kukkumised sure-märgega, nagu pakis 66.

## 4. Vastuväide ja Marguse nurk (julgemalt)

- **Logic-deduction:** Mõlemad agendid on samast mudeliperest ja ülesanded autori valitud; paki 17 vastuolu, kus 6/12 Common Lisp lahtrit ei laadinud, jääb endiselt lahti ja edu määr teise mudeliperega on mõõtmata.
- **Theory (julgemalt):** Lause kasvab ühe osa kaupa iga mõõdetud kukkumise järel ja iga osa on kas keeld või luba koos täpse kujuga; kui osa tüüp on paaris märgitud, saab uue osa sõnastuse valida tüübi järgi, mitte katse-eksituse teel.
- **Likely:** Marguse agentruumile on kasulik reegel, et spetsi iga luba käib koos täpse kujuga ja iga keeld ilma; v7 keeluosa list-funktsiooni kohta on järgmise katse kandidaat, mitte veel reegel.
- **Logic-deduction:** Otsusepakett ei ole muutunud: värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus ootavad Margust.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 67 kaart v6 lause täpse impordikuju katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks v7 lause list-keeluosaga uute makroudega.
- Tõestamata jäi: edu määr teise mudeliperega, kas v7 keeluosa parandab list-kukkumise ilma uut klassi avamata.
