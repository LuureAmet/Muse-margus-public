# Pakk 66 — spetsi lause v5 mudelinimede osaga: nimi paranes, import jäi puudu

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 65 tõestamata koht: kas v5 osa mudelinimede kohta parandab kukkumise ilma uut klassi avamata. Kuum leid: pool paranes ja pool mitte — ükski agent ei kasutanud enam Hy-prefiksiga nimesid, aga mõlemad kasutasid nimesid Expression ja Symbol nii, nagu oleksid need ulatuses, ilma impordita; kukkumine kolis impordi puudumisse, mille v5 osa sõnastus ise tekitas. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Kuus uut makrot v5 lausega (käivitatud)

- **Fact (mõõdetud):** Mõlemale agendile anti v5 lause (v4 viis osa pluss mudelinimede osa: ära impordi hy.models nimesid mälu järgi, ehita quasiquote abil või kasuta nimesid Expression, Symbol, String, Integer, List, Keyword ilma Hy-prefiksita) ja kuus uut ülesannet: def-unary-macro, def-binder üldkujul, quote-name, def-const, lit-list, with-default, igaüks eraldi moodulis käivitatuna. Tulemus: hidden_files/lisp-uuring/v5-pakk66/tulemus.txt
- **Fact (mõõdetud):** Agent A läbis ühe makro kuuest (with-default) ja agent B neli kuuest (quote-name, def-const, lit-list, with-default). Tulemus: hidden_files/lisp-uuring/v5-pakk66/tulemus.txt
- **Fact (mõõdetud):** Mõlemad agendid kukkusid def-unary-macro ja def-binder makros NameError veaga name 'Expression' is not defined; agent A kukkus lisaks quote-name ja def-const makros NameError veaga String ja Integer kohta. Tulemus: hidden_files/lisp-uuring/v5-pakk66/tulemus.txt
- **Fact (mõõdetud):** Ükski agent ei kasutanud Hy-prefiksiga nimesid HyExpression, HyString ega HyInteger, mis olid kõik neli agent B kukkumist pakis 65. Tulemus: hidden_files/lisp-uuring/v5-pakk66/agent-a.hy
- **Logic-deduction:** V5 osa parandas nime, aga selle sõnastus kasuta nimesid Expression loeti nii, et nimed on juba ulatuses; osa ei öelnud impordi täpset kuju, kuigi gensym osa õppetund pakist 60 oli just see, et spets peab ütlema impordi täpse kuju.

## 2. Parandus käivitatud ja autori testi viga (vaiksemalt)

- **Fact (mõõdetud):** Impordi lisamine makro keha sisse kujul (import hy.models [Expression Symbol]), genereeritud makro puhul genereeritud makro keha sisse, parandas mõlemad kukkumised: my-neg andis -5 ja quote-name andis foo. Tulemus: hidden_files/lisp-uuring/v5-pakk66/tulemus.txt
- **Fact (mõõdetud):** Hy 1.3.1 hy.models nimede hulgas on Expression, Symbol, String, Integer, List ja Keyword ning nime HyExpression ei ole. Tulemus: hidden_files/lisp-uuring/v5-pakk66/tulemus.txt
- **Fact (mõõdetud):** Agent A lit-list kukkus TypeError veaga, sest (list 1 2 3) kutsub Pythoni list funktsiooni kolme argumendiga; agent B nurksuluvorm andis [1, 2, 3] ja tühja listi õigesti. Tulemus: hidden_files/lisp-uuring/v5-pakk66/tulemus.txt
- **Logic-deduction:** With-default sihitud testi ootus 100 oli autori viga: sidumine [tmp None 9] varjutab välise tmp ja õige vastus on 9, mille mõlemad agendid andsid; def-binder üldkuju jäi mõõtmata, sest mõlemad kukkusid enne seda Expression impordi puudumisse.

## 3. V6 kandidaat ja paaride vorm (julgemalt)

- **Logic-deduction:** V6 kandidaat on sama osa täpse impordikujuga: mudeliklassid impordi makro keha sees kujul (import hy.models [Expression Symbol String Integer]) või ehita vorm ainult quasiquote abil; genereeritud makros peab import olema genereeritud makro kehas.
- **Theory (julgemalt):** Lause osad ei ole ühesugused: keeluosad (ära kasuta Hy-prefiksit, ära destruktureeri parameetreid) töötavad sõnastusega, aga lubaosad (kasuta neid nimesid) vajavad täpset kuju, muidu tekitab luba ise uue kukkumisklassi. Paaride vorm peaks seega iga osa juures märkima, kas osa on keeld või luba koos kujuga.

## 4. Kindlusmärge (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad agendid märkisid kõik kuus makrot sure; läbis agent A 1/6 ja agent B 4/6, seega sure 5/12 selles pakis ja unsure märget ei olnud ühtegi. Tulemus: hidden_files/lisp-uuring/v5-pakk66/tulemus.txt
- **Logic-deduction:** Koond pakkidest 55 kuni 66 on sure 75/104 ehk 72 protsenti ja unsure 26/40 ehk 65 protsenti; kindlusmärge ei ole värav ja selles pakis oli sure nõrgem kui tavaliselt, sest kukkumine tuli lause enda sõnastusest.

## 5. Vastuväide ja Marguse nurk

- **Logic-deduction:** Mõlemad agendid on samast mudeliperest ja ülesanded autori valitud; paki 17 vastuolu, kus 6/12 Common Lisp lahtrit ei laadinud, jääb endiselt lahti.
- **Likely:** Marguse agentruumile on kasulik reegel, et iga luba spetsis käib koos täpse kujuga ja iga keeld ilma; v6 osa on järgmise katse kandidaat, mitte veel reegel.
- **Logic-deduction:** Otsusepakett ei ole muutunud: värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus ootavad Margust.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 66 kaart v5 lause mudelinimede osa katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks v6 lause täpse impordikujuga ja def-binder üldkuju uuesti.
- Tõestamata jäi: edu määr teise mudeliperega, kas v6 osa parandab impordi kukkumise ilma uut klassi avamata, def-binder üldkuju suvalise paaride arvuga.
