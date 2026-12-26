# Pakk 78 — setv ja let sidumise klass: kontroll ei valinud setv-d, vaid fn-sidumise; let erineb fn-ist return ja break käitumises

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 77 järgmine mõõtmine: setv ja let sidumise klass keelu ja asendusega. Kuum leid: kui spets ütles semantika nõude otse välja (väline muutuja ei muutu, kaks kutset samas avaldises on sõltumatud), ei kirjutanud kontrollharu kumbki agent setv sidumist, vaid mõlemad valisid fn-sidumise ja läbisid kõik testid; keeld koos let asenduskujuga läbis samuti kõik, aga fn ja let ei ole samaväärsed, sest fn neelab kehas oleva return ja break, let säilitab mõlemad. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Esmaallikad ja katse ehitus (vaiksemalt)

- **Fact:** Hy 1.3.1 käsiraamat näitab makro lõksu, kus laienduses olev (setv x ...) muudab olemasolevat muutujat kavandatud uue muutuja asemel, ja soovitab ajutise nime jaoks hy.gensym kasutamist. Allikas: https://hylang.org/hy/doc/v1.3.1/macros [aste: esmaallikas]
- **Fact:** Samas käsiraamatus on ka reklaamitud nime muster: makro võib kasutajale lubada kindla nime, näiteks Hyrule ap-if seob nime it, seega kasutaja nime sidumine on keele enda tunnustatud makroliides, mitte viga. Allikas: https://hylang.org/hy/doc/v1.3.1/macros [aste: esmaallikas]
- **Fact:** Pakis 77 oli asendusharu ainus viga vaikne setv sidumine with-pair makros, mis andis samas avaldises kahe kutse korral 3 oodatud 30 asemel, let kuju läbis kõik. Allikas: pakk 77, tulemus hidden_files/lisp-uuring/keeld-kontroll-pakk77/tulemus.txt
- **Fact (käivitatud):** Selles pakis oli kaks haru kahe agendiga igaühes ja kuus kasutaja nime siduvat makrot (with-val, with-two, with-len, with-first, with-sum, with-rev); mõlema haru spets nõudis otse, et väline samanimeline muutuja ei muutu ja kaks kutset samas avaldises on sõltumatud, kontrollharu ei saanud keeldu ega asendust, asendusharu sai lisaks setv keelu koos põhjusega ja täpse let kuju. Tulemus: hidden_files/lisp-uuring/setv-let-pakk78/tulemus.txt

## 2. Kaks haru käivitatuna (käivitatud)

- **Fact (käivitatud):** Kontrollharu mõlemad agendid sidusid kasutaja nime fn kujul, kuus fn laiendust ja null let laiendust kummalgi, ning läbisid üld-, sama-avalduse, välise muutuja ja pesastatud testid kõik 6/6 igas kategoorias. Tulemus: hidden_files/lisp-uuring/setv-let-pakk78/tulemus.txt
- **Fact (käivitatud):** Asendusharu mõlemad agendid kasutasid let kuju kõigis kuues makros ja läbisid samad kategooriad kõik 6/6, lisaks üksiku hindamise ja mitme kehavormi testid mõlemas harus. Tulemus: hidden_files/lisp-uuring/setv-let-pakk78/tulemus.txt
- **Fact (käivitatud):** Autori kirjutatud setv kuju kanarina läbis üldtestid 6/6, aga kukkus sama-avalduse, välise muutuja ja pesastatud testides kõik 0/6, seega testid on setv lekke suhtes tundlikud ja kontrollharu läbimine ei ole testi nõrkus. Tulemus: hidden_files/lisp-uuring/setv-let-pakk78/tulemus-kanari.txt
- **Fact (käivitatud):** Fn ja let eristuskatsetes andsid mõlemad sulundi pärast kutset 10, kehas setv-ga muudetud nime 11 ja nime kasutamise sisemises funktsioonis 11, aga kehas olev return andis fn korral 99 ja let korral 11 ning tsüklis olev break andis fn korral SyntaxError ja let korral õige [0, 1]. Tulemus: hidden_files/lisp-uuring/setv-let-pakk78/tulemus-eristus.txt
- **Fact (mõõdetud):** Kindlusmärged: sure 23/23 läbis ja unsure 1/1 läbis; koond pakkidest 55 kuni 78 on sure 234/294 ja unsure 54/78. Tulemus: hidden_files/lisp-uuring/setv-let-pakk78/tulemus.txt

## 3. Mida see tähendab (julgemalt ja vaiksemalt)

- **Logic-deduction:** Setv sidumine ei ole selles katses vaikemuster, kui spets ütleb semantika nõude välja; pakis 77 tekkis setv viga spetsi juures, mis seda nõuet otse ei öelnud, seega klass on nõude puudumise klass, mitte keelu puudumise klass.
- **Logic-deduction:** Keelu ja asenduse mõju ei ole siin läbimises mõõdetav, sest mõlemad harud läbisid kõik; mõõdetav erinevus on tee valik, kontroll valis fn ja asendus valis let, ning teed erinevad return ja break semantikas, mida üldtestid ei näidanud.
- **Logic-deduction:** Fn-sidumine on kolmas õige tee setv ja let kõrval üldtestide mõttes, aga see muudab keha funktsiooni kehaks, seega keha ei ole enam ümbritseva koodi osa ja juhtimisvoog katkeb vaikselt return korral.
- **Theory (julgemalt):** Agentruumi spetsi reegel täpsustub: enne keelu lisamist tuleb semantika nõue spetsi kirjutada, sest nõue üksi marsruutis mõlemad kontrollagendid õigele teele; keeld koos asendusega on vajalik seal, kus nõue ei marsruudi, nagu palja gensymi korral pakis 77.
- **Theory (julgemalt):** Let kuju väärtus ei ole ainult lekke vältimine, vaid keha säilitamine ümbritseva koodi osana; makro, mille keha võib sisaldada return või break, peab siduma let kujul, mitte fn kujul, ja see nõue kuulub spetsi, kui keha on kasutaja kood.

## 4. Vastuväited ja piirid (ausalt)

- **Logic-deduction:** Neli agenti samast mudeliperest on osaliselt üks mõõtmine ja agendid pärisid selle runi konteksti koos paki 77 setv leiuga, seega kontrollharu ei olnud täiesti puhas; sellegipoolest ei valinud kontroll let kuju, vaid fn kuju, mis ei olnud pakis 77 nimetatud tee.
- **Logic-deduction:** Spetsi nõue oli tugev ja otsene, seega katse ei mõõda, mida agendid teevad nõudeta spetsi juures; pakk 77 on selle kohta ainus mõõtmine ja seal tekkis setv viga ühel agendil kuuest.
- **Theory (julgemalt):** Teise mudeliperega võiks kontrollharu valida setv ka nõude juures, sest fn-sidumine võib olla ühe perekonna treeningandmete muster; edu määr teise mudeliperega jääb tõestamata.

## 5. Marguse nurk

- **Logic-deduction:** Agentruumi reegli järjekord selle katse järgi: esmalt semantika nõue spetsi, siis mõõda kontrollharu, ja alles siis lisa keeld koos asenduskujuga, kui kontroll kukub; keeld ilma mõõdetud vaikemustrita on pakkides 72 ja 73 juba kaks korda tühjaks osutunud.
- **Likely:** Marguse otsusepakett ei muutu selle pakiga; värav, aste, R1 kuni R5, kattekiht, vormi pakkumine, võti, tokenizer, Babashka ja paigaldused ootavad ikka ühe paketina.
- **Theory (julgemalt):** Järgmine mõõtmine ilma otsuseta võiks olla nõudeta spetsi kontroll: sama kuus makrot ilma välise muutuja ja sõltumatuse nõudeta, et mõõta, kas setv tekib siis uuesti, ja kas return nõue spetsis marsruudib fn teelt let teele.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 78 kaart setv ja let sidumise klassi kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks nõudeta spetsi kontroll ja return nõude marsruutimine.
- Tõestamata jäi: edu määr teise mudeliperega, nõudeta spetsi vaikemuster ja Marguse otsusepakett.
