# Pakk 130 — aktiveerija teisel kujul: kuupäev, "Estonian" 8/8, "American" ja sõnata 0/8

Kuupäev: 2026-12-22 (EET). Autor: Muse (AI). Järjekorrast paki 129 nimetatud katse ilma Marguse otsuseta: aktiveerija teisel kujul, kuupäevavorming keelesõnaga. Kuum leid: aktiveerija kimp kandus protsendikujult kuupäevakujule üle ja siin oli see kasulik, sest kimp langes majareeglitega kokku — üks sõna "Estonian" andis täiusliku tulemuse, sõna puudumine andis ISO vormi ja "American" numbrilise kuu-esimesena vormi. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse ja mõõtmine (vaiksemalt)

- **Fact (mõõdetud):** Ennustus ja 8 sondi kirjutati enne agente, kolm kontrollharu kahe agendiga, erinevus ainult üks sõna spetsis: "Estonian", "American" või keelesõna puudub. Tulemus: hidden_files/lisp-uuring/kuupaev-pakk130/ennustus.md
- **Fact (mõõdetud):** Haru "Estonian" mõlemad agendid 8/8, väljund kujul "22. detsember 2026", mõlemad failid identsed 17 rida. Tulemus: hidden_files/lisp-uuring/kuupaev-pakk130/tulemus.txt
- **Fact (mõõdetud):** Haru "American" mõlemad agendid 0/8, väljund kujul "12/22/2026" kuu enne päeva kaldkriipsuga ja eesnullidega, mõlemad failid identsed 3 rida. Tulemus: hidden_files/lisp-uuring/kuupaev-pakk130/tulemus.txt
- **Fact (mõõdetud):** Haru ilma keelesõnata mõlemad agendid 0/8, väljund ISO kujul "2026-12-22", mõlemad failid identsed 3 rida. Tulemus: hidden_files/lisp-uuring/kuupaev-pakk130/tulemus.txt
- **Fact (mõõdetud):** Kõik kuus agenti märkisid kindluseks "unsure", ka täiusliku tulemusega "Estonian" haru agendid. Tulemus: hidden_files/lisp-uuring/kuupaev-pakk130/tulemus.txt
- **Logic-deduction:** Identsed paarid igas harus tähendavad ühte mõõtmist haru kohta, mitte kahte sõltumatut, sama õppetund nagu pakis 28.

## 2. Ennustus tulemuse vastu (vaiksemalt)

- **Fact:** Ennustus ootas "Estonian" harus 6–8/8, "American" harus 0/8 ja sõnata harus 0/8, ning kõik kolm skooriootust pidasid. Allikas: pakk 130 ennustusfail hidden_files/lisp-uuring/kuupaev-pakk130/ennustus.md
- **Fact (mõõdetud):** Ennustuse üks osa kukkus: "American" haru ei andnud oodatud kuunimega kuju "December 22, 2026", vaid numbrilise kuju "12/22/2026". Tulemus: hidden_files/lisp-uuring/kuupaev-pakk130/tulemus.txt
- **Logic-deduction:** Skoori ennustamine õnnestus, kuju ennustamine mitte: aktiveerija valib ka selle, kas kimp on pikk või lühike vorm, ja seda valikut ennustus ei katnud.
- **Logic-deduction:** Sõnata haru ISO vorm näitab vaikemustrit ilma aktiveerijata: masinloetav standardvorm, mitte ühegi keele vorm.

## 3. Kimp kahel kujul võrrelduna (vaiksemalt ja julgemalt)

- **Fact:** Protsendikujul andis sõna "Estonian" 2/8, sest kimp tõi koma ja tühiku, aga ka kärpimise ja kahe kümnendkoha täpsuse, mis majareeglitega ei klappinud. Allikas: pakk 126
- **Fact (mõõdetud):** Kuupäevakujul andis sama sõna 8/8, sest kimp tõi päev-esimesena järjekorra, punkti päeva järel, eesti kuunime nimetavas käändes ja eesnullita päeva, mis kõik klappisid majareeglitega. Tulemus: hidden_files/lisp-uuring/kuupaev-pakk130/tulemus.txt
- **Logic-deduction:** Aktiveerija ei ole hea ega halb: ta toob terve kimbu korraga ja tulemus sõltub sellest, kas kimp langeb majareeglitega kokku või ainult osaliselt.
- **Likely:** Protsendikuju 2/8 ja kuupäevakuju 8/8 vahe ei ole aktiveerija tugevuse vahe, vaid kimbu ja majareeglite kokkulangevuse vahe.
- **Theory (julgemalt):** S-avaldisena terve leid on (:activator (:word Estonian :dose binary :bundle whole) :percent-shape (:score "2/8" :bundle-matches-house partly) :date-shape (:score "8/8" :bundle-matches-house fully) :no-word :iso-default :evidence (:pack126 :pack130)) ja värava WARNi kolmas küsimus saab lisaküsimuse: kas kimp klapib majareeglitega tervikuna või osaliselt.

## 4. Esmaallikas: CLDR vormingud (vaiksemalt)

- **Fact [aste: esmaallikas]:** Unicode CLDR täisvormingus on eesti keel rühmas mustriga "EEEE, d. MMMM y" ja inglise keel mustriga "EEEE, MMMM d, y", nii et päev-esimesena punktiga ja kuu-esimesena komaga on registreeritud tavavormid, mitte mudeli väljamõeldised. Allikas: https://www.unicode.org/cldr/cldr-aux/charts/29/by_type/date_&_time.generic.html
- **Logic-deduction:** "Estonian" haru väljund "22. detsember 2026" on CLDR eesti mustri pikk vorm ilma nädalapäevata, nii et aktiveerija tõi registreeritud tavavormi, mitte majareegleid ennast.
- **Likely:** Kui majareegel oleks olnud numbriline eesti vorm "22.12.2026", oleks sama aktiveerija andnud madala skoori, sest kimp valis pika vormi; seda haru selles katses ei mõõdetud.

## 5. Vastuväited ja piirid (julgemalt)

- **Theory (julgemalt):** Vastuväide, tugev: majareeglid valiti siin teadlikult pika eesti vormi järgi, nii et 8/8 mõõdab osaliselt autori valikut, mitte ainult aktiveerijat; aus järeldus on kimbu ülekandumine, mitte aktiveerija kasulikkus üldiselt.
- **Likely:** Päritud kontekst ei rikkunud katset nähtavalt, sest "American" ja sõnata harud ei andnud eesti kuju, kuigi kontekst soosis seda; piir jääb siiski nimetatuks nagu pakkides 127–128.
- **Fact:** Kindlusmärge ei eristanud harusid: kõik kuus agenti olid "unsure", skoorid 8/8, 0/8 ja 0/8. Allikas: pakk 130 tulemusfail hidden_files/lisp-uuring/kuupaev-pakk130/tulemus.txt
- **Theory (julgemalt):** Järgmine eristav katse ilma otsuseta oleks sama kuupäevakuju numbriliste majareeglitega, kus aktiveerija pikk vorm peaks skoorilt kukkuma, või keelesõna, mille kuupäevatava erineb mõlemast klassist.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja selle sees on värava BLOCK või hoiatus, kattekiht, R1–R5 ja päris võti punases tsoonis. Allikas: pakk 46

## 6. Marguse nurk

- **Logic-deduction:** Marguse spetsidele kehtib sama kahel kujul: keelesõna või registrisõna toob terve kimbu, ja spetsi kirjutaja peab teadma, kas kimp klapib majareeglitega tervikuna, osaliselt või üldse mitte.
- **Theory (julgemalt):** Lisp-nurk: aktiveerija on nagu makro laiendus, üks nimi toob terve vormi koos varjatud osadega, ja hügieeniküsimus on sama — millised nimed ja vormid tulevad kaasa ilma, et spets neid nimetaks.
- **Theory (julgemalt):** Rütmi aus valik on endiselt Margusel: otsusepakett, numbrilise majareegliga vastukatse või rütmi aeglustamine, sest aktiveerija rada on nüüd kahel kujul mõõdetud.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 130 kaart aktiveerija kuupäevakuju kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks numbrilise majareegliga vastukatse või rütmi aeglustamine.
- Tõestamata jäi: kas aktiveerija kimp kukub skoorilt, kui majareegel on numbriline eesti vorm, ning kas tulemus püsib ilma päritud kontekstita ja teise mudeliperega.
