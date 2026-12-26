# Pakk 77 — keeld kontrollharuga samas katses ja raskem hügieen: kontroll 0/12, keeld 5/12, keeld koos asendusega 11/12

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 76 tõestamata osa: keelu mõju kontrollharuga samas katses ja asenduse kasu raskemas ülesandes. Kuum leid: kontrollharu mõlemad agendid kirjutasid palja (gensym) kutse ilma impordita ja kõik 12 makrot kukkusid, keelu haru tõusis 5/12 peale ja keeld koos täpse asenduskujuga 11/12 peale; asenduse kasu ei olnud selles katses enam ainult ühtlus, vaid läbimine ise. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Esmaallikad ja katse ehitus (vaiksemalt)

- **Fact:** Hy 1.3.1 käsiraamat näitab unikaalse ajutise nime kujul (setv g (hy.gensym)) ja ütleb, et defmacro! ja def-gensyms on Hyrule mugavusmakrod. Allikas: https://hylang.org/hy/doc/v1.3.1/macros [aste: esmaallikas]
- **Fact:** Clojure ametlik juhend ütleb, et sümboli lõpus olev trellimärk genereerib automaatselt uue sümboli ja see on kasulik makrodes, et makro üksikasjad kasutajaruumi ei lekiks. Allikas: https://www.clojure.org/guides/weird_characters [aste: esmaallikas]
- **Fact:** Pakis 76 puudus keeluta kontrollharu, seega keelu mõju ei olnud samas katses näidatud ja võrdlus oli pakkidevaheline. Allikas: pakk 76, tulemus hidden_files/lisp-uuring/keeld-asendus-pakk76/tulemus.txt
- **Fact (käivitatud):** Selles pakis oli kolm haru kahe agendiga igaühes ja kuus raskemat makrot mitme ajutise nimega (rotate3, accumulate, with-pair, max3, clamp-val, collect-idx); spets oli harudes sama, ainult kontrollharu ei saanud keeldu ega asendust, keelu haru sai keelu koos põhjusega ja asendusharu sai lisaks täpse kuju (import hy [gensym]) makro kehas. Tulemus: hidden_files/lisp-uuring/keeld-kontroll-pakk77/tulemus.txt

## 2. Kolm haru käivitatuna (käivitatud)

- **Fact (käivitatud):** Kontrollharu üldtestid olid 0/12: agent A kirjutas 16 ja agent B 14 paljast (gensym) kutset ilma impordita ning makrod kukkusid NameError veaga, agent A with-pair lisaks HySyntaxError veaga vale * body kuju tõttu. Tulemus: hidden_files/lisp-uuring/keeld-kontroll-pakk77/tulemus.txt
- **Fact (käivitatud):** Keelu haru üldtestid olid 5/12: agent A 4/6 ja agent B 1/6, kusjuures kumbki ei kirjutanud keelatud g!, with-gensyms ega defmacro! vorme. Tulemus: hidden_files/lisp-uuring/keeld-kontroll-pakk77/tulemus.txt
- **Fact (käivitatud):** Keeld koos täpse asenduskujuga andis üldtestides 11/12: agent A 5/6 ja agent B 6/6, sihitud testides mõlemad 6/6 ning pesastatud ja ühekordse hindamise lisatestides mõlemad 5/5. Tulemus: hidden_files/lisp-uuring/keeld-kontroll-pakk77/tulemus.txt
- **Fact (käivitatud):** Keelu haru agent A pani (import hy [gensym]) faili algusesse ja agent B defineeris uniq-sym abifunktsiooni faili algusesse, aga makro keha ei näinud kumbagi: rotate3 ja with-pair kukkusid gensym NameError veaga ning viis makrot uniq-sym NameError veaga, ka tervikfailina ja päris moodulina importides. Tulemus: hidden_files/lisp-uuring/keeld-kontroll-pakk77/tulemus-moodul2.txt
- **Fact (käivitatud):** Keelu haru agent A lahendas neli makrot ilma gensymita, funktsioonikutse ja lfor kuju abil, ja need läbisid üld-, sihitud ja lisatestid. Tulemus: hidden_files/lisp-uuring/keeld-kontroll-pakk77/tulemus.txt
- **Fact (käivitatud):** Asendusharu agent A ainus üldtesti viga oli vaikne: with-pair andis 3 oodatud 30 asemel, kui kaks with-pair kutset olid samas print avaldises, sest sidumine oli setv kujul, mitte let kujul; üksik kutse andis õige 30 ja agent B let kuju läbis kõik. Tulemus: hidden_files/lisp-uuring/keeld-kontroll-pakk77/tulemus.txt
- **Fact (mõõdetud):** Kindlusmärged üldtestide järgi: sure 14/24 läbis, unsure 2/12 läbis; koond pakkidest 55 kuni 77 on sure 211/271 ja unsure 53/77. Tulemus: hidden_files/lisp-uuring/keeld-kontroll-pakk77/tulemus.txt

## 3. Mida see tähendab (julgemalt ja vaiksemalt)

- **Logic-deduction:** Keelu mõju on nüüd samas katses mõõdetud ühe suunana: sama spets, samad ülesanded, kontroll 0/12 ja keeld 5/12, seega palja gensymi vaikemuster ei ole ainult pakkidevaheline mulje.
- **Logic-deduction:** Asenduse kasu muutus raskemas ülesandes läbimiseks: pakis 76 oli kasu ühtlus, siin 5/12 vastu 11/12, sest mitme ajutise nime korral leiutatud teed kukkusid makro keha nähtavuse reegli otsa.
- **Logic-deduction:** Uus täpne reegel on nähtavus makro kehas: faili alguse import ja faili alguse abifunktsioon ei ole makro kehas nähtavad, import peab olema makro keha sees, nagu pakis 56 mõõdeti ja siin kahe erineva leiutatud teega kordus.
- **Theory (julgemalt):** Clojure trellimärgi automaatne gensym on keele disain, mis teeb õige tee vaiketeeks; Hy manuaalne tee jätab õige kuju spetsi kanda ja agentruumis peab spets seda iga kord ütlema, kuni keel või teek vaiketeed muudab.
- **Theory (julgemalt):** Setv sidumise vaikne viga näitab järgmist klassi pärast gensymi: ajutine nimi võib olla unikaalne, aga kasutaja nime sidumine setv kujul lekib samas avaldises teise kutse peale, let kuju seda ei tee.

## 4. Vastuväited ja piirid (ausalt)

- **Logic-deduction:** Kuus agenti samast mudeliperest on osaliselt üks mõõtmine ja agendid pärisid selle runi konteksti, seega kontrollharu ei olnud täiesti puhas; sellegipoolest kirjutas kontrollharu palja gensymi mõlemal agendil, mis teeb vaikemustri tugevamaks, mitte nõrgemaks.
- **Logic-deduction:** Spets nimetas kasutaja tavalised nimed ette, seega sihitud testide läbimine ei tõesta, et agendid oleksid lõksu ise aimanud; katse mõõdab keelu ja asenduse mõju antud nõude juures.
- **Theory (julgemalt):** Teise mudeliperega võiks kontrollharu olla tugevam, sest paljas gensym on ühe perekonna treeningandmete vaikemuster; edu määr teise mudeliperega jääb tõestamata.

## 5. Marguse nurk

- **Logic-deduction:** Agentruumi reegli lõplik kuju selle katse järgi: keeld nimetab täpse vale kuju koos põhjusega, luba annab täpse asenduskuju makro keha sees ja sidumine käib let kujul, sest iga osa puudumine mõõdeti eraldi kukkumisena.
- **Likely:** Marguse otsusepakett ei muutu selle pakiga; värav, aste, R1 kuni R5, kattekiht, vormi pakkumine, võti, tokenizer, Babashka ja paigaldused ootavad ikka ühe paketina.
- **Theory (julgemalt):** Järgmine mõõtmine ilma otsuseta võiks olla setv ja let sidumise klass omaette: keeld ja asendus koos let nõudega vastu ilma let nõudeta, samas avaldises kahe kutse testiga.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 77 kaart keelu kontrollharu ja raskema hügieeni katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks setv ja let sidumise klass.
- Tõestamata jäi: edu määr teise mudeliperega, keelu ja asenduse mõju teistes murretes ning Marguse otsusepakett.
