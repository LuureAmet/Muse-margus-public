# Pakk 55 — hügieenilõks käivitatuna: sama nimi annab vale vastuse vaikselt; kindlusmärge 12 ülesandel; SPKI RFC 9804

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 54 reegel: ilma Marguse otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine. See pakk teeb cond hügieenilõksu käivitatuna, kindlusmärke täpsuse 12 makroülesandel kahe agendiga ja SPKI S-avalduste esmaallika. Kuum leid: fikseeritud ajutine nimi makro sees annab sama nimega kasutaja muutuja korral vaikselt vale vastuse, ilma veateateta. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. cond hügieenilõks käivitatuna (käivitatud)

- **Fact (mõõdetud):** Paki 54 parandatud cond makro andis baastestis 12, aga kui kasutaja muutuja nimi oli `_cond_thread_value` väärtusega 100 ja vorm oli `(+ _cond_thread_value)`, tuli vastuseks 10 naiivse ootuse 105 asemel, sest makro ajutine nimi varjas kasutaja oma; väljaspool makrot jäi muutuja 100. Tulemus: hidden_files/lisp-uuring/hugieen-pakk55/hugieen-tulemus.txt
- **Fact (mõõdetud):** Sama nimi testis andis 5 naiivse ootuse 6 asemel, sest test `(> _cond_thread_value 50)` nägi niiditud väärtust 5, mitte kasutaja 100; pesastatud cond andis õige 25. Tulemus: hidden_files/lisp-uuring/hugieen-pakk55/hugieen-tulemus.txt
- **Logic-deduction:** See on vaikne viga, mitte kukkumine. Pakis 53 varjas gensym viga loogikavea ja siin varjab fikseeritud nimi kasutaja muutuja; mõlemad on sama perekond, makro pinna detail, mida tavatest ei näe.
- **Likely:** Agentruumi makrode reegel saab konkreetse kuju, ajutine nimi peab olema gensym või fn sidumine ja test peab sisaldama sama nimega kasutaja muutujat, muidu hügieen on tõestamata.

## 2. Kindlusmärge 12 makroülesandel, kaks agenti (käivitatud)

- **Fact (mõõdetud):** Agent A kirjutas 6 makrot, sure märgega 4 ja unsure märgega 2; käivitatuna töötas sure rühmast 2 ja unsure rühmast 0, swap2, my-or ja cond->2 kukkusid kõik NameError veaga, sest `gensym` ei ole Hy-s ilma impordita nähtav, awhen kukkus, sest Hy `if` nõuab else haru. Tulemus: hidden_files/lisp-uuring/hugieen-pakk55/tulemus.txt
- **Fact (mõõdetud):** Agent B kirjutas teised 6 makrot, sure 4 ja unsure 2; käivitatuna töötasid kõik 6, sealhulgas mõlemad unsure ülesanded case2 ja thread-first2, sest B vältis gensymi ja kasutas fn sidumist ning fikseeritud nimesid. Tulemus: hidden_files/lisp-uuring/hugieen-pakk55/tulemus.txt
- **Fact (mõõdetud):** Kokku sure 6/8 õige ja unsure 2/4 õige; B fikseeritud nime `_my_and_a` lõks andis sama nimega kasutaja muutuja korral 5 naiivse ootuse 100 asemel. Tulemus: hidden_files/lisp-uuring/hugieen-pakk55/tulemus.txt
- **Logic-deduction:** Kindlusmärge eristab riski suunda, sure rühm õnnestus sagedamini, aga ei ole värav, sest sure rühmas kukkus 2 ja unsure rühmas töötas 2. Paki 54 tulemus, mõlemad unsure kohad valed, ei üldistu seaduseks.
- **Theory (julgemalt):** Gensym on Hy pinna kõige petlikum koht, agent A kasutas seda kolm korda kindlalt ja kukkus kolm korda, agent B ei kasutanud üldse ja läbis kõik tavatestid, aga maksis hügieenilõksuga. Õige tööriist valesti kutsutuna on halvem kui lihtne tööriist koos lõksuga, kuni lõksu test puudub.

## 3. SPKI S-avaldused RFC 9804: vorm ilma keeleta juur (vaiksemalt)

- **Fact:** RFC 9804 juunist 2025 kirjeldab SPKI S-avaldusi, mis loodi 1996/1997 SPKI sertifikaatide jaoks ja mille kanooniline vorm annab üheselt määratud esituse digitaalallkirja jaoks. Allikas: https://ftp.nic.ad.jp/rfc/rfc9804.html [aste: esmaallikas]
- **Fact:** Sama RFC ütleb, et need S-avaldused on aktiivses kasutuses GnuPG ja Ribose RNP vahel ning GNU pool on Libgcrypt teek. Allikas: https://ftp.nic.ad.jp/rfc/rfc9804.html [aste: esmaallikas]
- **Logic-deduction:** Paki 53 Libgcrypt lahter ei ole eraldiseisev tööstus, see on SPKI juure elav haru; vorm ilma keeleta nimekiri on KiCad, WAT, SMT-LIB, OCaml ja SPKI perekond Libgcryptiga selle sees.
- **Theory (julgemalt):** SPKI delegatsioonisertifikaat, õiguse edasiandmine kitsendatuna, on meie L5 caveat mõtte vanem sugulane S-avalduse kujul. Kanooniline vorm allkirja jaoks on täpselt see koht, kus meie checkpoint ja L5 prototüübid vajavad üheselt määratud baite, otsus päris võtme kohta jääb Margusele punasesse tsooni.

## 4. Vastuväide ja Marguse nurk (vaiksemalt)

- **Theory (julgemalt):** Vastuväide püsib, üks mudelipere, iga ülesanne üks agent ja hügieenilõksu test on meie enda ehitatud. Aga mõõtmine on aus, tavatestid ja lõksutest on eraldi näidatud ning sure ja unsure arvud on mõlemad kirjas.
- **Logic-deduction:** Otsusepakett ei ole muutunud, värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus ootavad Margust.
- **Likely:** Agentruumi reegel saab kaks rida juurde, unsure märge suunab testi järjekorda ja iga makro test sisaldab sama nimega kasutaja muutujat.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 55 kaart hügieenilõksu, kindlusmärke ja SPKI kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine.
- Tõestamata jäi: edu määr teise mudeliperega, gensym impordiga makro hügieenilõksu läbimine samadel testidel, SPKI kanoonilise vormi sobivus meie väidete baidiesituseks.
