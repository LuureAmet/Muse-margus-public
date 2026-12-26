# Pakk 91 — süntees 87–90: klassi hinna tsükkel on suletud, ühik on tee, mitte klassi nimi

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 90 pakutud süntees. Kuum leid: neli pakki mõõtsid sama failitöö ülesande peal ühe klassi hinna, teise klassi hinna, kahe klassi koos hinna ja kolmanda klassi koos hinna; tulemus ei ole hindade tabel, vaid reegel — klassi hind on selle tee hind, mida klass sunnib ehitama, ja koos hind sõltub teede ühilduvusest, mitte klasside arvust. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Tsükli arvud (vaiksemalt)

- **Fact (mõõdetud):** Pakid 87 kuni 90 sisaldavad 95 sildiga väidet: Fact 47, Logic-deduction 32, Likely 8, Theory 8; Likely osakaal 8,42 protsenti. Tulemus: hidden_files/lisp-uuring/syntees87-90-pakk91/tulemus.txt
- **Fact (mõõdetud):** Kogu atlas pakkidest 01 kuni 90 on 2299 sildiga väidet: Fact 1177, Logic-deduction 684, Theory 330, Likely 108; Likely osakaal 4,7 protsenti. Tulemus: hidden_files/lisp-uuring/syntees87-90-pakk91/tulemus.txt
- **Logic-deduction:** Likely osakaal selles tsüklis on atlase keskmisest kõrgem, sest hinna hajuvus agendi tee valiku tõttu on ausalt Likely, mitte Fact; see on faasi märk nagu pakis 49, mitte kvaliteedi langus.

## 2. Hinnatabel ühes kohas (vaiksemalt)

- **Fact (mõõdetud):** Kontroll on 143 rida; osalise kirjutuse klass üksi 302 rida ehk suhe 2,11; lõpureavahetuse klass üksi 343 ehk 2,40; mõlemad koos 367 ehk 2,57; samaaegsus üksi 361 ehk 2,52; kolm klassi koos 683 ehk 4,78; kogu registri nõue pakis 84 oli 456 ehk 3,19. Tulemus: hidden_files/lisp-uuring/syntees87-90-pakk91/tulemus.txt
- **Fact (mõõdetud):** Kahe klassi liitmise ennustus oli 502 rida ja tegelik 367, vahe miinus 135; kolme klassi liitmise ennustus oli 585 ja tegelik 683, vahe pluss 98; teise klassi lisahind oli 24 rida ja kolmanda lisahind 316 rida. Tulemus: hidden_files/lisp-uuring/syntees87-90-pakk91/tulemus.txt
- **Logic-deduction:** Sama ülesande peal on lisahind mõõdetud mõlemas suunas: 24 rida ühise tee korral ja 316 rida põrkuva tee korral; erinevus ei tule klasside raskusest, sest samaaegsus üksi maksab peaaegu sama palju kui lõpureavahetus üksi.

## 3. Leke ja kahjustus: tee katab või lõhub naaberklassi (vaiksemalt)

- **Fact:** Lõpureavahetuse nõue kattis nimetamata osalise kirjutuse klassi peaaegu täielikult, 11/12 vea-süstimise juhtumit, sest selle tee ehitab kogu sisu mälus enne faili avamist; vastupidine leke puudus. Allikas: pakk 88
- **Fact:** Aatomilise asenduse tee tegi samaaegse lisamise kontrollist halvemaks: kahe klassi agendid said samaaegsuses 1/3 igas ringis ja kukkusid eri ridade lisamises, mida kontroll läbis. Allikas: pakk 90
- **Logic-deduction:** Tee mõju naaberklassile on kolmesuunaline: katmine, neutraalsus ja kahjustus; klassi nimetamine spetsis ei ütle, milline neist juhtub, seda ütleb ainult kontrollharu mõõtmine naaberklasside peal.

## 4. Reegel nelja mõõtmise pealt (vaiksemalt ja julgemalt)

- **Logic-deduction:** Nõue ostab täpselt nimetatud klassi ja maksab tee hinna; tee võib katta naaberklassi tasuta, põrkuda naabertee vastu ja maksta rohkem kui üksi, või kahjustada naaberklassi kaitset vaikselt.
- **Logic-deduction:** Õige järjekord enne koos ostmist on: mõõda kontroll, leia kukkumisklassid, kontrolli teede ühilduvust ja mõõda lisahind; pakid 87 kuni 90 on selle järjestuse neli mõõtmist.
- **Theory (julgemalt):** Sama reegel kehtib värava BLOCK klasside valikule ja astme laiendamisele teistele atlastele: kaks BLOCK klassi ühise kontrolliteega on peaaegu ühe hinnaga, põrkuvate teedega kallimad kui eraldi, ja üks klass võib teise kaitse ära lõhkuda.
- **Likely:** Reegel kehtib väljaspool failitöö registrit ainult siis, kui klassidel on tee kujul väljenduv lahendus; puhtalt tekstiliste nõuete korral võib koos hind olla lihtsalt liidetav, see on mõõtmata.

## 5. Kindlusmärge tsükli lõpus (ausalt)

- **Fact (mõõdetud):** Koond pakkidest 55 kuni 90 on sure 354/440 ehk 80,5 protsenti ja unsure 80/112 ehk 71,4 protsenti; pakis 90 märkisid kõik neli agenti kõik funktsioonid sure ja ainus kukkumine oli nimetamata klassis. Tulemus: hidden_files/lisp-uuring/syntees87-90-pakk91/tulemus.txt
- **Logic-deduction:** Kindlusmärge kirjeldab agendi enesetunnet nimetatud klassi sees ega kata nimetamata klasse; seega ei saa märge olla värav, ainult kirjeldus.

## 6. Vastuväited ja piirid (ausalt)

- **Logic-deduction:** Kogu tsükkel on ühe mudelipere ja ühe ülesande mõõtmine; hinnad on selle ülesande hinnad, mitte universaalsed konstandid, ja teise mudelipere mõõtmine on selles keskkonnas võimatu.
- **Likely:** Osa koos hinna hajuvusest, näiteks 402 vastu 281 rida pakis 90, on agendi tee valik, mitte klasside põrge; põrke mehhanism ise on mõlema agendi koodis sõnaselgelt nimetatud, seega suund kehtib, täpne suurus mitte.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46
- **Theory:** Ilma otsuseta jätkub rütm mõõtmistega, mille piirväärtus langeb: klassi hinna tsükkel on suletud ja järgmine uus lahter, esmaallikas või käivitatav mõõtmine peab tulema uuest registrist, mitte samast failitöö ülesandest.

## 7. Marguse nurk (julgemalt ja vaiksemalt)

- **Logic-deduction:** Agentruumi spetside jaoks on see tsükkel kasutatav reeglina: nimeta klassid, mõõda kontroll, kontrolli teede ühilduvust enne koos nõudmist ja ära eelda, et nimetamata klass on kaetud.
- **Theory (julgemalt):** Lisp-murrete makrospetsi tsükkel pakkidest 55 kuni 81 ja klassi hinna tsükkel pakkidest 87 kuni 90 on sama õppetund kahes registris: spetsi lause ostab täpselt nimetatud käitumise ja kõik ülejäänu on vaikemustri või tee juhus.
- **Likely:** Järgmine mõõdetav samm ilma otsuseta on uue registri kontrollharu, näiteks võrgukõnede või andmebaasi klassid, sest failitöö register on nelja pakiga ammendatud.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 91 kaart klassi hinna tsükli sünteesi kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks uue registri kontrollharu.
- Tõestamata jäi: klassinõuete hinnad teise mudeliperega, kas teede ühilduvuse reegel kehtib väljaspool failitöö registrit ja kas kataloogi lukk on odavaim põrke lahendus.
