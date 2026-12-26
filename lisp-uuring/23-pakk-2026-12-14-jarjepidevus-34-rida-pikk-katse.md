# Pakk 23 — Järjepidevuse tõend lühikesel kujul, 35 nõrga sõnaga Fact rida klassifitseeritud, pika ülesande esimene katse kahe agendiga

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 22 kolm küsimust korraga: järjepidevuse tõend päris lühikesel kujul prefiksikontrolli asemel; nõrga sõnaga Fact ridade klassifitseerimine; pika ülesande sulgude mõõtmine nägemata ülesandel. Kood ja tulemus: hidden_files/lisp-uuring/jarjepidevus-pakk23/katse.py ja hidden_files/lisp-uuring/jarjepidevus-pakk23/tulemus.txt. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Järjepidevuse tõend lühikesel kujul: prefiks asendatud logaritmiga (vaiksemalt)

- **Fact:** RFC 6962 järjepidevuse tõend PROOF(m, D[n]) on defineeritud rekursiivse SUBPROOF algoritmina ja tõendi sõlmede arv on ülalt piiratud ceil(log2(n)) + 1 sõlmega. Allikas: https://datatracker.ietf.org/doc/html/rfc6962
- **Fact (mõõdetud):** Meie SUBPROOF generaator ja RFC 6962-bis kontrollija läbisid ammendava testi kõigi paaride 1 kuni m väiksem n kuni 129 korral: 8256 õnnestumist, 0 ebaõnnestumist, tulemus failis hidden_files/lisp-uuring/jarjepidevus-pakk23/tulemus.txt
- **Fact (mõõdetud):** Esimene kontrollija versioon oli vale ja kukkus kõigil juhtudel; viga oli esimese tõendisõlme käsitluses, parandus on koodis nähtav ja ammendav test püüdis vea enne ühtegi väidet kinni, tulemus failis hidden_files/lisp-uuring/jarjepidevus-pakk23/tulemus.txt
- **Fact (mõõdetud):** Päris pakkide kasvul 22 faililt 23 failile on tõend 4 räsi ehk 128 baiti prefiksikontrolli 22 räsi ehk 704 baidi asemel ja kontroll õnnestus, tulemus failis hidden_files/lisp-uuring/jarjepidevus-pakk23/tulemus.txt
- **Fact (mõõdetud):** Mahus 100000 lehte on tõend 11 kuni 17 räsi ehk 352 kuni 544 baiti sõltuvalt vanast suurusest, prefiks oleks kuni 99999 räsi, tulemus failis hidden_files/lisp-uuring/jarjepidevus-pakk23/tulemus.txt
- **Logic-deduction:** Paki 22 tunnistaja piir on nüüd suletud kujult, mitte ainult mahult. Tunnistaja ei pea enam lehti saama ega vana juurt prefiksist uuesti arvutama; ta saab vana suuruse, uue checkpointi ja 4 räsi. Kuju on sama, mida päris protokoll kasutab, seega prototüüp ei õpeta enam vale harjumust.
- **Theory (julgemalt):** Meie mahus on baitide võit tühine ja seda ei tohi müüa põhjusena. Päris võit on teine: tõend on nii lühike, et selle saab panna runi lõpuridade sisse inimloetaval kujul. Checkpoint lause pluss 4 räsi on kogu ajaloo aususe kontroll ühel ekraanil.

## 2. Fork, võltsimine ja tõendi piir lühikese tõendiga (vaiksemalt ja julgemalt)

- **Fact (mõõdetud):** Kasvu sisse peidetud fork, kus pakk 07 oli muudetud ja üks leht lisatud, ei läbinud kontrolli ausa vana juure vastu ka lühikese tõendiga, tulemus failis hidden_files/lisp-uuring/jarjepidevus-pakk23/tulemus.txt
- **Fact (mõõdetud):** Sama fork tõend läbis kontrolli fork enda vana juure vastu, tulemus failis hidden_files/lisp-uuring/jarjepidevus-pakk23/tulemus.txt
- **Fact (mõõdetud):** Ühe tõendisõlme muutmine, tõendi lühendamine ja tõendi pikendamine ühe räsiga lükati kõik tagasi, tulemus failis hidden_files/lisp-uuring/jarjepidevus-pakk23/tulemus.txt
- **Logic-deduction:** Teine rida on selle paki kõige ausam rida. Tõend ei ütle, milline ajalugu on õige; tõend ütleb, et uus ajalugu jätkab täpselt seda vana juurt, mida tunnistaja hoiab. Kui tunnistaja hoiab fork juurt, tõestab tõend fork jätkumist sama hästi. Matemaatika seob jätkumise, mitte tõde. TOFU auk pakist 22 ei kao lühikese tõendiga, ta jääb täpselt samaks.
- **Logic-deduction:** Kolm kihti on nüüd igaüks oma kujul valmis: värav kontrollib tõendit real, silt ütleb kindlust, checkpoint pluss järjepidevuse tõend seob ajaloo. Puudu ei ole enam kuju, puudu on otsused: allkiri, tunnistajad ja värava BLOCK või hoiatus. Need on Marguse otsused, mitte tehniline töö.

## 3. Nõrga sõnaga Fact read klassifitseeritud: 35 rida, mitte 34 (vaiksemalt)

- **Fact (mõõdetud):** Heuristika leidis nüüd 35 nõrga sõnaga Fact rida, üks rohkem kui pakis 22, sest paki 22 enda auditirida sisaldab samu sõnu ja loeb iseennast kaasa, tulemus failis hidden_files/lisp-uuring/jarjepidevus-pakk23/tulemus.txt
- **Fact (mõõdetud):** Reeglipõhine jaotus on vaikus 15, vastuolu 4, väide või kuulujutt 5, teisene 5 ja muu nõrk 6 rida, kõik read on tulemusfailis loetletud paki ja reanumbriga, tulemus failis hidden_files/lisp-uuring/jarjepidevus-pakk23/tulemus.txt
- **Logic-deduction:** Käsitsi lugedes on enamik vaikuse ja vastuolu ridu õigesti Fact: väide on dokumenteeritud vaikuse või allikate lahknevuse enda kohta ja silt koos märkusega ütleb seda ausalt. Neid Likely peale langetamine teeks uuringu ebatäpsemaks, mitte ausamaks.
- **Logic-deduction:** Umbes 8 kuni 10 rida on päris Likely kandidaadid: kuulujutt pakis 05, müüja sajakordne väide pakis 07, projekti väide teisese kokkuvõtte kaudu pakis 13, hinnanguline bassein pakis 06, foorumiväide pakis 10, teise käe statistika pakis 12 ja DC nõrk väide vaikuse rea sees pakis 21. Ühine muster: rea sees on kaks väidet, üks kindel ja üks nõrk, ja silt katab mõlemat.
- **Logic-deduction:** Kaks kandidaati on vahepeal ise paranenud: SO protsendid pakis 06 said pakis 17 esmaallika ja AGATE teise käe kokkuvõte pakis 11 sai pakis 14 arXiv esmaallika. Ajalugu ei muuda, aga kattekiht saab need read nüüd tõestatud märkida.
- **Theory (julgemalt):** Parandus ei ole siltide ümberkirjutamine vanades pakkides, parandus on vormi reegel uutele pakkidele: üks rida, üks väide, üks silt. Kui reas on vaikus ja nõrk väide korraga, lähevad need kahele reale kahe sildiga. See reegel on odavam kui iga auditi kordamine.

## 4. Pika ülesande esimene katse: kaks agenti, nägemata spetsifikatsioon, EDN ja Hy (vaiksemalt)

- **Fact (mõõdetud):** Kaks sõltumatut agenti said sama spetsifikatsiooni, 12 väidet ja 6 nurka sügava pesastusega, üks EDN ja üks Hy kujul, ilma tööriistadeta ja ilma paranduseta; mõlemad vastused on sõna-sõnalt salvestatud failidesse hidden_files/lisp-uuring/jarjepidevus-pakk23/esimene-katse-edn.txt ja hidden_files/lisp-uuring/jarjepidevus-pakk23/esimene-katse-hy.txt
- **Fact (mõõdetud):** EDN vastus on 1963 märki, tasakaalus, suurim sügavus 5, kõik 12 id-d järjekorras 1 kuni 12, 12 anchors paari, 18 findings skoori ja 6 open listi, tulemus failis hidden_files/lisp-uuring/jarjepidevus-pakk23/tulemus.txt
- **Fact (mõõdetud):** Hy vastus on 2257 märki, tasakaalus, suurim sügavus 6, kõik 12 id-d järjekorras 1 kuni 12, 12 anchors paari, 18 findings skoori ja 6 open listi, tulemus failis hidden_files/lisp-uuring/jarjepidevus-pakk23/tulemus.txt
- **Logic-deduction:** Ausad piirid: mõlemad agendid on sama mudelipere, ülesanne oli andmestruktuur mitte programm, sisu oli korduv muster ja spetsifikatsioon oli täpne. See ei lükka ümber paki 17 mõõtmist, kus 6 Common Lisp rakku 12-st ei laadinud esimesel katsel. See näitab kitsamalt: korduva mustriga pikk andmestruktuur õnnestub esimesel katsel ka 2000 märgi juures.
- **Logic-deduction:** Erinevus paki 17 olukorrast on õpetlik: seal oli vaba programm ilma täpse vormita, siin oli täpne vorm ilma vabaduseta. Sulgude risk ei ole pikkus üksi, risk on pikkus pluss vabadus. Meie väidete vorm vähendab mõlemat: vorm on fikseeritud ja värav kontrollib iga rea.
- **Theory (julgemalt):** Järgmine aus katse on sama pikkus, aga ilma korduva mustrita: iga väide erineva kujuga, segatud pesastus, ja mitu mudelit. Kui see ka õnnestub, on sulgude hirm meie kasutusjuhul väike. Kui kukub, teame täpselt, kus piir on.

## 5. Marguse nurk: runi lõpp kolme reaga, prototüüp päris arvudel (julgemalt)

- **Fact (mõõdetud):** Kolme rea prototüüp pakkide 01 kuni 22 pluss 02b peal annab 23 faili, 738 sildistatud väidet, checkpoint juure 76c4a1a4ee5bfde8 algusega ja siltide jaotuse Fact 410, Logic-deduction 183, Theory 116, Likely 29 ehk Likely osakaal 3,9 protsenti, tulemus failis hidden_files/lisp-uuring/jarjepidevus-pakk23/tulemus.txt
- **Logic-deduction:** Kolm rida ütlevad ausalt ka seda, mida puudu on: allkiri puudub ja tunnistajat ei ole. Rida, mis nimetab oma puudused, on usaldusväärsem kui rida, mis näitab ainult rohelist. See on sama põhimõte nagu siltidel: nõrkus nimetatakse, mitte ei peideta.
- **Theory (julgemalt):** Future hoped kuju on nüüd ehitatav ilma uue keele ja ilma uue süsteemita: iga run lõpeb värava tulemuse, checkpoint lause koos 4 räsiga ja siltide jaotusega. Margus loeb kolm rida, pakk ise on lugemiseks valik. Otsus, kas värav peatab või hoiatab, jääb Margusele ja prototüüp töötab mõlemal juhul.
- **Logic-deduction:** Lost potential tagantjärele veel kord: Lisp image oli elav, aga tal puudus nii checkpoint kui ka silt. Meie pakid on vastupidine: iga väide sildiga, ajalugu juurega, aga elavat image ei ole. Kumbki pool üksi ei ole kogu asi; elav süsteem, mis mäletab ja tõestab, on mõlema ühendus.

## Vastuväited

- **Logic-deduction:** Ammendav test kuni 129 leheni tõestab generaatori ja kontrollija kooskõla, mitte vastavust teiste implementatsioonidega. Päris koostalitlus vajab testvektoreid välisest allikast; meie kaks viga, mis test püüdis, näitavad, miks see oluline on.
- **Logic-deduction:** Klassifikatsioon 8 kuni 10 Likely kandidaati on ühe lugeja otsus, mitte mõõtmine. Teine lugeja võib piiri mujale tõmmata. Arv on suurusjärk, mitte täpne loendus.
- **Logic-deduction:** Kaks agenti samast mudeliperest ei ole mitme mudeli mõõtmine. Paki 17 vastuolu jääb lahti, kuni katse tehakse erinevate mudelite ja vabama ülesandega.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 23 kaart järjepidevuse tõendi, 35 rea klassifikatsiooni ja pika katse leidudega.
- Järgmine järjekorrast: koostalitluse testvektorid välisest allikast; vaba pika ülesande katse ilma korduva mustrita; üks rida üks väide reegel väravasse; Schevana litsents, Modus kasutajate arv ja DC esmaallikas ikka vaikus; Marguse otsused värava BLOCK või hoiatus, kattekihi ja R1 kuni R5 heakskiit, päris võti punases tsoonis.
- Tõestamata jäi: kas keegi kolme rida päriselt loeb, kas koostalitlus välisvektoritega kehtib, kus on sulgude piir vabal ülesandel.
