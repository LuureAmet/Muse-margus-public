# Pakk 56 — gensym impordiga läbib hügieenilõksu; lõksuteadlik spets muudab agendi strateegiat; SPKI kanooniline vorm meie väidetel

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 55 kaks lahtist kohta: gensym impordiga makro hügieenilõksu läbimine samadel testidel ja SPKI kanoonilise vormi sobivus meie väidete baidiesituseks. Mõlemad käivitatuna, lisaks kahe agendi lõksuteadlik makrokatse. Kuum leid: kui spets ütleb lõksu reegli ette, ei kasuta kumbki agent fikseeritud nime ega hy.gensymi, mõlemad leiutavad oma unikaalse sümboli, ja kindlusmärge pöördub ümber, sure 2/6, unsure 4/6. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Gensym versioonid samadel lõksutestidel (käivitatud)

- **Fact (mõõdetud):** Gensym nimega cond makro andis baastestis 12, sama nimega kasutaja muutuja korral vormis 105 ja testis 6, pesastatult 25 ja tühjalt 5; pakis 55 fikseeritud nimega versioon andis samades kohtades 10 ja 5. Tulemus: hidden_files/lisp-uuring/gensym-spki-pakk56/tulemus.txt
- **Fact (mõõdetud):** Gensym versioonid my-and, my-or ja swap2 läbisid sama nimega kasutaja muutuja testid, awhen andis 10 ja None, dotimes2 summa 10; kokku 10/10 testi. Tulemus: hidden_files/lisp-uuring/gensym-spki-pakk56/tulemus.txt
- **Fact (mõõdetud):** Gensym import faili alguses ei piisa vormhaaval eval-is, makro keha ei näe seda ja laiendus kukub NameError veaga; töötav muster on import makro keha sees ja hy.gensym kutsumine, nagu pakis 53. Tulemus: hidden_files/lisp-uuring/gensym-spki-pakk56/tulemus.txt
- **Logic-deduction:** Hügieenilõks on parandatav ühe reaga, aga paranduse koht on sama petlik kui viga ise, import peab olema makro kehas, mitte faili alguses. Agentruumi reegel: makro test sisaldab sama nimega kasutaja muutujat ja gensym import on makro keha sees.

## 2. Lõksuteadlik spets kahe agendiga (käivitatud)

- **Fact (mõõdetud):** Mõlemad agendid said spetsi, mis ütles lõksu reegli ette, ajutine nimi ei tohi kasutaja muutujat varjata; kumbki ei kasutanud fikseeritud nime ega hy.gensymi, agent A leiutas random põhise Symbol nime makro kehas ja agent B uuid abifunktsiooni defn kujul. Tulemus: hidden_files/lisp-uuring/gensym-spki-pakk56/agent-a-tulemus.txt
- **Fact (mõõdetud):** Agent A viis makrot kuuest läbisid kõik lõksutestid käivitatuna päris failis, my-and 7 ja 100, my-or 100 ja 100, swap2 2 1 99, awhen 10 ja None, dotimes2 10; cond kukkus, sest spets väitis valesti, et threading makro on Hy tuumas, Hy 1.3.1 tuumas seda ei ole ja see on autori spetsiviga, mitte agendi viga. Tulemus: hidden_files/lisp-uuring/gensym-spki-pakk56/agent-a-tulemus.txt
- **Fact (mõõdetud):** Agent B viis makrot kuuest kukkusid NameError veaga ka päris failis, sest makro keha ei näe sama faili defn abifunktsiooni; ainult awhen töötas. Tulemus: hidden_files/lisp-uuring/gensym-spki-pakk56/agent-b-tulemus.txt
- **Fact (mõõdetud):** Kindlusmärge pöördus selles katses ümber, sure 2/6 õige ja unsure 4/6 õige; agent A märkis unsure viis makrot, millest neli töötasid, agent B märkis sure viis makrot, millest üks töötas. Tulemus: hidden_files/lisp-uuring/gensym-spki-pakk56/agent-b-tulemus.txt
- **Logic-deduction:** Lõksu reegli etteteadmine muutis strateegiat täielikult, fikseeritud nimesid ei olnud, aga tõi uue veaklassi, makro keha ja faili nähtavuse piiri. Paki 55 järeldus, kindlusmärge suunab testi järjekorda, ei ole värav, sai kinnitust vastupidises suunas.
- **Theory (julgemalt):** Agendi makrooskus ei ole keeleoskus, see on piiride kaart, kus makro keha näeb, kus import elab, milline nimi on tuumas. Spets, mis annab piirid ette, on rohkem väärt kui spets, mis annab süntaksi ette; meie spets andis ühe piiri õigesti ja ühe valesti ning tulemus järgis täpselt seda.

## 3. SPKI kanooniline vorm meie väidetel (käivitatud)

- **Fact:** RFC 9804 ütleb, et kanooniline vorm esitab iga oktetistringi verbatim kujul pikkus, koolon, sisu ja iga listi ilma tühikuteta, ning see vorm on üheselt määratud ja mõeldud digitaalallkirja jaoks. Allikas: https://ftp.nic.ad.jp/rfc/rfc9804.html [aste: esmaallikas]
- **Fact (mõõdetud):** Meie väitekirje kanooniline vorm oli 149 baiti, sama sisu EDN 134 baiti ja JSON 141 baiti; kanooniline vorm on umbes 11 protsenti pikem kui EDN, aga parseri piir on mehaaniline. Tulemus: hidden_files/lisp-uuring/gensym-spki-pakk56/tulemus.txt
- **Fact (mõõdetud):** Viis kokkupõrke paari, sealhulgas ab ja c vastu a ja bc, sulgu sisaldav string, kodeeringut meenutav string 3:abc, tühi list vastu tühja stringi, andsid kõik erinevad baidid; roundtrip parser taastas kirje täpselt. Tulemus: hidden_files/lisp-uuring/gensym-spki-pakk56/tulemus.txt
- **Fact (mõõdetud):** Eesti tähed on lõks, tõenäoline õäöü on 15 märki aga 21 baiti ja märgipikkusega kodeering lõikab sisu valest kohast; pikkus peab olema baitides. Tulemus: hidden_files/lisp-uuring/gensym-spki-pakk56/tulemus.txt
- **Fact (mõõdetud):** Kanooniline vorm ei sorteeri välju, label ja tier järjekorra vahetus muutis räsi; tüüp ilma vihjeta põrkab kokku, arv 5 ja string 5 on samad baidid, display vihje int vastu str eristab need. Tulemus: hidden_files/lisp-uuring/gensym-spki-pakk56/tulemus.txt
- **Logic-deduction:** SPKI vorm sobib meie väidete baidiesituseks kolmel tingimusel, väljade järjekord on vormis fikseeritud, pikkus on baitides ja tüübid kannavad vihjet või on struktuuris eristatud. See on checkpointi ja L5 prototüüpide puuduv üheselt määratud baidikiht, päris võtme otsus jääb Margusele punasesse tsooni.

## 4. Vastuväide ja Marguse nurk (vaiksemalt)

- **Theory (julgemalt):** Vastuväide püsib, üks mudelipere, kuus ülesannet ja autori spetsiviga threading makro kohta näitab, et mõõtja ise on osa mõõtmisest. Aga spetsiviga on kirjas ja agendi tulemus on sellest eraldatud.
- **Logic-deduction:** Otsusepakett ei ole muutunud, värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus ootavad Margust.
- **Likely:** Agentruumi reegel saab kolmanda rea, spets annab piirid ette, makro keha nähtavus, impordi koht ja tuuma nimed, ning iga piir on kontrollitud enne spetsi saatmist.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 56 kaart gensym lõksutesti, lõksuteadliku spetsi ja SPKI vormi kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine.
- Tõestamata jäi: edu määr teise mudeliperega, lõksuteadlik spets õigete piiridega uuesti, SPKI vorm kogu atlase väidete peal koos väljade järjekorra reegliga.
