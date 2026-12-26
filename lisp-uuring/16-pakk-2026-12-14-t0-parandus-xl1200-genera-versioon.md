# Pakk 16 — 11 T0 augu parandus märkustena, XL1200 esmaallikas, Genera versioon, Schevana litsents

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 14 soovitus (11 T0 auku) koos paki 13 (XL1200 repo, Genera versioonivastuolu) ja paki 15 (Schevana litsents) küsimustega. Vanu pakke ei muudetud: parandus on kattekiht (overlay) koodina, mitte ülekirjutus. Kood ja tulemus: hidden_files/lisp-uuring/t0-pakk16/ (overlay.py, tulemus.txt, tulemus.json). Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud.

## 1. T0 kattekiht: 11 auku, 10 kaetud, 1 jääb ausalt T0 (vaiksemalt)

- **Fact (mõõdetud):** Kattekiht kaardistab iga paki 14 nimekirja rea dispositsioonile ja kontrollib, et rida ikka sisaldab oodatud teksti: 11 rida, triiv puudub, jaotus source-added 2, source-added-corrected 1, pack-ref 2, run-artifact 3, self-referential 2, stays-T0 1. Tulemus: hidden_files/lisp-uuring/t0-pakk16/tulemus.txt
- **Fact (dokumenteeritud vaikus):** Ainus katmata rida on pakk 01 rida 37 (Hy provenance tõestus 2026-12-11, 18 testi): artefakti viidet selles kaustas ei ole, seega väide jääb T0 ja Likely-astmele, kuni artefakt leitakse ja lingitakse. Tulemus: hidden_files/lisp-uuring/t0-pakk16/tulemus.json
- **Logic-deduction:** Kattekiht on õige kuju Marguse reeglile "ära kirjuta vanu pakke üle": algtekst jääb, parandus elab eraldi kihis, triivikontroll ütleb, kui algtekst kunagi muutub. Sama muster nagu datom-pood pakis 8: ajalugu säilib, uus fakt lisandub peale.
- **Theory (julgemalt):** Kattekiht on väikseim võimalik ratifitseerimislogi päris kasutus: iga kirje ütleb, milline väide, mis dispositsioon, mis tõend. Kui Margus selle heaks kiidab, on see esimene logi, kus ratified-by ei ole simulatsioon.

## 2. Masterscope ja Programmer's Assistant: esmaallikas leitud (pakk 02b read 23 ja 25)

- **Fact:** Interlispi 1983. aasta käsiraamatu Masterscope peatükk ütleb, et Masterscope on interaktiivne programm kasutaja programmide analüüsimiseks ja ristviitamiseks, hoiab analüüside andmebaasi ja vastab päringutele nagu WHO CALLS ERROR; märkuses on kirjas, et Masterscope'i kavandas ja teostas L. M. Masinter. Allikas: https://xeroxparcarchive.computerhistory.org/eris/lispmanual/.ChapMasterscope.im!2.html
- **Fact:** Sama käsiraamatu Programmer's Assistant peatükk kirjeldab assistenti, kes mäletab kasutaja tegemisi, nii et käske saab korrata, muuta või tagasi võtta, koos nummerdatud sündmuste ja UNDO näidetega, kus SETQ ja REMPROP pööratakse tagasi. Allikas: https://xeroxparcarchive.computerhistory.org/eris/lispmanual/1983manual/.CHAPPA.PRESS!1.pdf
- **Fact:** Käsiraamatu kokkuvõte ütleb otse, et Programmer's Assistant hoiab sessiooni tegevusi ja igaüht saab uuesti mängida, tagasi võtta või muuta, ning Masterscope vastab küsimustele WHO CALLS ja WHO USES COEF FREELY. Allikas: https://dragonsweb.org/ftp/mirrors/bitsavers/pdf/xerox/interlisp/Interlisp_Reference_Manual_Oct_1983.pdf
- **Logic-deduction:** Pakk 02b väited olid sisult õiged, aga tõendita. Nüüd on neil esmaallikas: mitte blogi, vaid süsteemi enda käsiraamat Xerox PARC arhiivis. T0 auk ei tähendanud vale väidet; see tähendas, et keegi ei olnud allikat rea juurde pannud.

## 3. Symbolicsi arvud: tulud täpsed, 7000 on tsitaat, mitte müük (pakk 02b rida 42, parandus)

- **Fact:** MIT OCW juhtumiuuring annab Symbolicsi konsolideeritud toodetulud majandusaastatel 1986, 1987 ja 1988 täpselt 101,6, 82,1 ja 55,6 miljonit dollarit ning teenustulud 12,6, 21,6 ja 25,5 miljonit. Allikas: https://ocw.mit.edu/courses/6-933j-the-structure-of-engineering-revolutions-fall-2001/30eb0d06f5903c7a4256d397a92f6628_Symbolics.pdf
- **Fact (parandus, vastuolu vana sõnastusega):** Sama juhtumiuuring tsiteerib Harvey Newquisti (AI Trends 1988): paigaldatud baas maailmas oli umbes 7000 Lisp-masinat ja võimalik, et masinaid oli turul rohkem kui kogenud Lisp-häkereid. Pakk 02b kirjutas "müüs 7000 masinat"; õige on paigaldatud baas tsitaadina, mitte müüdud arv registrist. Allikas: https://ocw.mit.edu/courses/6-933j-the-structure-of-engineering-revolutions-fall-2001/30eb0d06f5903c7a4256d397a92f6628_Symbolics.pdf
- **Logic-deduction:** Parandus ei muuda järeldust, aga muudab selle kaalu: 7000 on ühe ajakirjaniku hinnang paigaldatud baasist, mitte tööstuse register. Paki 02b struktuurne argument (turg liiga väike tarkvara isemajandumiseks) seisab tulunumbrite peal, mis on nüüd esmaallikaga kaetud; 7000 on illustratsioon, mitte alus.

## 4. Ülejäänud augud: pack-ref, run-artefakt, eneseviide ja kaks kontrollija viga (vaiksemalt)

- **Fact (mõõdetud):** Pakk 06 rida 44 ja pakk 09 rida 24 on kokkuvõtted varasematest pakkidest ja viide on real olemas, aga kontrollija PACK_REF regex ei tunne mitmust "pakid": uue regexiga lisandub 13 pack-ref rida, mida vana ei püüdnud. Tulemus: hidden_files/lisp-uuring/t0-pakk16/tulemus.txt
- **Fact (mõõdetud):** Pakk 08 read 39 kuni 41 (regilaul, Hy keyword, Hy f-string) on run-artefaktiga kaetud: väljund ja kood on kaustas hidden_files/lisp-uuring/katsed-pakk8/ (tulemus.txt, katsed.hy), viide lihtsalt puudus rea pealt.
- **Fact (mõõdetud):** Pakk 09 rida 103 ja pakk 10 rida 77 on eneseviitelised protsessifaktid (Marguse reegli kordus; Babashka paigaldust ei tehtud): nende tõend ei ole välisallikas, vaid kava ja keskkond ise. Tulemus: hidden_files/lisp-uuring/t0-pakk16/tulemus.json
- **Fact (mõõdetud):** Run-markeri kitsendamine arvudes: vana marker (mõõdetud, audit, käivitatud, katse, eraldus, simuleer) märgib 48 Fact rida run-tõendiks ilma lingita, kitsas marker (ainult artefaktiviide real) 13 rida; 35 rida vahetaks kategooriat. Tulemus: hidden_files/lisp-uuring/t0-pakk16/tulemus.txt
- **Logic-deduction:** Kitsas marker üksi ei ole parandus: ta vahetab vale-run vea vale-T0 veaks, sest päris mõõtmised pakkides 10 ja 12 ütlevad "mõõdetud" ilma artefaktiviiteta real. Õige parandus on kirjutamisreegel väravas: run-väide peab kandma artefaktiviidet samal real, nagu link-väide kannab linki. Regex ei saa ausust asendada; ta saab ainult reegli jõustada.

## 5. XL1200 emulaator ja MiSTer core esmaallikast (pakk 13 küsimus)

- **Fact:** unya/xl1200-emu on MIT litsentsiga register-taseme C11 emulaator Symbolics XL1200 ja Ivory Rev 4/4A protsessori jaoks, mis buudib muutmata Genera 8.3 kas kaasasoleva puhta ruumi avatud Boot PROM-i või kasutaja enda FEP PROM-i dumpide pealt. Allikas: https://github.com/unya/xl1200-emu
- **Fact:** Repo ütleb otse, et ühtegi Symbolicsi binaari, ROM-i, ketta- ega CD-kujutist ega käsiraamatut repos ei ole; kasutaja toob oma Genera 8.3 distributsiooni CD või FEPFS ketta, ja see peab olema Genera, mitte OpenGenera. Allikas: https://github.com/unya/xl1200-emu
- **Fact:** Jacob Jewelli Symbolics XL1200 MiSTer FPGA core on GPL-2.0 litsentsiga, on nüüd ametlik MiSTer core ja kolis MiSTer-devel organisatsiooni alla; core buudib SCSI ketta kujutiselt ja jooksutab Genera 8.3 koos rakendustega nagu Zmacs, Document Examiner ja CLIM. Allikas: https://github.com/jakesjews/Symbolics-XL1200_MiSTer
- **Fact:** Register kirjutas 6. detsembril 2026, et XL1200 emulaator on Paweł Laseki töö, MiSTer core ehitati Claude'iga ja emulaatori lehel on tempel, et kood on AI kirjutatud. Allikas: https://www.theregister.com/os-platforms/2026/12/06/lisp-machines-refuse-to-stay-consigned-to-the-parentheses-of-history/5314377
- **Logic-deduction:** Litsentsipilt on nüüd puhas ja kahekihiline: emulaatorid on avatud (MIT ja GPL-2.0), Genera ise ei ole; uks on avatud, aga tuba kuulub ikka Symbolics Technologiesile ja kasutaja peab meedia ise tooma. See on täpselt paki 13 järeldus teisest küljest: vaba kasutada ei ole avatud lähtekood, ja avatud emulaator ei tee Generat avatuks.
- **Theory (julgemalt):** AI kirjutatud emulaator, mis buudib 1993. aasta Genera, on lost potentiali tagasitulek teist teed pidi: riistvara, mis maksis 70 kuni 100 tuhat dollarit, on nüüd nädalavahetuse eksperiment, mis läks käest ära. Kui Margus tahab Generat päriselt näha, on emulaator olemas; puudu on ainult legaalne Genera meedia, mis on kollane otsus, mitte tehniline takistus.

## 6. Genera versioonivastuolu lahendus ja Schevana litsentsi vaikus (pakid 13 ja 15)

- **Likely:** Portable Genera 2.0.6 ilmus 17. augustil 2024 ja 2.0.8 on Wikipedia järgi 10. juuli 2026 väljalase; vastuolu ei ole vastuolu, vaid kaks kuupäeva, millest uuem on ainult Wikipedia peal, esmaallikat Symbolicsi enda lehelt ei leitud. Allikas: https://en.wikipedia.org/wiki/Genera_(software)
- **Fact:** Genera ajaloo leht kinnitab 2.0.6 kuupäeva 17. august 2024 ja Portable Genera 2.0 väljalaskeaasta 2021, aga 2.0.8 kohta vaikib. Allikas: https://genera.vaxbusters.org/history.html
- **Fact (dokumenteeritud vaikus):** Schevana litsentsi ei leidunud ka teisel otsingul: ülevaade ütleb otse, et Modus ja Schevana litsentsitingimusi tema allikad ei nimeta, ja repo on avalik ilma nähtava litsentsita. Allikas: https://pinoutfeed.com/article/llm-assisted-lisp-operating-systems-claraos-modus-lisp-schevana-december-2026
- **Fact:** Vähemalt üks kasutaja väljaspool autorit on olemas: Register foorumi kasutaja kirjutas, et proovis Schevanat Teres-A64 sülearvutil, sai REPL-i ja kella üles ja mängis fireflies demo, kuigi Vulkan ei töötanud tema GPU peal. Allikas: https://forums.theregister.com/user/109081/
- **Logic-deduction:** Litsentsita avalik repo tähendab vaikimisi kõigi õiguste reserveerimist: koodi võib vaadata, aga kasutada ja kopeerida ei tohi ilma loata. Schevana on seega õppematerjal, mitte ehitusmaterjal, kuni autor litsentsi lisab. Sama õppetund nagu Extempore pakis 13: masinloetav koht loeb, ja siin on see koht tühi.

## 7. Marguse nurk

- **Logic-deduction:** Marguse lauale tuleb sellest pakist üks otsus ja üks võimalus. Otsus: kas kattekiht kiidetakse heaks (siis on 10 T0 auku ametlikult kaetud ja üks ausalt lahti). Võimalus: XL1200 emulaator on MIT ja olemas, Genera meedia on ainus puuduolev tükk.
- **Theory (julgemalt):** Kattekiht pluss värav pluss ratifitseerimislogi on nüüd kolm tükki ühest masinast: värav hoiab uued pakid puhtad, kattekiht parandab vanad ilma ajalugu muutmata, logi teeb Marguse heakskiidu nähtavaks. See masin on X Labi agentide ruumi usalduskiht valmis kujul, ainult kokku panemata.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 16 kaart T0 kattekihi, XL1200 ja Genera versiooni leidudega.
- Järgmine järjekorrast: mudelite sulgude täpsus mitme mudeliga (pakk 10) või SO 2026 kasutusprotsendid ja DC praegune kasutus esmaallikast (pakk 13) või värav cron-runi lõppu koos run-artefaktiviite reegliga (pakk 14, nüüd mõõdetud alusega). Soovitus: värav croni lõppu, sest reegel on nüüd arvudes olemas.
- Tõestamata jäi: pakk 01 rida 37 artefakt, Portable Genera 2.0.8 esmaallikas, Schevana litsents, kas Margus kiidab kattekihi ja reeglid R1 kuni R5 heaks.
