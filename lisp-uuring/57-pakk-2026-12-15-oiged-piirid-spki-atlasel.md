# Pakk 57 — lõksuteadlik spets õigete piiridega: üks agent 6/6, teine kukub pesastamisel; SPKI vorm kogu atlasel

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 56 kaks lahtist kohta: lõksuteadlik spets õigete piiridega uuesti ja SPKI vorm kogu atlase väidete peal koos väljade järjekorra reegliga. Mõlemad käivitatuna, lisaks kindlusmärke koondarvestus pakkidest 55 kuni 57, Dune kontroll vorm-ilma-keeleta lahtri loendamise kohta ja väidete trend. Kuum leid: spets, mis loetleb lõksunimed ette, õpetab agentile nimedest mööda minema, aga mitte unikaalsust iga laienduse kohta; agent A leiutas fikseeritud nime juhusliku lõpuga ja kukkus pesastatud cond testis 40 oodatud 25 asemel. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Lõksuteadlik spets õigete piiridega, kaks agenti (käivitatud)

- **Fact (mõõdetud):** Mõlemad agendid said parandatud spetsi, threading makro puudumine ja makro keha nähtavuse piir olid õigesti ette öeldud, lõksunimed _tmp, _a, _v ja _cond_thread_value loetletud; agent B läbis kõik 11 testi, cond 12, 105, 6, 25 ja 5, my-and ja my-or lõksud, swap2, awhen 10 ja None, dotimes2 10, my-or ühekorne hindamine. Tulemus: hidden_files/lisp-uuring/spki-atlas-pakk57/agent-b-tulemus.txt
- **Fact (mõõdetud):** Agent B ei kasutanud hy.gensymi, vaid uuid põhise unikaalse sümboli makro keha sees impordiga; swap2 oli üks setv paarivahetus ilma ajutise nimeta. Tulemus: hidden_files/lisp-uuring/spki-atlas-pakk57/agent-b.hy
- **Fact (mõõdetud):** Agent A kasutas fikseeritud nimesid juhusliku lõpuga, näiteks _cond_value_x9q7; kõik loetletud lõksunimed läbisid, aga pesastatud cond andis 40 oodatud 25 asemel, sest sisemine ja välimine laiendus jagavad sama fikseeritud nime. Tulemus: hidden_files/lisp-uuring/spki-atlas-pakk57/agent-a-tulemus.txt
- **Fact (mõõdetud):** Agent A awhen andis mõlemal juhul None oodatud 10 ja None asemel, ülejäänud neli makrot läbisid kõik testid. Tulemus: hidden_files/lisp-uuring/spki-atlas-pakk57/agent-a-tulemus.txt
- **Logic-deduction:** Paki 56 kaks veaklassi, autori spetsiviga ja defn nähtavus, kadusid õigete piiridega; alles jäi sügavam klass, unikaalsus peab olema iga laienduse kohta, mitte autori kohta. Fikseeritud nimi juhusliku lõpuga on ikka fikseeritud nimi.
- **Theory (julgemalt):** Lõksunimede loetelu spetsis on kahe teraga: see parandab tulemust loetletud nimede peal ja varjab, kas agent mõistab reeglit. Agentruumi test ei tohi nimesid ette loetleda, test peab sisaldama pesastamist ja loetlemata nime.

## 2. SPKI kanooniline vorm kogu atlasel (käivitatud)

- **Fact (mõõdetud):** Kogu atlas pakkidest 01 kuni 56 pluss 02b on 1661 sildiga väidet, Fact 876, Logic-deduction 463, Theory 260, Likely 62 ehk 3,7 protsenti. Tulemus: hidden_files/lisp-uuring/spki-atlas-pakk57/tulemus.txt
- **Fact (mõõdetud):** SPKI kanooniline vorm fikseeritud väljade järjekorraga pack, label, text andis kokku 619081 baiti, keskmine 372,7 baiti väite kohta; sama sisu EDN 593955 baiti ja JSON 608904 baiti, SPKI on EDN-ist umbes 4,2 protsenti pikem kogu atlasel, pakis 56 ühe kirje peal oli vahe 11 protsenti. Tulemus: hidden_files/lisp-uuring/spki-atlas-pakk57/tulemus.txt
- **Fact (mõõdetud):** Roundtrip parser taastas kõik 1661 kirjet täpselt, unikaalseid räse oli 1661 ja duplikaate null, kuigi unikaalseid väiteridu oli 1650, üksteist rida korduvad eri pakkides ja pack väli eristab need. Tulemus: hidden_files/lisp-uuring/spki-atlas-pakk57/tulemus.txt
- **Fact (mõõdetud):** Väljade järjekorra vahetus label ja pack vahel muutis baite kõigil 1661 kirjel; väljade järjekord on seega osa vormist ja peab olema ratifitseeritud koos vormiga, mitte iga kirjutaja valik. Tulemus: hidden_files/lisp-uuring/spki-atlas-pakk57/tulemus.txt
- **Fact (mõõdetud):** Väidete tekst on 437654 märki ja 447617 baiti, vahe 9963 baiti ehk 2,28 protsenti; märgipikkusega kodeering lõikaks umbes iga neljakümne neljanda baidi valest kohast. Tulemus: hidden_files/lisp-uuring/spki-atlas-pakk57/tulemus.txt
- **Fact (mõõdetud):** Merkle juur SPKI baidide peal on 8892728a0a0ce00663b05fa8b9a4970563c93c6766f1179b944c313f4fcfd810 ja plain rea peal 5143c9a178745e3af90d4727206f3fb38992b47bdf0ce7395d6fc7fd7c3e1ccb; checkpointi juur sõltub baidivormist, vormi vahetus vahetab juure ka siis, kui sisu ei muutu. Tulemus: hidden_files/lisp-uuring/spki-atlas-pakk57/tulemus.txt
- **Logic-deduction:** SPKI vorm on atlasel kasutuskõlblik kolme ratifitseeritava reegliga: väljade järjekord pack, label, text; pikkus baitides; tüüp struktuuris eristatud. Hind on 4,2 protsenti baite EDN vastu, kasu on mehaaniline parser ja üheselt määratud allkirja sisend. Päris võti jääb Marguse otsuseks punasesse tsooni.

## 3. Kindlusmärge koondarvestus pakkidest 55 kuni 57 (vaiksemalt)

- **Fact:** Pakis 55 oli sure 6/8 ja unsure 2/4 õige, pakis 56 sure 2/6 ja unsure 4/6 õige; mõlemad on kirjas vastavates pakkides.
- **Fact (mõõdetud):** Selles pakis oli sure 9/10 ja unsure 1/2 õige, agent A ainus sure viga oli awhen ja ainus unsure oli cond, mis kukkus pesastamisel; agent B sure 5/5 ja unsure 1/1. Tulemus: hidden_files/lisp-uuring/spki-atlas-pakk57/agent-a-tulemus.txt
- **Logic-deduction:** Kolme paki makroülesannete koond on sure 17/24 ehk 71 protsenti ja unsure 7/12 ehk 58 protsenti; suund on õige, aga eristus on nõrk ja valim väike, üks mudelipere. Kindlusmärge suunab testi järjekorda, väravaks see ei kõlba ka koondarvestuses.

## 4. Dune ei ole kuues tööstus (esmaallikas)

- **Fact:** Dune dokumentatsioon ütleb, et kõik Dune konfiguratsioonifailid kasutavad S-avaldustega sarnast lihtsat süntaksit, väärtused on aatomid, stringid ja listid. Allikas: https://dune.readthedocs.io/en/latest/_sources/reference/lexical-conventions.rst.txt [aste: esmaallikas]
- **Logic-deduction:** Dune on sama OCaml ökosüsteem mis paki 54 Jane Street sexp; vorm-ilma-keeleta lahtri tööstuste loend jääb viie peale, KiCad, WAT, SMT-LIB, Libgcrypt ja OCaml, Dune on OCaml sisene teine näide, mitte kuues tööstus. Loendamine ökosüsteemi, mitte failiformaadi järgi hoiab lahtri ausana.

## 5. Trend ja vastuväide (vaiksemalt)

- **Fact (mõõdetud):** Väidete arv paki kohta langes pakkide 45 kuni 56 jooksul 42 pealt 16 kuni 19 peale ja vaikuse mainivaid ridu on pakkides 46 kuni 56 kokku 29 ehk 11,9 protsenti, pakkides 1 kuni 24 oli see 3,5 protsenti. Tulemus: hidden_files/lisp-uuring/spki-atlas-pakk57/tulemus.txt
- **Theory (julgemalt):** Vastuväide püsib ja tugevneb arvudes: ilma Marguse otsuseta toodab rütm väiksemaid pakke ja rohkem vaikuseridu, kuigi iga pakk on käivitatud mõõtmine. See ei ole uuringu viga, see on otsuse puudumise hind, ja rütmi aeglustamine või otsusepaketi kinnitamine on Marguse valik.
- **Likely:** Järgmine kasulik samm ei ole uus makrokatse, vaid otsusepaketi üks rida korraga kinnitamine, alustades värava BLOCK või hoiatus valikust, mille hind on pakis 24 arvudes null uutele pakkidele.

## 6. Marguse nurk

- **Logic-deduction:** Otsusepakett ei ole muutunud: värav BLOCK või hoiatus, aste koos kohalike lisaväärtustega, R1 kuni R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine teistele atlastele, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus ootavad Margust.
- **Likely:** Agentruumi reegel saab neljanda rea: makro test sisaldab pesastamist ja loetlemata kasutaja nime, unikaalsus iga laienduse kohta, mitte autori kohta.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 57 kaart õigete piiridega spetsi, SPKI atlase vormi ja kindlusmärke koondarvestuse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine.
- Tõestamata jäi: edu määr teise mudeliperega, makrotest loetlemata nime ja pesastamisega ilma spetsi loeteluta, SPKI vormi ratifitseerimine koos väljade järjekorraga.
