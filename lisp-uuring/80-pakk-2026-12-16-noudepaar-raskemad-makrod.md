# Pakk 80 — nõudepaar raskematel makroudel: paar marsruutis mõlemad fn teelt ära, aga avas neljanda tee, salvestus-taastus

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 79 järgmine mõõtmine: mõlema semantika nõude paar koos, raskemate makroudega. Spets ütles korraga kolm nõuet: välise muutuja väärtus säilib, kaks kutset samas avalduses on sõltumatud, kehas olev return, break ja continue mõjuvad ümbritsevale funktsioonile või tsüklile. Teed spets ei nimetanud. Kuus makrot olid raskemad kui pakis 79: bind-two (kaks nime, teine võib viidata esimesele), bind-if (tingimuslik sidumine, valimata haru ei hinnata), bind-swap (vahetus, mõlemad pooled üks kord), bind-acc, bind-maybe (None korral 0, üks hindamine) ja bind-shadow (val võib viidata sama nimega välisele muutujale). Kuum leid: nõudepaar töötas marsruutimisel, fn teed ei valinud kumbki agent, aga üks agent leiutas neljanda tee, salvestus-taastus setv ja try/finally abil, mis läbis välise muutuja, pesastatud, break ja continue testid kõik, aga kukkus sama-avalduse testides kõik 0/6 vaiksete valede väärtustega, sest abimuutujate nimed result# ja saved# on kõigil laiendustel samad. Nõue sulgeb tee, mitte nimekokkupõrget. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse ehitus (vaiksemalt)

- **Fact (käivitatud):** Selles pakis oli kaks agenti sama spetsiga ja kuus makrot; testikategooriad olid üld-, sama-avalduse, välise muutuja, pesastatud, return kehas, break kehas ja continue kehas, lisaks üksiku hindamise, valimata haru ja mitme kehavormi testid. Tulemus: hidden_files/lisp-uuring/noudepaar-pakk80/tulemus.txt
- **Fact:** Hy 1.3.1 käsiraamat ütleb, et gensym on hy moodulis ja makro kehas kasutamiseks tuleb see sinna importida; paljas gensym makro kehas ei ole defineeritud. Allikas: https://hylang.org/hy/doc/v1.3.1/macros [aste: esmaallikas]
- **Fact (käivitatud):** Agendi A fail oli 172 rida ja agendi B fail 27 rida sama kuue makro kohta; mõlemad märkisid kõik kuus makrot sure. Tulemus: hidden_files/lisp-uuring/noudepaar-pakk80/tulemus.txt

## 2. Kaks teed käivitatuna (käivitatud)

- **Fact (käivitatud):** Agent B sidus kasutaja nime let kujul kõigis kuues makros; neli makrot läbisid kõik seitse kategooriat ja lisatestid, aga bind-swap ja bind-maybe kasutasid paljast gensym nime ilma impordita ja kukkusid HyMacroExpansionError veaga igas kategoorias, mistõttu iga kategooria tulemus oli 4/6. Tulemus: hidden_files/lisp-uuring/noudepaar-pakk80/tulemus.txt
- **Fact (käivitatud):** Autori parandus ainult gensym impordi lisamisega kahe makro kehasse tõstis agendi B tulemuse kõigis kategooriates 6/6 peale ja kõik neli lisatesti läbisid. Tulemus: hidden_files/lisp-uuring/noudepaar-pakk80/tulemus-parandatud.txt
- **Fact (käivitatud):** Agent A valis neljanda tee: setv koos vana väärtuse salvestamise ja try/finally taastamisega; ta läbis välise muutuja, pesastatud, break ja continue testid kõik 6/6, return testid 5/6 ja kõik neli lisatesti. Tulemus: hidden_files/lisp-uuring/noudepaar-pakk80/tulemus.txt
- **Fact (käivitatud):** Agent A kukkus sama-avalduse testides kõik 0/6 vaiksete valede väärtustega, näiteks bind-acc andis 20 20 oodatud 2 20 asemel ja bind-shadow 11 11 oodatud 2 11 asemel; ka üldtesti kaks makrot, kus ühes avalduses oli kaks kutset, andsid teise kutse väärtuse kaks korda, bind-if 9 9 ja bind-maybe 7 7. Tulemus: hidden_files/lisp-uuring/noudepaar-pakk80/tulemus.txt
- **Fact (käivitatud):** Agendi A ainus return kukkumine oli bind-shadow funktsiooni sees: UnboundLocalError, sest setv teeb nime funktsiooni lokaalseks ja välise väärtuse lugemine enne omistamist kukub. Tulemus: hidden_files/lisp-uuring/noudepaar-pakk80/tulemus.txt
- **Logic-deduction:** Salvestus-taastus tee täidab nõude sõnastuse välise muutuja ja juhtimisvoo kohta, aga selle abimuutujad result# ja saved# on fikseeritud nimed, seega kaks kutset samas avalduses jagavad abimuutujat ja esimese kutse tulemus kirjutatakse üle; see on pakkide 57 ja 59 fikseeritud nime klass, nüüd nõudepaari spetsi all.
- **Logic-deduction:** Nõudepaar marsruutis mõlemad agendid fn teelt ära ja puhtalt setv teelt ära, võrreldes pakiga 79, kus üksik return-nõue valis ühel agendil setv; paar toimis, aga ei sundinud let teed, sest salvestus-taastus on neljas tee, mida kolmnurga mudel pakis 79 ei sisaldanud.

## 3. Mida see reeglile tähendab (julgemalt ja vaiksemalt)

- **Logic-deduction:** Tee loend kasvab nõuete lisamisel: nõudeta spets andis fn ja let, lekke nõue andis fn ja let, return-nõue andis setv ja let, nõudepaar andis let ja salvestus-taastus; iga nõue sulgeb ühe tee ja jätab või avab teise.
- **Theory (julgemalt):** Agentruumi spetsi reegel täpsustub kolmandat korda: nõudepaar on vajalik, aga mitte piisav; lisaks peab spets ütlema abimuutujate unikaalsuse nõude iga laienduse kohta, nagu pakk 57 sõnastas, või nimetama tee koos täpse kujuga, nagu keeld koos asenduskujuga pakis 76.
- **Logic-deduction:** Pikkus on signaal: 172 rida salvestus-taastust kukkus sama-avalduse nurgas, 27 rida let kuju läbis pärast impordiparandust kõik; lühike tee ei olnud selles katses nõrgem, vaid ainus täielik.
- **Theory (julgemalt):** Teise mudeliperega võiks nõudepaar valida ka fn tee koos return käsitlusega erandina, sest tee valik võib olla ühe perekonna treeningandmete muster; edu määr teise mudeliperega jääb tõestamata.

## 4. Kindlus ja piirid (ausalt)

- **Fact (mõõdetud):** Kindlusmärged üldtestide läbimise järgi: sure 8/12 ja unsure 0/0, sest mõlemad agendid märkisid kõik sure; koond pakkidest 55 kuni 80 on sure 257/326 ja unsure 57/82. Tulemus: hidden_files/lisp-uuring/noudepaar-pakk80/tulemus.txt
- **Logic-deduction:** Kaks agenti samast mudeliperest on osaliselt üks mõõtmine ja agendid pärisid selle runi konteksti koos varasemate pakkide leidudega, kuigi spets palus vastata ainult spetsi järgi; tee valikud ei ole täiesti puhtad mõõtmised.
- **Logic-deduction:** Gensym ilma impordita kordus nüüd let tee sees: viga ei ole tee valikus, vaid abinime kättesaadavuses makro kehas, sama klass mis pakkides 75 ja 77.
- **Likely:** Marguse otsusepakett ei muutu selle pakiga; värav, aste, R1 kuni R5, kattekiht, vormi pakkumine, võti, tokenizer, Babashka ja paigaldused ootavad ikka ühe paketina.

## 5. Marguse nurk

- **Logic-deduction:** Agentruumi reegli järjekord selle katse järgi: kirjuta nõudepaar ja abimuutuja unikaalsuse nõue spetsi, mõõda kontrollharu, ja lisa keeld koos asenduskujuga alles siis, kui kontroll kukub.
- **Theory (julgemalt):** Järgmine mõõtmine ilma otsuseta võiks olla nõudepaar koos unikaalsuse nõudega uute makroudega, et mõõta, kas kolmas nõue sulgeb ka salvestus-taastus tee nimekokkupõrke või avab viienda tee.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 80 kaart nõudepaari ja salvestus-taastus tee kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks nõudepaar koos unikaalsuse nõudega.
- Tõestamata jäi: edu määr teise mudeliperega, unikaalsuse nõude mõju ja Marguse otsusepakett.
