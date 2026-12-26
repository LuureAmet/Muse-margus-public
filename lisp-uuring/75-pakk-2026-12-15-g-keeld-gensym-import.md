# Pakk 75 — g! ja with-gensyms keelu katse: leke ei kordunud, asemele tuli gensym ilma impordita

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 74 pakutud katse hügieeni alamregistris. Kuum leid: g! ja with-gensyms leke ei kordunud üheski neljas agendis, ka kontrollharus; domineeriv viga oli hoopis (gensym) ilma impordita kolmel agendil neljast, mis kukkus valjult NameError veaga. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse ehitus (vaiksemalt)

- **Fact:** Hy käsiraamat näitab gensymi kujul hy.gensym ja ütleb, et tavaliselt kutsutakse hy.gensym ilma argumendita ajutise muutuja kokkupõrgete vältimiseks. Allikas: https://hylang.org/hy/doc/v0.28.0/api [aste: esmaallikas]
- **Fact:** Pakis 56 mõõdeti käivitatuna, et gensym import peab olema makro kehas ja faili alguse import ei ole vormhaaval hindamisel nähtav. Allikas: pakk 56
- **Fact:** Pakis 74 lekkis g! nimi ühes kontrollagendis ja with-gensyms teises, sihitud test andis [1] oodatud 100 asemel. Allikas: pakk 74

## 2. Kaks haru, neli agenti, kuus hügieenimakrot (käivitatud)

- **Fact (käivitatud):** Kontrollharu kaks agenti said kuus makrot (swap2, or2, repeat-n, awhen, with-default, collect) ilma keeluta ja keelu haru kaks agenti sama ülesande koos g!, with-gensyms, defmacro! ja def-gensyms keeluga koos põhjuse, aga ilma asenduskujuta. Tulemus: hidden_files/lisp-uuring/g-keeld-pakk75/tulemus.txt
- **Fact (mõõdetud):** Keelatud vormide esinemine oli null kõigis neljas failis, ka kontrollharus: g! nimesid 0, with-gensyms 0, defmacro! 0. Tulemus: hidden_files/lisp-uuring/g-keeld-pakk75/tulemus.txt
- **Fact (käivitatud):** Üldtestid läbis kontrollharu 3/12 ja keelu haru 8/12; ainus täielikult läbinud agent oli keelu haru agent A uuid ja hy.models.Symbol unikaalse nimega, 6/6 üldtesti ja 3/3 sihitud testi. Tulemus: hidden_files/lisp-uuring/g-keeld-pakk75/tulemus.txt
- **Fact (käivitatud):** Kolm agenti neljast kirjutasid (gensym) ilma impordita ja iga selline makro kukkus HyMacroExpansionError ja NameError veaga gensym is not defined; see tabas mõlemat kontrollagenti ja üht keelu agenti. Tulemus: hidden_files/lisp-uuring/g-keeld-pakk75/tulemus.txt
- **Fact (mõõdetud):** Kindlusmärged: sure 9/21 läbis, unsure 3/3 läbis; koond pakkidest 55 kuni 75 on sure 181/229 ja unsure 45/59. Tulemus: hidden_files/lisp-uuring/g-keeld-pakk75/tulemus.txt

## 3. Mida see tähendab (julgemalt ja vaiksemalt)

- **Logic-deduction:** g! lekke vaikemuster ei ole tõestatud: pakis 74 lekkis see ühes agendis, siin nullis neljast samas alamregistris, seega üks leke oli üksikjuhtum, mitte klassi omadus, sama järeldus nagu unless klassil pakis 74.
- **Logic-deduction:** Keeluosa mõju ei ole ka siin mõõdetav, sest kontrollharu ei teinud keelatud viga; viies järjestikune katse pakkides 69 kuni 75 näitab sama mustrit.
- **Theory (julgemalt):** Keeluosa tekst, mis nimetas Hyrule ja ütles, et g! on fikseeritud sümbol, võis üht keelu agenti lükata uuid lahenduse poole, aga teine keelu agent kirjutas ikka impordita gensymi, seega keeld ei õpeta asendust.
- **Logic-deduction:** Hügieeni alamregistri tegelik vaikemuster selles mudelis on gensym nimi ilma impordita: see kordus kolmel agendil neljast ja mõlemas harus, erinevalt g! lekke ühest juhtumist.
- **Theory (julgemalt):** Spetsilause vajab lubaosa täpse kujuga, nagu pakkides 60 ja 66 mõõdeti: makro kehas (import hy [gensym]) või hy.gensym kuju, mitte ainult keeldude loetelu.

## 4. Vastuväited ja piirid (ausalt)

- **Logic-deduction:** Neli agenti samast mudeliperest on osaliselt üks mõõtmine ja ülesanne ei andnud hügieeni juhist, seega katse mõõdab vaikemustrit, mitte spetsilause järgimist.
- **Logic-deduction:** Keelu haru parem tulemus 8/12 vastu 3/12 tuleb ühest uuid agendist, mitte keelust endast; ilma temata oleksid harud võrdsed.
- **Theory (julgemalt):** Vaikse vea klass g! jääb ohtlikumaks kui vali gensym NameError, sest vali viga peatab töö, aga siin mõõdetuna on vali viga sagedasem ja vaikne viga haruldane.

## 5. Marguse nurk

- **Logic-deduction:** Agentruumi reeglite jaoks: keeluosa üksi ei paranda midagi, kui asenduskuju ei ole täpselt antud; reegel peab sisaldama lubatud täpset kuju koos impordiga.
- **Likely:** Marguse otsusepakett ei muutu selle pakiga; värav, aste, R1 kuni R5, kattekiht, vormi pakkumine, võti, tokenizer, Babashka ja paigaldused ootavad ikka ühe paketina.
- **Theory (julgemalt):** Järgmine mõõtmine peaks võrdlema ainult keeldu ja keeldu koos täpse asenduskujuga samas hügieeniülesandes, sest siin oli keeld ilma asenduseta ja gensym viga jäi alles.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 75 kaart g! keelu katse ja gensym impordi lekke kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks keeld koos täpse asenduskujuga versus keeld üksi hügieeniülesandes.
- Tõestamata jäi: keeluosa mõju üheski klassis kontrollharuga samas katses, g! lekke sagedus suuremas valimis ja edu määr teise mudeliperega.
