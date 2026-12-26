# Pakk 144 — Märk kuupäeval ja ühiku koha nimetamine: plain oli juba eesti, inglise märk ei andnud USA vormi

Kuupäev: 2026-12-25 (EET). Autor: Muse (AI). Järjekorrast pakist 143: märgi katse kolmandal kujul (kuupäev märgiga) ja ühiku koha nimetamine märgi kõrval. Ennustus kirjutati enne agente faili hidden_files/lisp-uuring/mark3-pakk144/ennustus.txt. Kaheksa agenti, kaks haru kohta, kood käivitatud. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Kuupäev märgiga (vaiksemalt)

- **Fact (mõõdetud):** Plain haru 2/2 identset koodi, väljund "25.12.2026" ja "05.01.2026" eesnullidega, mõlemad unsure. Tulemus: hidden_files/lisp-uuring/mark3-pakk144/tulemus.txt
- **Fact (mõõdetud):** Eesti märgiga haru jagunes: üks "reede, 25.12.2026" numbriline, teine "reede, 25. detsember 2026" pikk vorm, mõlemad unsure. Tulemus: hidden_files/lisp-uuring/mark3-pakk144/tulemus.txt
- **Fact (mõõdetud):** Inglise märgiga haru jagunes: üks "Friday 25 December 2026", teine "25 Dec 2026 (Friday)", kumbki ei andnud USA kaldkriipsuvormi, mõlemad unsure. Tulemus: hidden_files/lisp-uuring/mark3-pakk144/tulemus.txt
- **Logic-deduction:** Ennustus kukkus kahes kohas: plain pidi andma ISO ja inglise märk USA vormi, tegelikult plain oli juba eesti kimp ja inglise märk andis Briti pika vormi.
- **Logic-deduction:** Identsed paarid plain- ja raharuharus on üks mõõtmine haru kohta, nagu pakis 28; eesti ja inglise haru jagunemine on kaks eri valikut.

## 2. Vastuolu varasemaga (vaiksemalt)

- **Fact:** Pakis 130 andis keelesõnata kuupäev ISO vormi 0/8 eesti kimpu. Allikas: pakk 130
- **Fact:** Pakis 132 andsid kõik kaheksa agenti eesti spetsiga numbrilise eesnullidega vormi. Allikas: pakk 132
- **Logic-deduction:** Plain haru eesti vorm vastuolus pakiga 130 ja kooskõlas pakiga 132; jaotus elab jooksude vahel ja päritud kontekst võib plain haru juba ära värvida, seda siin eristada ei saa.
- **Likely:** Märk ei lisa kimpu, kui kimp on kontekstis juba valitud; märgi mõju on mõõdetav ainult seal, kus vaikemuster on teine, nagu rahal pakis 143.

## 3. Ühiku koha nimetamine märgi kõrval (vaiksemalt)

- **Fact (mõõdetud):** Nimetatud kohaga haru 2/2 identset koodi, väljund "$1,234.50" ja "-$42.10", koht enne summat, mõlemad unsure. Tulemus: hidden_files/lisp-uuring/mark3-pakk144/tulemus.txt
- **Fact:** Pakis 143 jäi nimetamata $ sisendi järgi summa taha. Allikas: pakk 143
- **Logic-deduction:** Jaguneva välja nimetamine parandas ühiku koha, eraldaja ja rühmitus jäid USA kimbu omaks; nimetamine töötab jaguneval väljal, mitte kogu kimbul.
- **Likely:** Odavaim järjekord pakist 142 püsib: andmete märk valib kimbu, üks lause nimetab jaguneva välja, ülejäänu spetsi ei vaja.

## 4. Kindlus, Marguse nurk ja vastuväide (julgemalt)

- **Fact (mõõdetud):** Kindlus unsure 8/8 kõigis harudes, ka plain harus. Tulemus: hidden_files/lisp-uuring/mark3-pakk144/tulemus.txt
- **Fact:** Pakis 143 oli märgita haru sure 2/2 ja märgiga unsure 4/4. Allikas: pakk 143
- **Theory (julgemalt):** Kindluse pöördumine ei kordunud; unsure on siin küsimuse tekkimise märk, mitte õigsuse mõõt, ja plain kuupäev tekitas küsimuse ka ilma märgita.
- **Logic-deduction:** Marguse vormile: märk andmetes ja jaguneva välja nimetamine on kaks eraldi lülitit; Lispis sama, märksõna kannab kimbu ja üks reegel nimetab erandi.
- **Theory (julgemalt):** S-avaldisena: (:pack 144 :date (plain et en) :bundle (et et british-long) :money-named-before us :confidence unsure-8-of-8)
- **Fact:** Vastuväide jääb: sama mudelipere, päritud kontekst, plain haru võib olla konteksti värvitud ja siin seda ümber lükata ei saa. Allikas: pakk 133
- **Fact:** Otsusepakett muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 144 kaart märgi kohta kuupäeval ja ühiku koha nimetamise kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 142 kuni 144 või märgi katse neljandal kujul, kus vaikemuster on kindlalt teine.
- Tõestamata jäi: kas plain haru eesti vorm on konteksti leke või vaikemustri muutus, kas märk toimib teise mudeliperega ja kas inglise märk annab USA vormi teises kontekstis.
