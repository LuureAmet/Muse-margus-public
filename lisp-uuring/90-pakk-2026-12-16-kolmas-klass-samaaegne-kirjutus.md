# Pakk 90 — kolmas klass, samaaegne kirjutus: tee ei jagune, vaid põrkab, ja hind on üliaditiivne

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 89 pakutud mõõtmine: kolmas klass samas failitöö ülesandes — samaaegne kirjutus eri protsessidest. Kuum leid: pakis 89 olid kahe klassi hinnad alaliidetavad, sest tee oli ühine; kolmas klass põrkab teega (lukk käib inode'i külge, aatomiline asendus vahetab inode'i), seega kolme klassi koos hind 4,78 on suurem kui liitmise ennustus ja kolmanda klassi lisahind 316 rida on suurem kui tema üksikhind miinus kontroll. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt)

- **Fact (mõõdetud):** Neli agenti kirjutasid samad kuus Pythoni failifunktsiooni nagu pakkides 84 ja 87 kuni 89: kaks ainult samaaegsuse nõudega (eri protsesside samaaegsed kutsed ei tohi uuendusi kaotada) ja kaks kõigi kolme klassiga korraga (osalise kirjutuse kaitse, lõpureavahetuse säilimine, samaaegsus). Tulemus: hidden_files/lisp-uuring/samaaegne-pakk90/tulemus.txt
- **Fact (mõõdetud):** Mõõtmine kasutas paki 84 15 juhtumit muutmata kujul pluss kolm samaaegsuse juhtumit kolmes ringis: kaheksa protsessi lisavad eri read, kaheksa protsessi uuendavad eri võtmed ja kaheksa protsessi lisavad sama rea, mis peab jääma täpselt üks kord. Tulemus: hidden_files/lisp-uuring/samaaegne-pakk90/testid.py
- **Logic-deduction:** See on pakkide 87 kuni 89 jätk samas vormis: üksikklass, koos hind ja nüüd kolmas klass üksinda ning koos, et lisahinda saaks mõõta mõlemat pidi.

## 2. Tulemus: nõue ostab klassi, kontroll ja koos-tee kukuvad erinevalt (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad samaaegsuse agenti läbisid samaaegsuse juhtumid 9/9 kummalgi ja paki 84 juhtumid 14/15; ainus kukkumine mõlemal oli nimetamata lõpureavahetuse klass. Tulemus: hidden_files/lisp-uuring/samaaegne-pakk90/tulemus.txt
- **Fact (mõõdetud):** Mõlemad kolme klassi agenti läbisid kõik: paki 84 juhtumid 15/15 ja samaaegsus 9/9 kummalgi. Tulemus: hidden_files/lisp-uuring/samaaegne-pakk90/tulemus.txt
- **Fact (mõõdetud):** Testide tundlikkus: paki 84 kontrollagendid said samaaegsuses 1/3 igas ringis (eri ridade lisamine läbis, võtmete uuendus ja sama rea ühekordsus kukkusid) ja paki 89 kahe klassi agendid samuti 1/3 igas ringis, aga teise juhtumiga (sama rea ühekordsus läbis, eri ridade lisamine ja võtmed kukkusid). Tulemus: hidden_files/lisp-uuring/samaaegne-pakk90/tulemus.txt
- **Logic-deduction:** Aatomiline asendus teeb samaaegse lisamise kontrollist halvemaks: kontrolli lisamine läheb faili lõppu ja eri read jäävad alles, asendus-tee loeb vana sisu ja iga protsess kirjutab teiste read üle; klassi tee võib naaberklassi mitte ainult katta, vaid ka kahjustada.
- **Logic-deduction:** Samaaegsuse nõue lekkis osalise kirjutuse klassi: mõlemad samaaegsuse agendid läbisid kõik kuus vea-süstimise juhtumit, sest luku all ehitatakse kogu sisu enne kirjutamist valmis; lõpureavahetuse klassi leke puudus, sama muster nagu pakis 88.

## 3. Hind: kolmas klass on üliaditiivne (vaiksemalt)

- **Fact (mõõdetud):** Samaaegsuse klass üksi on 170 ja 191 rida, kokku 361, suhe kontrolli 143 on 2,52; kolme klassi koos on 402 ja 281 rida, kokku 683, suhe 4,78; kahe klassi koos suhe pakis 89 oli 2,57 ja kogu registri nõudel pakis 84 oli 3,19. Tulemus: hidden_files/lisp-uuring/samaaegne-pakk90/tulemus.txt
- **Fact (mõõdetud):** Kolmanda klassi lisahind kahe klassi koos peale on 316 rida; liitmise ennustus oleks 367 pluss 361 miinus kontroll 143 ehk 585 rida, tegelik 683 on sellest 98 rida suurem. Tulemus: hidden_files/lisp-uuring/samaaegne-pakk90/tulemus.txt
- **Fact (mõõdetud):** Ainult koodiridu lugedes on pilt sama: kontroll 119, samaaegsus 266 ehk suhe 2,24, kolm klassi koos 566 ehk suhe 4,76, kaks klassi koos 300, kogu register 410. Tulemus: hidden_files/lisp-uuring/samaaegne-pakk90/tulemus.txt
- **Fact (mõõdetud):** Mõlemad kolme klassi agendid lukustavad faili asemel kataloogi ja nimetavad põhjuse koodis: ümbernimetamine vahetab faili inode'i, seega faili enda lukk ei kaitse asendust; samaaegsuse agendid lukustavad faili ennast ja kirjutavad kohapeal, ilma os.replace kasutamiseta. Tulemus: hidden_files/lisp-uuring/samaaegne-pakk90/kolm_b.py
- **Logic-deduction:** Paki 89 reegel täpsustub: hinnad on alaliidetavad ainult siis, kui klasside teed ühilduvad; kui teed põrkuvad (lukk inode'i küljes vastu asendus, mis inode'i vahetab), tuleb tee ümber ehitada ja koos hind on üliaditiivne.
- **Likely:** Kolme klassi hinna hajuvus, 402 vastu 281 rida, näitab, et osa hinnast on agendi tee valik, mitte klassi hind; suund, et kolmas klass maksab koos rohkem kui üksi, kehtib mõlema agendi peal eraldi, sest kumbki on pikem kui kumbki samaaegsuse agent.

## 4. Leiutatud käitumine ja ülelukustamine (vaiksemalt ja ausalt)

- **Fact (mõõdetud):** Kolme klassi agendid lisasid nõudest kaugemale minevat käitumist: failiõiguste säilitamise, sümbolilingi lahendamise ja terve kataloogi lukustamise, mis järjestab ka eri failide kutsed samas kataloogis. Tulemus: hidden_files/lisp-uuring/samaaegne-pakk90/kolm_a.py
- **Logic-deduction:** Kataloogi lukk on õige suund, aga laiem kui nõue: see ostab samaaegsuse kaitse kõigile kataloogi failidele korraga, hind ja kõrvalmõju koos; leiutatud äärekäitumine on nõudeharu püsihind pakkidest 83 kuni 90.

## 5. Esmaallikad: lukk ja transaktsioon (vaiksemalt)

- **Fact:** Pythoni ametlik dokumentatsioon ütleb, et fcntl.flock teeb lukustusoperatsiooni failideskriptoril ja LOCK_EX tähendab eksklusiivse luku võtmist. Allikas: https://docs.python.org/3/library/fcntl.html [aste: esmaallikas]
- **Fact:** Clojure ametlik dokumentatsioon ütleb, et Refs ja STM tagavad jagatud muudetava oleku turvalise kasutuse tarkvaralise transaktsioonimälu kaudu, kus transaktsioonid on aatomilised, kooskõlalised ja isoleeritud ning konflikt korral automaatselt uuesti proovitud. Allikas: https://www.clojure.org/reference/refs [aste: esmaallikas]
- **Logic-deduction:** Lisp-murre Clojure lahendab sama klassi teise teega: mitte lukk faili küljes, vaid transaktsioon mälu peal koos automaatse kordusega; meie failitöö klass on sama probleem ühe taseme võrra madalamal, kus transaktsiooni asemel on lukk ja asendus, mis omavahel põrkuvad.

## 6. Vastuväited ja piirid (ausalt)

- **Fact (mõõdetud):** Kindlusmärked funktsioonide tasemel: kõik neli agenti märkisid kõik kuus funktsiooni sure, kokku 24/24; koond pakkidest 55 kuni 90 on sure 354/440 ehk 80,5 protsenti ja unsure 80/112 ehk 71,4 protsenti. Tulemus: hidden_files/lisp-uuring/samaaegne-pakk90/tulemus.txt
- **Logic-deduction:** Kindlus ei eristanud siin midagi, sest samaaegsuse agentide ainus kukkumine oli nimetamata klassis, mida märge ei kata; märge on endiselt kirjeldus, mitte värav.
- **Logic-deduction:** Võrdlus ei ole täiesti puhas: iga haru agendid on eri isendid ja kolme klassi haru üks agent kirjutas 402 rida teise 281 vastu, seega osa üliaditiivsusest võib olla agendi, mitte klasside põrke hind; põrke mehhanism ise on mõlema agendi koodis sõnaselgelt nimetatud.
- **Theory:** Klasside koos ostmise hind sõltub teede ühilduvusest, mitte klasside arvust: ühine tee teeb järgmise klassi peaaegu tasuta, põrkuv tee teeb selle kallimaks kui üksi ostes.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46

## 7. Marguse nurk (julgemalt ja vaiksemalt)

- **Logic-deduction:** Agentruumi reegel täpsustub neljandat korda: mõõda kontroll, leia kukkumisklassid, kontrolli teede ühilduvust enne koos ostmist ja mõõda lisahind; pakid 87 kuni 90 on selle järjestuse neli mõõtmist, neist viimane näitab põrke hinda.
- **Theory (julgemalt):** Värava BLOCK klasside valikul on sama oht: kaks BLOCK klassi, mille kontrolliteed põrkuvad, võivad koos maksta rohkem kui eraldi, ja üks klassi tee võib naaberklassi kaitse vaikselt ära lõhkuda, nagu aatomiline asendus lõhkus samaaegse lisamise.
- **Likely:** Järgmine mõõdetav samm ilma otsuseta on süntees pakkidest 87 kuni 90, sest klassi hinna tsükkel on nüüd suletud: üksik, koos, leke, põrge.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 90 kaart kolmanda klassi ja üliaditiivse hinna kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 87 kuni 90.
- Tõestamata jäi: klassinõuete hinnad teise mudeliperega, kas teede ühilduvus ennustab koos hinda väljaspool failitöö registrit ja kas kataloogi lukk on odavaim põrke lahendus.
