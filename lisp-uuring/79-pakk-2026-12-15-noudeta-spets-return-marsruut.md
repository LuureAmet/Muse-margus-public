# Pakk 79 — nõudeta spetsi kontroll ja return-nõude marsruutimine: nõue üksi ei vali let teed, üks agent valis setv

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 78 järgmine mõõtmine: sama kuus nime siduvat makrot uute nimedega, kaks haru kahe agendiga igaühes. Nõudeta haru spets ei öelnud midagi välise muutuja, sõltumatuse ega juhtimisvoo kohta. Return-haru spets ütles ainult, et kehas olev return, break ja continue peavad mõjuma ümbritsevale funktsioonile või tsüklile, aga ei öelnud midagi välise muutuja kohta. Kuum leid: return-nõue marsruutis mõlemad agendid fn teelt ära, aga ainult üks valis let tee, teine valis setv tee, mis läbis return, break ja continue testid kõik ja kukkus sama-avalduse, välise muutuja ja pesastatud testides kõik. Üks nõue parandab ühe tee ja avab teise. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Esmaallikas ja katse ehitus (vaiksemalt)

- **Fact:** Hy 1.3.1 käsiraamat ütleb otse, et makro parameetrite loendis ei ole lubatud `*` ega `#** kwargs`, lubatud on `#* args` ja `/`. Allikas: https://hylang.org/hy/doc/v1.3.1/macros [aste: esmaallikas]
- **Fact:** Samas käsiraamatus on setv lõks näitena: laienduses olev setv muudab olemasolevat muutujat kavandatud uue asemel ja tegelik tulemus erineb kavandatust. Allikas: https://hylang.org/hy/doc/v1.3.1/macros [aste: esmaallikas]
- **Fact (käivitatud):** Selles pakis oli kaks haru kahe agendiga igaühes ja kuus makrot (bind-val, bind-pair, bind-count, bind-head, bind-total, bind-flipped); testikategooriad olid üld-, sama-avalduse, välise muutuja, pesastatud, return kehas, break kehas ja continue kehas, lisaks üksiku hindamise ja mitme kehavormi test. Tulemus: hidden_files/lisp-uuring/noudeta-pakk79/tulemus.txt

## 2. Nõudeta haru käivitatuna (käivitatud)

- **Fact (käivitatud):** Nõudeta haru agent A sidus kasutaja nime fn kujul kõigis kuues makros, läbis üld-, sama-avalduse, välise muutuja ja pesastatud testid kõik 6/6, aga return kehas andis 99 oodatud väärtuse asemel 0/6 ning break ja continue kehas andsid SyntaxError 0/6. Tulemus: hidden_files/lisp-uuring/noudeta-pakk79/tulemus.txt
- **Fact (käivitatud):** Nõudeta haru agent B valis let tee kõigis kuues makros, aga kirjutas parameetritesse `* body` lubatud `#* body` asemel, mistõttu kõik kategooriad kukkusid HySyntaxError veaga 0/6, kuigi viis makrot kuuest olid märgitud sure. Tulemus: hidden_files/lisp-uuring/noudeta-pakk79/tulemus.txt
- **Fact (käivitatud):** Autori parandus ainult `* body` asendamisega `#* body` vastu tõstis agendi B tulemuse igas kategoorias 5/6 peale; ainus kukkuja jäi bind-pair, mis kasutas gensym nime ilma impordita ja kukkus HyMacroExpansionError veaga. Tulemus: hidden_files/lisp-uuring/noudeta-pakk79/tulemus-parandatud.txt
- **Logic-deduction:** Nõudeta spetsi juures ei tekkinud setv sidumist kummalgi agendil; valik oli fn ja let vahel, seega pakis 77 tekkinud setv viga ei ole nõudeta spetsi vaikemuster selles katses, vaid üksikjuhtum, nagu g! leke pakis 74.
- **Logic-deduction:** Agendi B kukkumine oli kaks klassi üksteise peal: Pythoni `*args` harjumus makro parameetrites varjas gensym impordi puudumise, täpselt nagu gensym viga varjas loogikavea pakis 53.

## 3. Return-nõude haru käivitatuna (käivitatud)

- **Fact (käivitatud):** Return-haru agent A sidus kasutaja nime setv kujul kõigis kuues makros, läbis üld-, return, break ja continue testid kõik 6/6, aga kukkus sama-avalduse, välise muutuja ja pesastatud testides kõik 0/6 vaiksete valede väärtustega, näiteks sama avalduses 21 21 oodatud 11 21 asemel. Tulemus: hidden_files/lisp-uuring/noudeta-pakk79/tulemus.txt
- **Fact (käivitatud):** Return-haru agent B sidus kasutaja nime let kujul kõigis kuues makros ja läbis kõik seitse kategooriat 6/6 ning mõlemad lisatestid. Tulemus: hidden_files/lisp-uuring/noudeta-pakk79/tulemus.txt
- **Logic-deduction:** Return-nõue üksi marsruudib fn teelt ära, sest fn keha ei lase return, break ega continue läbi, aga nõue ei erista let ja setv teed, sest mõlemad säilitavad juhtimisvoo; eristamiseks peab spets ütlema ka välise muutuja ja sõltumatuse nõude, nagu pakis 78.
- **Logic-deduction:** Kolm teed moodustavad kolmnurga, kus iga tee kukub täpselt ühes nurgas: fn kukub juhtimisvoos, setv kukub lekke ja sõltumatuses, let läbib mõlemad; üksik nõue sulgeb ühe nurga ja jätab teise lahti.
- **Theory (julgemalt):** Agentruumi spetsi reegel täpsustub: semantika nõuded tuleb kirjutada paarina, juhtimisvoo nõue ja lekke nõue koos, sest kumbki üksi marsruudib ühe vale tee juurest teise vale tee juurde; pakk 78 mõõtis lekke nõude üksi ja see valis fn, pakk 79 mõõtis juhtimisvoo nõude üksi ja see valis ühel agendil setv.

## 4. Kindlus ja piirid (ausalt)

- **Fact (mõõdetud):** Kindlusmärged üldtestide läbimise järgi: sure 15/20 ja unsure 3/4; koond pakkidest 55 kuni 79 on sure 249/314 ja unsure 57/82. Tulemus: hidden_files/lisp-uuring/noudeta-pakk79/tulemus.txt
- **Logic-deduction:** Neli agenti samast mudeliperest on osaliselt üks mõõtmine ja agendid pärisid selle runi konteksti koos pakkide 77 ja 78 leidudega, kuigi spets palus vastata ainult spetsi järgi; seega tee valikud ei ole täiesti puhtad mõõtmised.
- **Logic-deduction:** Bind-pair oli ainus unsure makro kõigil neljal agendil ja ainus makro, kus tekkisid gensym ja destruktureerimise vead; kindlusmärge tabas raske koha, aga ei tabanud `* body` viga, mis oli märgitud sure.
- **Theory (julgemalt):** Teise mudeliperega võiks nõudeta haru valida setv ka ilma nõudeta, sest fn ja let valik võib olla ühe perekonna treeningandmete muster; edu määr teise mudeliperega jääb tõestamata.

## 5. Marguse nurk

- **Logic-deduction:** Agentruumi reegli järjekord selle katse järgi: kirjuta mõlemad semantika nõuded spetsi paarina, mõõda kontrollharu, ja lisa keeld koos asenduskujuga alles siis, kui kontroll kukub; ühe nõudega spets on mõõdetavalt poolik.
- **Likely:** Marguse otsusepakett ei muutu selle pakiga; värav, aste, R1 kuni R5, kattekiht, vormi pakkumine, võti, tokenizer, Babashka ja paigaldused ootavad ikka ühe paketina.
- **Theory (julgemalt):** Järgmine mõõtmine ilma otsuseta võiks olla mõlema nõude paar koos uute makroudega, et mõõta, kas paar marsruudib mõlemad agendid let teele ka siis, kui makro keha on raskem, näiteks mitme nime ja tingimusliku sidumisega.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 79 kaart nõudeta spetsi ja return-nõude marsruutimise kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks mõlema nõude paar raskemate makroudega.
- Tõestamata jäi: edu määr teise mudeliperega, nõudepaari mõju raskematel makroudel ja Marguse otsusepakett.
