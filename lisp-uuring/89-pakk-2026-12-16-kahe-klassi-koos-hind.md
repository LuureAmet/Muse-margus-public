# Pakk 89 — kahe klassi koos hind: teine klass maksis peaaegu mitte midagi, sest tee oli juba ostetud

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 88 pakutud mõõtmine: sama failitöö ülesanne, mõlemad klassinõuded korraga — osalise kirjutuse kaitse pakist 87 ja lõpureavahetuse säilimine pakist 88. Kuum leid: koos hind 2,57 korda kontrolli pikkus on palju väiksem kui kahe üksikhinna liitmise ennustus 502 rida; teine klass lisas lõpureavahetuse klassi peale ainult 24 rida kahe faili peale kokku. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt)

- **Fact (mõõdetud):** Kaks agenti kirjutasid samad kuus Pythoni failifunktsiooni nagu pakkides 84, 87 ja 88 (save_records, update_setting, append_unique, replace_first, merge_json_files, write_sorted_unique) põhikirjelduse ja kahe lisanouega korraga: vea korral jääb sihtfaili senine sisu baitidena samaks ja viga levib, ning olemasoleva faili lõpureavahetuse olemasolu või puudumine säilib täpselt. Tulemus: hidden_files/lisp-uuring/koos-pakk89/tulemus.txt
- **Fact (mõõdetud):** Mõõtmine kasutas paki 84 varjatud teste muutmata kujul, 15 juhtumit, neist kolm lõpureavahetuse ja kuus vea-süstimise juhtumit. Tulemus: hidden_files/lisp-uuring/koos-pakk89/testid.py
- **Logic-deduction:** See on pakkide 87 ja 88 kolmas nurk: seal osteti üks klass korraga ja teine jäi nimetamata, siin osteti mõlemad, seega saab koos hinda võrrelda üksikhindade summaga.

## 2. Tulemus: mõlemad klassid läbitud täielikult (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad agendid läbisid 15/15 juhtumit, sealhulgas kõik kuus vea-süstimise ja kõik kolm lõpureavahetuse juhtumit kummalgi. Tulemus: hidden_files/lisp-uuring/koos-pakk89/tulemus.txt
- **Fact (mõõdetud):** Mõlemas failis on kolm os.replace, mkstemp või fsync esinemist, seega valisid mõlemad agendid aatomilise asenduse tee, mida pakis 88 kumbki ei valinud. Tulemus: hidden_files/lisp-uuring/koos-pakk89/tulemus.txt
- **Logic-deduction:** Kui mõlemad klassid on nimetatud, valib agent tee, mis rahuldab mõlemat korraga (ehita kogu sisu mälus, kirjuta ajutisse faili, asenda aatomiliselt); paki 88 üksiknõue jättis ühe vea-süstimise juhtumi lahti, koos nõue ei jätnud ühtegi.

## 3. Hind: koos on odavam kui summa (vaiksemalt)

- **Fact (mõõdetud):** Koos failid on 181 ja 186 rida, kokku 367; suhe kontrolli 143 on 2,57, osalise kirjutuse klassi suhe pakis 87 oli 2,11, lõpureavahetuse klassi suhe pakis 88 oli 2,40 ja kogu registri nõudel pakis 84 oli 3,19. Tulemus: hidden_files/lisp-uuring/koos-pakk89/tulemus.txt
- **Fact (mõõdetud):** Üksikhindade liitmise ennustus oleks 302 pluss 343 miinus kontroll 143 ehk 502 rida; tegelik koos hind 367 rida on sellest 135 rida väiksem. Tulemus: hidden_files/lisp-uuring/koos-pakk89/tulemus.txt
- **Fact (mõõdetud):** Teise klassi lisahind sõltub järjestusest: lõpureavahetuse klassi peale lisas osalise kirjutuse klass ainult 24 rida kahe faili peale, osalise kirjutuse klassi peale lisas lõpureavahetuse klass 65 rida. Tulemus: hidden_files/lisp-uuring/koos-pakk89/tulemus.txt
- **Fact (mõõdetud):** Ainult koodiridu lugedes on pilt sama: kontroll 119, osalise kirjutuse klass 220, lõpureavahetuse klass 255, koos 300 ehk suhe 2,52, kogu register 410. Tulemus: hidden_files/lisp-uuring/koos-pakk89/tulemus.txt
- **Logic-deduction:** Paki 88 ennustus pidas: ühise tee tõttu ei ole klasside hinnad liidetavad; kallim üksikklass (lõpureavahetus) sisaldas peaaegu kogu teise klassi tee, seega teine klass tuli peaaegu tasuta.
- **Likely:** Hinna põhiosa on tee valik ja selle läbiviimine igas funktsioonis, mitte nõude tekst; kui tee on juba ehitatud, maksab lisaklass ainult kontrolli, et tee seda ka katab.

## 4. Leiutatud käitumine jäi (vaiksemalt ja ausalt)

- **Fact (mõõdetud):** Mõlemad agendid lisasid nõudest kaugemale minevat käitumist: sümbolilingi lahendamise, failiõiguste säilitamise chmod kaudu ja CRLF reavahetuste käsitlemise, kuigi ükski neist ei olnud nõudes ega testides. Tulemus: hidden_files/lisp-uuring/koos-pakk89/koos_a.py
- **Logic-deduction:** Leiutatud äärekäitumine ei kao klasside koos ostmisel; see on nõudeharu püsihind pakkidest 83 kuni 89, sõltumata sellest, mitu klassi nimetatakse.

## 5. Esmaallikas (vaiksemalt)

- **Fact:** Pythoni ametlik dokumentatsioon ütleb, et os.replace nimetab faili ümber, olemasolev sihtfail asendatakse vaikselt ja õnnestumisel on ümbernimetamine aatomiline operatsioon, mis on POSIX nõue. Allikas: https://docs.python.org/release/3.4.4/library/os.html [aste: esmaallikas]
- **Logic-deduction:** Mõlema agendi koos tee on dokumenteeritud mustrite ühendus: sisu mälus ehitamine lõpureavahetuse jaoks ja aatomiline asendus vea kaitseks; kumbki muster ei ole leiutis, ühendus on agendi valik.

## 6. Vastuväited ja piirid (ausalt)

- **Fact (mõõdetud):** Kindlusmärked funktsioonide tasemel: agent A sure 6/6, agent B sure 2/2 ja unsure 4/4; koond pakkidest 55 kuni 89 on sure 330/416 ehk 79,3 protsenti ja unsure 80/112 ehk 71,4 protsenti. Tulemus: hidden_files/lisp-uuring/koos-pakk89/tulemus.txt
- **Logic-deduction:** Kindlus ei eristanud siin midagi, sest kõik läbis kõik; märge on endiselt kirjeldus, mitte värav.
- **Logic-deduction:** Võrdlus ei ole täiesti puhas: iga haru agendid on eri isendid ja nõuete sõnastus erines harude vahel veidi, seega osa hinna vahest võib olla agendi, mitte klassi hind; suund on kolmes harus ühesugune, täpne arv on ühe mõõtmise arv.
- **Theory:** Kui klasside hinnad ei liitu, siis klassi kaupa ostmise järjestus on otsus omaette: osta esimesena klass, mille tee katab kõige rohkem teisi klasse, ja mõõda iga järgmise klassi lisahinda eraldi.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46

## 7. Marguse nurk (julgemalt ja vaiksemalt)

- **Logic-deduction:** Agentruumi reegel täpsustub kolmandat korda: mõõda kontroll, leia kukkumisklassid, osta esimesena laia teega klass, mõõda järgmiste lisahind; pakid 87, 88 ja 89 on selle järjestuse kolm mõõtmist.
- **Theory (julgemalt):** Värava BLOCK valik on sama kujuga: üks BLOCK klass, mille kontrollitee on ühine mitmele klassile, võib olla peaaegu sama odav kui üks klass üksi, ja BLOCK klasside lisamine ühekaupa ilma tee analüüsita maksab rohkem kui koos valimine.
- **Likely:** Järgmine mõõdetav samm ilma otsuseta on süntees pakkidest 87 kuni 89 või kolmas klass samas ülesandes, näiteks samaaegse kirjutuse klass, et näha, kas lisahind jääb väikeseks ka kolmanda klassi korral.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 89 kaart kahe klassi koos hinna kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 87 kuni 89 või kolmas klass samas ülesandes.
- Tõestamata jäi: klassinõuete hinnad teise mudeliperega, kolmanda klassi lisahind ja kas tee-ühik kehtib väljaspool failitöö registrit.
