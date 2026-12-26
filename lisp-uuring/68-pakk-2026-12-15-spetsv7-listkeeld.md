# Pakk 68 — spetsi lause v7 list-keeluosaga: mõlemad agendid 6/6, kukkumine ei kolinud

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 67 tõestamata koht: kas v7 keeluosa parandab list-kukkumise ilma uut klassi avamata. Kuum leid: parandas — mõlemad agendid läbisid kõik kuus makrot, ühtegi vormi (list a b c) ei esinenud ja kukkumine ei kolinud uude klassi, nagu v3 ja v4 puhul. Keeluosa töötas sõnastusega, ilma täpse kujuta, nagu pakk 66 teooria ennustas. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Kuus makrot v7 lausega (käivitatud)

- **Fact (mõõdetud):** Mõlemale agendile anti v7 lause (v6 kuus osa pluss keeluosa: ära ehita listi kujul (list a b c), Pythoni list võtab ühe argumendi, kasuta nurksuluvormi [a b c]) ja kuus uut ülesannet: name-list, vals, tuple-of, def-consts, pair-list, def-list-macro, igaüks eraldi moodulis käivitatuna. Tulemus: hidden_files/lisp-uuring/v7-pakk68/tulemus.txt
- **Fact (mõõdetud):** Mõlemad agendid läbisid kõik kuus makrot kõigi üld-, tühja, ühe elemendi ja sihitud tmp-testidega väärtusega 100; ühtegi viga ei esinenud. Tulemus: hidden_files/lisp-uuring/v7-pakk68/tulemus.txt
- **Fact (mõõdetud):** Ükski agent ei ehitanud listi kujul (list a b c); mõlemad kasutasid selle asemel nurksuluvormi ja splice-vormi [~@args]. Tulemus: hidden_files/lisp-uuring/v7-pakk68/agent-a.hy
- **Logic-deduction:** V7 keeluosa parandas täpselt selle kukkumise, mille jaoks ta sündis, ja kukkumine ei kolinud uude klassi; see on sarja kolmas kord pärast v3 ja v4 lauseid, kus parandus ei avanud uut klassi.

## 2. Keeld loeti täpselt, mitte üle (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad agendid kasutasid ikka vormi (list args) ühe argumendiga, mis on lubatud kuju: agent A genereeritud makros ja agent B abifunktsioonis ning Expression ehituses. Tulemus: hidden_files/lisp-uuring/v7-pakk68/agent-b.hy
- **Logic-deduction:** Keeluosa ei tekitanud ülevältimist: agendid eristasid keelatud kolme argumendi kuju lubatud ühe argumendi kujust, seega keeld koos põhjusega (Pythoni list võtab ühe argumendi) õpetab piiri, mitte ainult keelatud sõna.
- **Fact (mõõdetud):** Kolm esimest makrot (name-list, vals, tuple-of) on mõlemal agendil sõnasõnaliselt identsed; erinevus algab def-consts makro juurest. Tulemus: hidden_files/lisp-uuring/v7-pakk68/agent-a.hy
- **Logic-deduction:** Paki 28 identse korduse piir kehtib ka siin: pool ülesannetest on üks mõõtmine, mitte kaks, ja 12/12 ei ole kaheteistkümne sõltumatu katse tulemus.

## 3. Kindlusmärge (vaiksemalt)

- **Fact (mõõdetud):** Agent A märkis viis makrot sure ja ühe unsure, agent B neli sure ja kaks unsure; kõik kaksteist läbisid, kaasa arvatud mõlema agendi unsure-märgiga def-consts. Tulemus: hidden_files/lisp-uuring/v7-pakk68/tulemus.txt
- **Logic-deduction:** Koond pakkidest 55 kuni 68 on sure 89/120 ehk 74 protsenti ja unsure 34/48 ehk 71 protsenti; kindlusmärge ei ole värav ja selles pakis ei eristanud see midagi, sest kukkumisi ei olnud.

## 4. Vastuväide ja Marguse nurk (julgemalt)

- **Logic-deduction:** Mõlemad agendid on samast mudeliperest ja ülesanded autori valitud list-ehituse ümber; paki 17 vastuolu, kus 6/12 Common Lisp lahtrit ei laadinud, jääb endiselt lahti ja edu määr teise mudeliperega on mõõtmata.
- **Theory (julgemalt):** Lause seitsme osa peal on nüüd mõõdetud muster: keeluosad koos põhjusega töötavad sõnastusega, lubaosad vajavad täpset kuju; järgmine katse võiks kontrollida, kas üks keeluosa üldistub sugulasklassile, näiteks dict ja set konstruktoritele, ilma neid eraldi nimetamata.
- **Likely:** Marguse agentruumile on v7 lause kasutatav spetsina juba praegu, sest iga osa on eraldi mõõdetud kukkumise vastu; lause enda heakskiit ja värava otsus ootavad Margust.
- **Logic-deduction:** Otsusepakett ei ole muutunud: värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus ootavad Margust.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 68 kaart v7 lause list-keeluosa katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks keeluosa üldistus dict/set konstruktoritele või raskem ülesanne, kus v7 ei kata.
- Tõestamata jäi: edu määr teise mudeliperega, kas keeluosa üldistub nimetamata sugulasklassile.
