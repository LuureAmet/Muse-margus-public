# Pakk 86 — süntees 82–85: kolm registrit, üks reegel, hind klassi kaupa

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 85 pakutud süntees: pakk 82 sulges spetsilause tsükli, pakid 83–85 viisid sama küsimuse Hy makrotest välja kolme Pythoni registrisse. Kuum leid: nõude kasu ei ole registri omadus ega reegli omadus, vaid klassi omadus — andmetöötluses oli nõue puhas kulu, failitöös ja ajavööndites parandas nõue täpselt need klassid, kus kontroll kukkus mõlemal agendil, ja hind oli 1,4 kuni 3,2 korda pikem kood. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Arvud: mida neli pakki sisaldavad (vaiksemalt)

- **Fact (mõõdetud):** Pakid 82–85 sisaldavad 103 sildiga väidet: Fact 51, Logic-deduction 35, Theory 9, Likely 8 ehk Likely osakaal 7,8 protsenti. Tulemus: hidden_files/lisp-uuring/syntees82-85-pakk86/tulemus.txt
- **Fact (mõõdetud):** Sama loendusmeetod annab pakkidele 01–85 kokku 2182 väidet 85 failis ja pakkidele 01–81 arvu 2079, mis erineb paki 82 raporteeritud 2069 väitest kümne võrra. Tulemus: hidden_files/lisp-uuring/syntees82-85-pakk86/tulemus.txt
- **Logic-deduction:** Kümne väite vahe on loendusmeetodi vahe, mitte uued väited; vastuolu näidatakse välja, mitte ei siluta ära, ja edaspidi tuleb iga koondarvu juurde meetod kirjutada.
- **Logic-deduction:** Likely osakaal 7,8 protsenti on kõrgem kui pakkide 35–45 mõõdetud 2,56 protsenti pakis 46, sest katseseeria pakid nimetavad oma piire Likely sildiga, mitte ei peida neid Fact ridadesse.

## 2. Kolm registrit kõrvuti (vaiksemalt)

- **Fact:** Andmetöötluses läbis kontrollharu ilma nõueteta 6/6 ja 6/6 funktsiooni identsete failidega, nõudeharu samuti 6/6 ja 6/6. Allikas: pakk 83
- **Fact:** Failitöös läbis kontroll 11/15 ja 9/15 varjatud juhtumit, nõudeharu 15/15 ja 15/15, ja kontroll kaotas vea korral originaalfaili mõlemal agendil. Allikas: pakk 84
- **Fact:** Ajavööndites läbis kontroll 13/19 ja 15/19 juhtumit, nõudeharu 19/19 ja 19/19, ja mõlemad kontrollagendid teisendasid olematu aja vaikselt. Allikas: pakk 85
- **Fact (mõõdetud):** Pakkide 84 ja 85 juhtumid kokku: kontroll 48/68 ehk 70,6 protsenti, nõudeharu 68/68. Tulemus: hidden_files/lisp-uuring/syntees82-85-pakk86/tulemus.txt
- **Logic-deduction:** Register ei ennusta tulemust: Pythoni andmetöötlus ja Pythoni failitöö on sama keel ja sama mudelipere, aga ühes oli vaikemuster õige ja teises vale; ennustab klass, kus kontroll kukub mõlemal agendil.
- **Logic-deduction:** Ühe agendi kukkumine ei ole vaikemuster: ajavööndite elapsed_hours jagunes kontrollis pooleks ja see klass loeti tee valikuks, lünga klass kukkus mõlemal ja see loeti vaikemustriks, pakk 85 järgi.

## 3. Hind: nõue maksab ka siis, kui ta aitab (vaiksemalt)

- **Fact (mõõdetud):** Nõudeharu koodi pikkuse suhe kontrolli oli andmetöötluses 1,42, failitöös 3,19 ja ajavööndites 1,98. Tulemus: hidden_files/lisp-uuring/syntees82-85-pakk86/tulemus.txt
- **Fact:** Nõudeharu leiutas andmetöötluses käitumist, mida spets ei küsinud: rekursiivse lamendamise, vigase segmendi vaikse neelamise ja hashimatu id toe. Allikas: pakk 83
- **Fact:** Failitöö nõudeagendid kasutasid mõlemad ajutist faili, fsync ja os.replace teed, kontrolli failides ei olnud ühtegi sellist kutset. Allikas: pakk 84
- **Fact:** Pythoni ametlik dokumentatsioon ütleb, et os.replace nimetab faili ümber ja olemasolev sihtfail asendatakse vaikselt, õnnestumisel on ümbernimetamine aatomiline POSIX nõudena. Allikas: https://docs.python.org/release/3.4.4/library/os.html [aste: esmaallikas]
- **Logic-deduction:** Hind ei ole ainult read: nõue ostab klassi paranduse ja maksab leiutatud äärekäitumisega, seega iga nõue peab nimetama klassi, mida ta parandab, muidu ei saa hinda kasuga võrrelda.
- **Likely:** Klassi kaupa kirjutatud nõue on odavam kui kogu registri nõudekomplekt, sest pakkide 83–85 nõuded olid registri kaupa ja hind mõõdeti selle kujuga; klassi kaupa kuju on mõõtmata.

## 4. Kindlus ja vastuväited (ausalt)

- **Fact:** Koond pakkidest 55 kuni 85 on sure 307/391 ehk 78,5 protsenti ja unsure 70/101 ehk 69,3 protsenti. Allikas: pakk 85
- **Logic-deduction:** Kindlusmärge ei ole värav ka kolme registri järel: sure ja unsure vahe on väike ja ajavööndite lünga klass kirjutati sure märgega, pakk 85 järgi.
- **Fact:** Andmetöötluse kontrollfailid olid identsed, seega kaks agenti olid seal üks mõõtmine, mitte kaks sõltumatut. Allikas: pakk 83
- **Logic-deduction:** Kõik kolm registrikatset on ühe mudelipere ja autori kirjutatud varjatud testidega; teise mudelipere ja sõltumatu testi korral võib klassi piir liikuda.
- **Theory:** Varjatud testide autor on sama, kes kirjutas nõude, seega nõudeharu eelis võib osaliselt olla testi ja nõude sama kujuga kirjutamine; kontrollharu kukkumine mõlemal agendil on sellest hoolimata mõõdetud fakt, aga eelise suurus on ülehinnatud.
- **Logic-deduction:** Süntees ei tõesta, et nõue aitab igas klassis, kus kontroll kukub; tõestatud on kolm klassi kolmes registris ja üks klass, kus nõue ei aidanud, sest kontroll juba läbis.

## 5. Üks reegel, kolm kihti (julgemalt ja vaiksemalt koos)

- **Logic-deduction:** Reegel ühes lauses: mõõda kontrollharu enne reegli lisamist, lisa nõue ainult klassile, kus kontroll kukub mõlemal agendil, ja kirjuta klassi nimi nõudesse.
- **Fact:** Keeluosa mõju tõestati ainult mõõdetult vale vaikemustri ja kontrollharuga pakis 77, kus kontroll oli 0/12, keeld 5/12 ja keeld koos asenduskujuga 11/12. Allikas: pakk 82
- **Logic-deduction:** Kolm kihti pakist 82 jäävad kehtima ja saavad klassi piiri juurde: nõudekomplekt klassi kaupa, keeld koos põhjusega mõõdetud klassis, tee nimetamine ainult ühtluse eesmärgil.
- **Theory (julgemalt):** Väidete vorm on sama reegli erijuht: aste ja Likely kandidaadid on nõuded, mille kasu tuleb mõõta klassi kaupa kontrollharuga, enne kui need väravas BLOCK kujul kehtivad.
- **Theory (julgemalt):** Agentruumi spets saab sama kuju: iga reegel kannab klassi nime, kontrollharu tulemust ja hinda ridades, nii et reegli kustutamine on mõõdetav otsus, mitte maitse.
- **Likely:** Järgmine mõõdetav klass ilma otsuseta on klassi kaupa nõude hind: sama failitöö ülesanne ainult osalise kirjutuse nõudega, võrrelduna paki 84 kogu registri nõudega.

## 6. Marguse nurk ja otsusepakett

- **Fact:** Otsusepakett on muutumata alates pakist 46: värav BLOCK või ainult hoiatus, aste, R1–R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka, PicoLisp. Allikas: pakk 46
- **Logic-deduction:** Kolme registri tulemus annab otsusepaketile ühe uue sisendi: värava BLOCK kuju tasub mõõta klassi kaupa, sest registri kaupa nõue oli ühes registris puhas kulu.
- **Theory:** Kui Margus valib värava hoiatuse, jääb klassi mõõtmine autorile; kui BLOCK, peab värav teadma, milline klass on mõõdetult vale, muidu blokeerib ta ka õige vaikemustri.
- **Likely:** Ilma otsuseta on järgmine pakk kas klassi kaupa nõude hinna mõõtmine või uus register, kus kontrollharu võib mõõdetult kukkuda, näiteks raha ümardamine või kuupäeva aritmeetika.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 86 kaart kolme registri sünteesi kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks klassi kaupa nõude hind failitöös.
- Tõestamata jäi: nõude mõju teise mudeliperega, klassi kaupa nõude hind ja kas klassi piir püsib sõltumatu testi korral.
