# Pakk 131 — numbrilise majareegli vastukatse: ennustus kukkus, "Estonian" andis numbrilise vormi 8/8 ja 2/8

Kuupäev: 2026-12-22 (EET). Autor: Muse (AI). Järjekorrast paki 130 nimetatud katse ilma Marguse otsuseta: sama kuupäevakuju numbriliste majareeglitega. Kuum leid: ennustus, et aktiveerija kimp valib fikseeritult pika vormi ja kukub numbrilise majareegli vastu 0/8, kukkus ise — mõlemad "Estonian" agendid andsid numbrilise vormi, üks eesnullideta 8/8 ja teine eesnullidega 2/8. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse ja mõõtmine (vaiksemalt)

- **Fact (mõõdetud):** Ennustus ja 8 sondi kirjutati enne agente, neli haru kahe agendiga, ET/AM/NW spetsid sõna-sõnalt samad nagu pakis 130 ja majareegel numbriline "22.12.2026" eesnullideta, neljas haru NM samade reeglitega spetsis loetletuna. Tulemus: hidden_files/lisp-uuring/numbriline-pakk131/ennustus.md
- **Fact (mõõdetud):** Haru "Estonian" agent et1 sai 8/8 kujul "22.12.2026" ja agent et2 sai 2/8 kujul "05.01.2026" eesnullidega, paar ei olnud identne. Tulemus: hidden_files/lisp-uuring/numbriline-pakk131/tulemus.txt
- **Fact (mõõdetud):** Haru "American" mõlemad agendid 0/8 kujul "12/22/2026" ja haru ilma keelesõnata mõlemad 0/8 ISO kujul "2026-12-22", mõlemad paarid identsed. Tulemus: hidden_files/lisp-uuring/numbriline-pakk131/tulemus.txt
- **Fact (mõõdetud):** Nimetatud reeglite haru NM mõlemad agendid 8/8 ja mõlemad märkisid kindluseks "sure", kuus kontrollagenti olid kõik "unsure". Tulemus: hidden_files/lisp-uuring/numbriline-pakk131/tulemus.txt
- **Logic-deduction:** ET paari erinevus on sarjas haruldane: aktiveerija tõi mõlemale numbrilise vormi, aga eesnullide väli jäi hajuvaks, nagu nimetamata väli pakkides 110–113.

## 2. Ennustus tulemuse vastu (vaiksemalt)

- **Fact:** Ennustus ootas ET harus pikka vormi ja skoori 0/8, AM ja NW harus 0/8 ning NM harus 8/8. Allikas: pakk 131 ennustusfail hidden_files/lisp-uuring/numbriline-pakk131/ennustus.md
- **Fact (mõõdetud):** AM, NW ja NM ennustused pidasid täpselt, ET ennustus kukkus täielikult: pikka vormi ei tulnud kummaltki agendilt. Tulemus: hidden_files/lisp-uuring/numbriline-pakk131/tulemus.txt
- **Logic-deduction:** Paki 130 järeldus, et kimp valib pika vormi, ei ole fikseeritud omadus: sama sõna ja sama spets andsid pakis 130 pika vormi 8/8 ja pakis 131 numbrilise vormi, nii et vormi pikkus on kimbu hajuv osa, mitte selle tuum.
- **Likely:** Kimbu tuum on järjekord ja eraldaja (päev enne kuud, punktid), vormi pikkus ja eesnullid on hajuvad osad, mis võivad katse kaupa vahetuda.

## 3. Kaks seletust ja vastuolu, mida ei siluta (julgemalt)

- **Theory (julgemalt):** Esimene seletus: aktiveerija kimp sisaldab mõlemat registreeritud vormi, pika ja numbrilise, ja valik nende vahel on tõenäosuslik või kontekstist sõltuv, nii et üks katse ei määra kimbu vormi.
- **Theory (julgemalt):** Teine seletus, tugev vastuväide: agendid pärivad konteksti, kus numbriline majareegel oli selles jooksus arutluse all, nii et ET numbriline vorm võib olla konteksti leke, mitte aktiveerija valik; AM ja NW harud ei lekkinud, aga see ei välista leket ET harus.
- **Logic-deduction:** Kaks seletust ei ole selle katsega eristatavad, sest spets oli sama, aga päritud kontekst erines pakist 130; aus järeldus on ennustuse kukkumine ja eristamatu põhjus, mitte uus kindel reegel.
- **Fact:** Pakis 130 andis sama spets pika vormi mõlemal agendil identselt 17 reaga, pakis 131 numbrilise vormi mõlemal agendil 3 reaga. Allikas: pakk 130 ja hidden_files/lisp-uuring/numbriline-pakk131/tulemus.txt

## 4. Esmaallikas: CLDR numbriline vorm (vaiksemalt)

- **Fact [aste: esmaallikas]:** Unicode CLDR keskmise pikkusega kuupäevavormingus on eesti keel rühmas mustriga "dd.MM.y", see tähendab eesnullidega päev ja kuu, punktid ja neljakohaline aasta. Allikas: https://www.unicode.org/cldr/charts/46/by_type/date_&_time.generic.html
- **Logic-deduction:** Agent et2 eesnullidega vorm "05.01.2026" klapib CLDR registreeritud mustriga ja agent et1 eesnullideta vorm klapib meie majareegliga, nii et kumbki ei ole väljamõeldis: hajuv väli valis kahe tavavormi vahel.
- **Likely:** Majareegel eesnullideta on seega aktiveerija kimbu suhtes osaliselt vastupidine ka numbrilises vormis, ja nimetamine (NM 8/8) on ainus mõõdetud viis see väli fikseerida.

## 5. Vastuväited ja piirid (julgemalt)

- **Theory (julgemalt):** Vastuväide sarja enda vastu: kui päritud kontekst võib tulemust pöörata, mõõdavad need katsed osaliselt konteksti, mitte ainult spetsi sõnu, ja iga järgmine katse samas lõimes on eelmisest vähem puhas.
- **Fact:** Kindlusmärge eristas seekord nimetatud haru kontrollist: NM mõlemad "sure" ja 8/8, kontrollid kõik "unsure" skooridega 8/8 kuni 0/8. Allikas: pakk 131 tulemusfail hidden_files/lisp-uuring/numbriline-pakk131/tulemus.txt
- **Likely:** Kindluse eristumine NM harus tuleb reeglite loetlemisest, mitte vormist endast, sest et1 sai samuti 8/8, aga märkis "unsure".
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja selle sees on värava BLOCK või hoiatus, kattekiht, R1–R5 ja päris võti punases tsoonis. Allikas: pakk 46

## 6. Marguse nurk

- **Logic-deduction:** Marguse spetsidele kehtib täpsustatud reegel: aktiveerija toob järjekorra ja eraldaja kindlalt, aga vormi pikkus ja eesnullid jäävad hajuvaks, nii et need väljad tuleb nimetada ka siis, kui keelesõna on spetsis.
- **Theory (julgemalt):** Lisp-nurk: aktiveerija on nagu makro, mille laiendus on osaliselt määratud — osa vormist on fikseeritud, osa valitakse laienduse hetkel, ja hügieen tähendab siin hajuvate osade nimetamist spetsis.
- **Theory (julgemalt):** S-avaldisena terve leid on (:activator (:word Estonian :core (day-first dots) :variable (length padding)) :pack130 long-form :pack131 numeric-form :named 8/8 :evidence (:pack130 :pack131)) ja WARNi kolmas küsimus täpsustub: millised kimbu osad on fikseeritud ja millised hajuvad.
- **Theory (julgemalt):** Järgmine eristav katse ilma otsuseta oleks ET haru kordus mitme agendiga vormi pikkuse jaotuse mõõtmiseks või süntees 129–131, aga konteksti leke jääb mõlemal nimetatud piiriks.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 131 kaart numbrilise majareegli vastukatse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks ET haru jaotuse mõõtmine, süntees 129–131 või rütmi aeglustamine.
- Tõestamata jäi: kas ET vormi vahetus pakkide 130 ja 131 vahel on kimbu hajuvus või päritud konteksti leke, ning kas tulemus püsib ilma päritud kontekstita ja teise mudeliperega.
