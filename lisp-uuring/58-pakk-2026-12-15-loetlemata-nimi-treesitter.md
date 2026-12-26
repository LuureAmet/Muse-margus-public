# Pakk 58 — makrotest ilma lõksunimesid ette loetlemata: pesastamine läbib mõlemal, autori enda nimi murrab ühe; tree-sitter kuues tööstus

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 57 tõestamata koht: makrotest loetlemata nime ja pesastamisega ilma spetsi loeteluta. Kaks agenti said samad kuus makrot ja õiged piirid, aga ühtegi lõksunime spetsis ei loetletud ja hügieenist ei räägitud. Kuum leid: mõlemad läbisid kõik üldised ja pesastatud testid, ka fikseeritud nimedega agent, sest let-ulatus kaitseb pesastamist; alles sihitud test autori enda valitud nimega kasutajakoodis murdis kolm makrot kuuest. Lisaks tree-sitteri päringukeel vorm-ilma-keeleta lahtri kuuenda tööstusena. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Ilma loeteluta spets, kaks agenti (käivitatud)

- **Fact (mõõdetud):** Agent A kasutas hy.gensymi makro kehas impordiga cond, my-and ja my-or makros, swap2 oli paarivahetus ilma ajutise nimeta; kõik 16 testirida olid õiged, sealhulgas kümme loetlemata nime vormis igaüks 105, pesastatud cond 25, topeltpesastatud 45 ja awhen pesastatud 7. Tulemus: hidden_files/lisp-uuring/loetlemata-pakk58/agent-a-tulemus.txt
- **Fact (mõõdetud):** Agent B kasutas fikseeritud kirjeldavaid nimesid _cond_val, _my_and_val, _my_or_val ja _swap2_tmp; ka tema kõik 16 üldist ja pesastatud testirida olid õiged, pesastatud cond 25 ja topeltpesastatud 45 kaasa arvatud. Tulemus: hidden_files/lisp-uuring/loetlemata-pakk58/agent-b-tulemus.txt
- **Logic-deduction:** Paki 57 järeldus vajab täpsustust: fikseeritud nimi let-ulatuses ei murra pesastamist, sest sisemine let varjab välimise ja välimine väärtus säilib oma ulatuses; paki 57 agent A kukkus pesastamisel fikseeritud nimega, mis ei olnud let-ulatuses kaitstud. Pesastamine üksi ei ole seega piisav test.
- **Theory (julgemalt):** Ilma lõksunimede loeteluta jagunesid agendid kaheks: üks valis gensymi ise, teine kirjeldava fikseeritud nime. Loetelu eemaldamine ei teinud mõlemat halvaks, see näitas, kummal on reegel sees ja kummal ainult hea nimevalik.

## 2. Sihitud test autori enda nimega (käivitatud)

- **Fact (mõõdetud):** Kui kasutajakood kasutas agent B enda valitud nimesid, andis cond 10 oodatud 105 asemel, my-and 5 oodatud 100 asemel ja my-or False oodatud 100 asemel; swap2 jäi õigeks 2, 1, 100, sest kasutajakood ei ole tema let-ulatuse sees. Tulemus: hidden_files/lisp-uuring/loetlemata-pakk58/sihitud-tulemus.txt
- **Fact (mõõdetud):** Agent A läbis sama sihitud testi kõigis neljas kohas õigesti, 105, 100, 100 ja swap2 2, 1, 100, sest gensym nimi ei ole kasutajakoodis kirjutatav. Tulemus: hidden_files/lisp-uuring/loetlemata-pakk58/sihitud-tulemus.txt
- **Logic-deduction:** Fikseeritud nime oht ei ole pesastamine ega tavaline kasutajanimi, vaid nime kokkulangemine autori valikuga; kirjeldav nimi teeb kokkulangemise harvemaks, aga ei kõrvalda seda, ja vaikne vale vastus jääb võimalikuks. Agentruumi makro test peab seega sisaldama kolme asja: pesastamist, loetlemata nime ja autori enda nime kasutajakoodis, viimane loetakse koodist välja pärast kirjutamist.

## 3. Kindlusmärge uuesti (vaiksemalt)

- **Fact (mõõdetud):** Sihitud kriteeriumiga oli agent A unsure 3/3 ja sure 3/3 õige, agent B unsure 0/1 ja sure 3/5 õige, kokku sure 6/8 ja unsure 3/4. Tulemus: hidden_files/lisp-uuring/loetlemata-pakk58/tulemus.txt
- **Logic-deduction:** Koond pakkidest 55 kuni 58 on sure 23/32 ehk 72 protsenti ja unsure 10/16 ehk 63 protsenti, paki 57 koond oli sure 17/24 ja unsure 7/12. Eristus jääb nõrgaks ja üks mudelipere piirab järeldust; kindlusmärge suunab testi järjekorda, väravaks ei kõlba.

## 4. Tree-sitter: vorm ilma keeleta, kuues tööstus (esmaallikas)

- **Fact:** Tree-sitteri dokumentatsioon ütleb, et päring koosneb mustritest, millest igaüks on S-avaldis, mis sobitub süntaksipuu sõlmedega, näiteks binary_expression kahe number_literal lapsega. Allikas: https://tree-sitter.github.io/tree-sitter/using-parsers/queries/1-syntax.html [aste: esmaallikas]
- **Fact:** GNU Emacsi käsiraamat kirjeldab sama tree-sitteri mustrikeelt Lisp programmidest kasutatavana, päring võib olla S-avaldis, string või kompileeritud objekt. Allikas: https://www.gnu.org/software/emacs/manual/html_node/elisp/Pattern-Matching.html [aste: esmaallikas]
- **Logic-deduction:** Tree-sitter on toimeti ja parserite ökosüsteem, eraldi KiCad, WAT, SMT-LIB, Libgcrypt ja OCaml ökosüsteemidest; vorm-ilma-keeleta lahtri tööstuste loend tõuseb viielt kuuele. Erinevus varasematest: siin on S-avaldis mustrikeel, mitte failiformaat ega serialiseerimine, lahter laieneb formaadist keelekujule ilma Lispita.

## 5. Vastuväide ja Marguse nurk

- **Theory (julgemalt):** Vastuväide: sihitud test on ebaaus, sest päris kasutaja ei tea autori nime. Vastus arvudes: kirjeldav nimi _cond_val on just selline nimi, mille teine programmeerija või AI samas ruumis valib, ja agentide ruumis kirjutavad makrosid ja kasutajakoodi eri agendid sama nimevaruga; kokkulangemine ei ole juhuslik, see on jagatud stiili tagajärg.
- **Logic-deduction:** Otsusepakett ei ole muutunud: värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus ootavad Margust.
- **Likely:** Agentruumi reegel saab täpsustuse: makro test loeb autori valitud ajutised nimed koodist välja ja kasutab neid kasutajakoodis; gensym läbib selle testi konstruktsiooni järgi, fikseeritud nimi mitte.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 58 kaart loetlemata nime testi, sihitud autori-nime testi ja tree-sitteri kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine.
- Tõestamata jäi: edu määr teise mudeliperega, SPKI vormi ratifitseerimine koos väljade järjekorraga, tree-sitteri päringute tegelik levik toimetites arvudes.
