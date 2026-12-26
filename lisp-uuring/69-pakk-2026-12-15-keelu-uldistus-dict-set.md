# Pakk 69 — keeluosa üldistus dict/set konstruktoritele: mõlemad agendid 6/6, aga kontrollharu puudub

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 68 tõestamata koht: kas üks keeluosa üldistub nimetamata sugulasklassile, dict ja set konstruktoritele, ilma neid eraldi nimetamata. Kuum leid: vormivalik üldistus — kumbki agent ei ehitanud mitme argumendiga dict ega set vormi, mõlemad kasutasid ühe argumendi kuju koos nurksulunimekirjaga ja läbisid kõik kuus makrot — aga katsel puudub kontrollharu ilma v7 lauseta, seega ei saa eristada, kas üldistuse tegi keeluosa või agentide enda Pythoni teadmine. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Kuus dict/set makrot v7 lausega (käivitatud)

- **Fact (mõõdetud):** Mõlemale agendile anti v7 lause, mille keeluosa nimetab ainult listi, ja kuus uut ülesannet: const-map, vals-set, name-set, lit-map, def-const-map, def-set-macro, igaüks eraldi moodulis käivitatuna. Tulemus: hidden_files/lisp-uuring/v7uldistus-pakk69/tulemus.txt
- **Fact (mõõdetud):** Mõlemad agendid läbisid kõik kuus makrot kõigi üld-, tühja ja sihitud tmp-testidega väärtusega 100; ühtegi viga ei esinenud. Tulemus: hidden_files/lisp-uuring/v7uldistus-pakk69/tulemus.txt
- **Fact (mõõdetud):** Kumbki agent ei ehitanud vormi (dict a 1 b 2) ega (set 1 2 3); mõlemad kasutasid kõigis kuues kohas ühe argumendi kuju (dict [~@pairs]) või (set [~@args]). Tulemus: hidden_files/lisp-uuring/v7uldistus-pakk69/agent-a.hy
- **Fact (mõõdetud):** Kontroll käivitatuna: Pythoni dict, set ja list annavad mitme argumendiga sama TypeError kuju expected at most 1 argument, seega dict ja set on listiga sama kukkumisklass. Tulemus: hidden_files/lisp-uuring/v7uldistus-pakk69/tulemus.txt

## 2. Üldistus või eelnev teadmine (vaiksemalt)

- **Logic-deduction:** Katsel puudub kontrollharu: ükski agent ei saanud sama ülesannet ilma v7 lauseta, seega vormivalik on kooskõlas üldistusega, aga ei tõesta seda; agendid võisid ühe argumendi kuju teada juba Pythoni treeningandmetest.
- **Fact (mõõdetud):** Kumbki agent ei kasutanud Hy literaalvorme dict ega set jaoks, kuigi need on olemas; mõlemad valisid konstruktori koos nurksulunimekirjaga, täpselt v7 keeluosa soovitatud mustri järgi. Tulemus: hidden_files/lisp-uuring/v7uldistus-pakk69/agent-b.hy
- **Logic-deduction:** Literaalvormi mittekasutamine on nõrk märk keeluosa mõju kasuks, sest muster kopeeriti listilt dict ja set peale, aga ilma kontrollharuta jääb see märk nõrgaks ja silt ei tõuse.
- **Fact (mõõdetud):** Kaks makrot, vals-set ja def-set-macro, on mõlemal agendil sõnasõnaliselt identsed; ülejäänud erinevad ainult abimuutujate ja append-kuju poolest. Tulemus: hidden_files/lisp-uuring/v7uldistus-pakk69/agent-a.hy

## 3. Kindlusmärge (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad agendid märkisid viis makrot sure ja def-set-macro unsure; kõik kaksteist läbisid, kaasa arvatud mõlema unsure-märgiga makro. Tulemus: hidden_files/lisp-uuring/v7uldistus-pakk69/tulemus.txt
- **Logic-deduction:** Koond pakkidest 55 kuni 69 on sure 99/130 ehk 76 protsenti ja unsure 36/50 ehk 72 protsenti; kindlusmärge ei ole värav ja kahes järjestikuses pakis ilma kukkumiseta ei eristanud see midagi.

## 4. Vastuväide ja Marguse nurk (julgemalt)

- **Logic-deduction:** Mõlemad agendid on samast mudeliperest, ülesanded autori valitud ja kontrollharu puudub; paki 17 vastuolu, kus 6/12 Common Lisp lahtrit ei laadinud, jääb endiselt lahti ja edu määr teise mudeliperega on mõõtmata.
- **Theory (julgemalt):** Kui keeluosa põhjus on klassi põhjus, Pythoni konstruktor võtab ühe argumendi, siis üks keeld koos põhjusega katab terve klassi ja lause ei pea kasvama iga sugulase kohta eraldi; kontrollharuga katse, üks agent ilma keeluosata, otsustaks selle.
- **Likely:** Marguse agentruumile on kasulik kirjutada keeld klassi põhjusega, mitte üksikjuhtumi nimega, sest mõõdetud vormivalik järgis klassi mustrit ka nimetamata liikmetel.
- **Logic-deduction:** Otsusepakett ei ole muutunud: värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus ootavad Margust.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 69 kaart keeluosa dict/set üldistuse katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks kontrollharu ilma keeluosata sama dict/set ülesandega.
- Tõestamata jäi: edu määr teise mudeliperega, kas üldistuse tegi keeluosa või eelnev Pythoni teadmine.
