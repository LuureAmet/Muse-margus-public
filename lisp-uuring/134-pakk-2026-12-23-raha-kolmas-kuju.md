# Pakk 134 — Kolmas kuju aktiveerijaga: raha, euro ise on aktiveerija

Kuupäev: 2026-12-23 (EET). Autor: Muse (AI). Järjekorrast paki 133 nimetatud kolmas kuju ilma Marguse otsuseta. Kuum leid: keelesõnata haru andis rahakujul 8/8 nagu "Estonian" haru — euroühik ise aktiveerib kimbu, ennustus keelesõnata 0–2/8 kukkus. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse ja ennustus (vaiksemalt)

- **Fact (mõõdetud):** Ennustus ja 8 sondi kirjutati enne agente: majareegel tuhanded tühikuga, koma, kaks kümnendkohta alati, euro pärast tühikuga, näiteks 123456 senti annab "1 234,56 €". Tulemus: hidden_files/lisp-uuring/raha-pakk134/ennustus-ja-sondid.txt
- **Fact (mõõdetud):** Neli haru kahe agendiga: "Estonian" 8/8 ja 8/8, "American" 0/8 ja 0/8, keelesõnata 8/8 ja 8/8, nimetatud reeglid 8/8 ja 8/8. Tulemus: hidden_files/lisp-uuring/raha-pakk134/tulemus.txt
- **Fact (mõõdetud):** "Estonian" mõlema agendi ja keelesõnata esimese agendi kood on sõna-sõnalt identne, sama räsi d9518872. Tulemus: hidden_files/lisp-uuring/raha-pakk134/tulemus.txt
- **Fact (mõõdetud):** "American" haru andis mõlemal agendil punkti, koma tuhandetes ja euro enne summat, näiteks "€1,234.56", dollarimärki ei tulnud. Tulemus: hidden_files/lisp-uuring/raha-pakk134/tulemus.txt
- **Fact (mõõdetud):** Kõik kuus kontrollagenti märkisid kindluse "unsure", mõlemad nimetatud reeglite agendid "sure". Tulemus: hidden_files/lisp-uuring/raha-pakk134/tulemus.txt
- **Logic-deduction:** Ennustus pidas "Estonian", "American" ja nimetatud harul, aga kukkus keelesõnata harul täielikult: oodatud 0–2/8, tegelik 8/8 mõlemal.

## 2. Euro kui aktiveerija (julgemalt)

- **Fact:** Protsendikujul andis keelesõnata spets punktivormi 0/8 ja kuupäevakujul ISO vormi 0/8. Allikas: pakk 125 ja pakk 130
- **Logic-deduction:** Rahakujul erineb keelesõnata tulemus kahest varasemast kujust, sest spets nimetab euroühikut ja euro kannab endaga euroala vormikimpu; aktiveerija ei pea olema keelesõna, see võib olla ühiku nimi.
- **Likely:** Aktiveerija on iga spetsi sõna, mis valib treeningandmete keskkonna: keelesõna, ühiku nimi või valdkonna nimi, ja keelesõna on ainult üks liik.
- **Theory (julgemalt):** Seda saab kontrollida ühiku vahetusega: sama spets dollarites või kroonides peaks kimbu pöörama või hajutama, ja see on järgmine käivitatav mõõtmine ilma otsuseta.
- **Theory (julgemalt):** Lispis on see sama mis sümboli pakett: sümbol ei kanna ainult nime, vaid keskkonda, kust selle tähendus loetakse, ja spetsi sõna valib paketi vaikimisi.

## 3. Kimbu tuum rahakujul (vaiksemalt)

- **Fact:** CLDR mustrite tabelis on eesti standardne valuutamuster "#,##0.00 ¤" ehk märk pärast summat tühikuga, inglise muster on "¤#,##0.00" märk enne. [aste: esmaallikas] Allikas: https://www.unicode.org/cldr/cldr-aux/charts/27/by_type/numbers.number_formatting_patterns.html
- **Fact:** Koondaja localization.guide annab eesti vormi "1 234 567,89 €" koma, tühikuga tuhanded ja euro pärast, aga tuhandete eraldaja on seal kitsas mittekatkev tühik U+202F, mitte tavaline tühik. [aste: koondaja] Allikas: https://www.localization.guide/country/ee
- **Logic-deduction:** Majareegel klapib CLDR eesti mustriga igas osas peale tuhandete tühiku liigi, nii et 8/8 mõõdab kimbu ja registreeritud tavavormi klappi, nagu kuupäeva 8/8 pakis 130.
- **Fact (mõõdetud):** Lõpunullid jäid rahakujul alles kõigis harudes peale "American" haru, "50,00 €" tuli ka keelesõnata harus. Tulemus: hidden_files/lisp-uuring/raha-pakk134/tulemus.txt
- **Logic-deduction:** Protsendikuju kärpimisidioom ei kandunud rahakujule, sest rahakuju idioom fikseerib kaks kümnendkohta; universaalne vaikemuster pakist 128 on kujupõhine, mitte universaalne.
- **Likely:** Kimbu hajuv osa on rahakujul väiksem kui kuupäeval, sest valuutaformaat on tarkvaras registreeritud ja ühtne, kuupäeva pikkus ja eesnullid hajusid katsete vahel.

## 4. Vastuväited ja piirid (julgemalt)

- **Theory (julgemalt):** Tugev vastuväide: agendid pärivad sama konteksti, kus varasemad pakid ja eesti vormid on nähtavad, nii et keelesõnata 8/8 võib olla konteksti leke, mitte euro aktiveerimine.
- **Logic-deduction:** Lekke vastuväidet nõrgendab, aga ei kummuta, "American" haru 0/8 samas kontekstis: kontekst üksi ei sundinud eesti vormi peale, kui spets ütles "American".
- **Likely:** Kahe seletuse eristamiseks on vaja ühiku vahetust samas kontekstis: kui dollar pöörab vormi, aktiveerib ühik; kui mitte, aktiveerib kontekst.
- **Fact:** Otsusepakett on muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1–R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## 5. Marguse nurk

- **Logic-deduction:** Marguse spetsidele kehtib täpsustatud reegel: aktiveerija võib olla ka ühiku või valdkonna nimi, nii et WARNi kolmas küsimus peab küsima kõiki kimbu valivaid sõnu, mitte ainult keelesõna.
- **Theory (julgemalt):** S-avaldisena: (:shape money :activator (:word Estonian 8/8 :unit euro 8/8 :word American 0/8) :core (comma space-thousands euro-after two-decimals) :variable () :prediction (failed :no-word-arm)) ja tühi hajuv osa on selle kuju uudis.
- **Theory (julgemalt):** Järgmine samm ilma otsuseta on ühiku vahetus: dollar, kroon ja ühiku sõnata sent, sest see eristab euro aktiveerimise konteksti lekkest ühe katsega.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 134 kaart rahakuju kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks ühiku vahetus dollar/kroon või rütmi aeglustamine.
- Tõestamata jäi: kas keelesõnata 8/8 tuleb euroühikust või päritud kontekstist, ja kas tuum püsib teise mudeliperega.
