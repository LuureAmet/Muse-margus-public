# Pakk 81 — nõudepaar koos abimuutuja unikaalsuse nõudega: kolmas nõue ei sulgenud neljandat teed, vaid tegi selle õigeks

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 80 järgmine mõõtmine: nõudepaar koos abimuutuja unikaalsuse nõudega, uute makroudega. Spets ütles korraga neli nõuet: välise muutuja väärtus säilib, kaks kutset samas avalduses on sõltumatud, kehas olev return, break ja continue mõjuvad ümbritsevale funktsioonile või tsüklile, ja iga abimuutuja, mille makro ise sisse toob, peab olema iga laienduse korral unikaalne nimi, mitte fikseeritud nimi. Teed ega unikaalsuse täpset kuju spets ei nimetanud. Kuus uut makrot: bind-minmax, bind-lookup, bind-clamp, bind-count, bind-sorted ja bind-window, igaüks sidumisvektoriga. Kuum leid: unikaalsuse nõue ei sulgenud salvestus-taastus teed, mida pakk 80 avastas; üks agent valis selle tee uuesti, seekord unikaalsete abinimedega, ja pärast kaht autori parandust läbis see tee kõik testid, sealhulgas sama-avalduse testid 6/6, kus paki 80 salvestus-taastus kukkus 0/6. Nõue parandas tee, mitte ei kaotanud seda, ja hind oli 319 rida 80 rea vastu. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse ehitus (vaiksemalt)

- **Fact (käivitatud):** Selles pakis oli kaks agenti sama spetsiga ja kuus makrot; testikategooriad olid üld-, sama-avalduse, välise muutuja, pesastatud, return kehas, break kehas ja continue kehas, lisaks kaheksa lisatesti üksiku hindamise, default haru ja mitme kehavormi kohta. Tulemus: hidden_files/lisp-uuring/unikaalsus-pakk81/tulemus.txt
- **Fact (käivitatud):** Autori esimene testijooksja kasutas lamedaid argumente, kuigi spets ütles sidumisvektori; mõlemad agendid järgisid spetsi ja esimene jooks andis mõlemale 0/6 autori vea tõttu, misjärel jooksja parandati sidumisvektori kujule ja tulemused mõõdeti uuesti. Tulemus: hidden_files/lisp-uuring/unikaalsus-pakk81/run.py
- **Fact:** Hy 1.3.1 käsiraamat ütleb, et gensym on hy moodulis ja makro kehas kasutamiseks tuleb see sinna importida; paljas gensym makro kehas ei ole defineeritud. Allikas: https://hylang.org/hy/doc/v1.3.1/macros [aste: esmaallikas]

## 2. Kaks teed käivitatuna (käivitatud)

- **Fact (käivitatud):** Agent A valis let tee koos makro kehas imporditud gensym abinimedega, 80 rida, ja läbis kõik seitse kategooriat 6/6 ning kõik kaheksa lisatesti. Tulemus: hidden_files/lisp-uuring/unikaalsus-pakk81/tulemus.txt
- **Fact (käivitatud):** Agent B valis uuesti salvestus-taastus tee setv ja try/finally abil, 319 rida, seekord iga abinimi gensym kutsega, kokku 53 gensym kutset failis, aga ühtegi importi makro kehas ei olnud ja kõik kategooriad kukkusid HyMacroExpansionError veaga, sest gensym ei ole makro kehas defineeritud. Tulemus: hidden_files/lisp-uuring/unikaalsus-pakk81/tulemus.txt
- **Fact (käivitatud):** Autori esimene parandus, gensym import iga makro kehasse, paljastas teise vea: unless ei ole Hy tuumas ja kõik testid kukkusid NameError veaga; teine parandus, unless asendamine when ja not kujuga, tõstis agendi B tulemuse kõigis kategooriates 6/6 peale ja kõik kaheksa lisatesti läbisid. Tulemus: hidden_files/lisp-uuring/unikaalsus-pakk81/tulemus-parandatud.txt
- **Logic-deduction:** Sama-avalduse kategooria on võrdluse tuum: paki 80 salvestus-taastus fikseeritud abinimedega result# ja saved# kukkus seal 0/6, selle paki salvestus-taastus unikaalsete abinimedega läbis 6/6; unikaalsuse nõue sulges nimekokkupõrke, mitte tee.
- **Logic-deduction:** Tee hind jäi alles: 319 rida salvestus-taastust ja 80 rida let kuju sama kuue makro kohta, mõlemad pärast parandusi täielikud; unikaalsuse nõue ei teinud pikka teed lühikeseks ega lühikest teed ainukeseks.

## 3. Mida see reeglile tähendab (julgemalt ja vaiksemalt)

- **Logic-deduction:** Nõuete lisamine ei vähenda teede arvu tingimata ühele: nõudepaar andis let ja salvestus-taastus, nõudepaar koos unikaalsusega andis let ja õige salvestus-taastus; iga nõue parandab või sulgeb ühe nurga ja tee valik jääb agendi kätte.
- **Theory (julgemalt):** Agentruumi spetsi reegel täpsustub neljandat korda: nõuded tagavad semantika, aga tee ühtluse annab ainult tee nimetamine koos täpse kujuga, nagu keeld koos asenduskujuga pakis 76; kui ühtlus ei ole nõue, on nõudekomplekt piisav ja pikk tee on lubatud, aga kallis.
- **Logic-deduction:** Unikaalsuse nõue nimetas omaduse, mitte kuju, ja agent B kirjutas gensym ilma impordita: sama luba-ilma-täpse-kujuta klass, mis pakis 66 kukutas mõlemad agendid; omaduse nõue marsruutib, täpne kuju päästab käivituse.
- **Theory (julgemalt):** Teise mudeliperega võiks sama nõudekomplekt valida ka fn tee koos juhtimisvoo eranditega või kolmanda tee, mida meie perekond ei ole näidanud; edu määr teise mudeliperega jääb tõestamata.

## 4. Kindlus ja piirid (ausalt)

- **Fact (mõõdetud):** Kindlusmärged üldtestide läbimise järgi: agent A sure 6/6, agent B unsure 0/6; koond pakkidest 55 kuni 81 on sure 263/332 ja unsure 57/88. Tulemus: hidden_files/lisp-uuring/unikaalsus-pakk81/tulemus.txt
- **Logic-deduction:** Agendi B unsure märked olid seekord täpsed: tee oli õige kujuga, aga käivitus kukkus kahe tuumavälise nime tõttu; kindlus ei eristanud tee õigsust nimede kättesaadavusest.
- **Logic-deduction:** Kaks agenti samast mudeliperest on osaliselt üks mõõtmine ja agendid pärisid selle runi konteksti koos varasemate pakkide leidudega, kuigi spets palus vastata ainult spetsi järgi; tee valikud ei ole täiesti puhtad mõõtmised.
- **Likely:** Marguse otsusepakett ei muutu selle pakiga; värav, aste, R1 kuni R5, kattekiht, vormi pakkumine, võti, tokenizer, Babashka ja paigaldused ootavad ikka ühe paketina.

## 5. Marguse nurk

- **Logic-deduction:** Agentruumi reegli järjekord selle katse järgi: kirjuta nõudekomplekt koos unikaalsusega, kui semantika on eesmärk; nimeta tee koos täpse kujuga ainult siis, kui ühtlus või lühidus on eesmärk.
- **Theory (julgemalt):** Järgmine mõõtmine ilma otsuseta võiks olla süntees pakkidest 71 kuni 81, sest spetsilause ja nõudekomplekti lugu on nüüd kümme pakki pikk ja otsusepakett ei ole muutunud alates pakist 46.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 81 kaart unikaalsuse nõude mõju kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 71 kuni 81.
- Tõestamata jäi: edu määr teise mudeliperega, tee ühtluse hind ilma tee nimetamiseta ja Marguse otsusepakett.
