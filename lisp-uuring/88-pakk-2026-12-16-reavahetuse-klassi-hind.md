# Pakk 88 — teise klassi hind: lõpureavahetuse nõue oli kallim kui osalise kirjutuse nõue ja kattis nimetamata klassi peaaegu ära

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 87 pakutud mõõtmine: sama failitöö ülesanne, nõue ainult lõpureavahetuse klassile, et näha, kas teise klassi hind on esimesest väiksem. Kuum leid: ei olnud. Lõpureavahetuse klass maksis 2,40 korda kontrolli pikkuse osalise kirjutuse klassi 2,11 vastu, ja peaaegu kogu nimetamata osalise kirjutuse klass tuli kaasa tasuta, sest lõpureavahetuse säilitamine sunnib peale tee, kus kogu sisu valmistatakse ette enne sihtfaili avamist. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt)

- **Fact (mõõdetud):** Kaks agenti kirjutasid samad kuus Pythoni failifunktsiooni nagu pakkides 84 ja 87 (save_records, update_setting, append_unique, replace_first, merge_json_files, write_sorted_unique) põhikirjelduse ja ühe lisanouega: olemasoleva faili lõpureavahetuse olemasolu või puudumine säilib täpselt igas funktsioonis, mis olemasolevat sisu muudab; vea korral säilimist, järjekorda, duplikaate ega tühja sisendit nõudes ei nimetatud. Tulemus: hidden_files/lisp-uuring/reavahetus-pakk88/tulemus.txt
- **Fact (mõõdetud):** Mõõtmine kasutas paki 84 varjatud teste muutmata kujul, 15 juhtumit, neist kolm lõpureavahetuse ja kuus vea-süstimise juhtumit. Tulemus: hidden_files/lisp-uuring/reavahetus-pakk88/testid.py
- **Logic-deduction:** Paki 87 peegelkatse: seal osteti osalise kirjutuse klass ja lõpureavahetus jäi ostmata, siin osteti lõpureavahetuse klass ja osaline kirjutus jäi nimetamata; kahe katse võrdlus näitab, kas klasside hinnad ja lekked on sümmeetrilised.

## 2. Tulemus: nimetamata klass tuli peaaegu tasuta kaasa (vaiksemalt)

- **Fact (mõõdetud):** Agent A läbis 15/15 ja agent B 14/15 juhtumit; kõik kolm lõpureavahetuse juhtumit läbisid mõlemad, 6/6. Tulemus: hidden_files/lisp-uuring/reavahetus-pakk88/tulemus.txt
- **Fact (mõõdetud):** Nimetamata vea-süstimise kuuest juhtumist läbis agent A kõik kuus ja agent B viis; ainus kukkumine oli agent B update_setting serialiseerimatu väärtusega, kus json.dumps kutsuti pärast sihtfaili avamist kirjutamiseks. Tulemus: hidden_files/lisp-uuring/reavahetus-pakk88/reavahetus_b.py
- **Fact (mõõdetud):** Kummaski failis ei ole ühtegi os.replace, mkstemp ega fsync esinemist, seega osalise kirjutuse kaitse ei tulnud aatomilise asenduse teest. Tulemus: hidden_files/lisp-uuring/reavahetus-pakk88/tulemus.txt
- **Logic-deduction:** Leke on asümmeetriline: paki 87 osalise kirjutuse nõue ei aidanud lõpureavahetust üldse, aga lõpureavahetuse nõue aitas osalist kirjutust peaaegu täielikult, sest selle nõude tee (loe olemasolev sisu, ehita kogu uus sisu mälus, kirjuta ühe korraga) on sama tee, mis vea korral originaali säilitab.
- **Logic-deduction:** Klass ei ole sõltumatu ühik: nõude kasu piir ei ole alati nõude teksti piir, nagu pakk 87 näitas, vaid tee piir; üks klass võib teise klassi tee kaasa tuua ja teine mitte.

## 3. Hind: teine klass oli kallim (vaiksemalt)

- **Fact (mõõdetud):** Lõpureavahetuse failid on 159 ja 184 rida, kokku 343; suhe kontrolli 143 on 2,40, osalise kirjutuse klassi suhe pakis 87 oli 2,11 ja kogu registri nõudel 3,19. Tulemus: hidden_files/lisp-uuring/reavahetus-pakk88/tulemus.txt
- **Fact (mõõdetud):** Ainult koodiridu lugedes (tühjad ja kommentaarid välja) on suhted samas järjekorras: kontroll 119, osalise kirjutuse klass 220 ehk 1,85, lõpureavahetuse klass 255 ehk 2,14, kogu register 410 ehk 3,45. Tulemus: hidden_files/lisp-uuring/reavahetus-pakk88/tulemus.txt
- **Fact (mõõdetud):** Mõlemad agendid leiutasid nõudest kaugemale mineva käitumise: CRLF ja CR reavahetuste käsitlemise, kuigi nõue rääkis ainult lõpureavahetuse olemasolust või puudumisest. Tulemus: hidden_files/lisp-uuring/reavahetus-pakk88/reavahetus_a.py
- **Logic-deduction:** Paki 87 ennustus, et lisaklasside hind on esimese klassi hinnast väiksem, ei pidanud klasside järjestust vahetades: hind sõltub sellest, mitut funktsiooni klass puudutab ja kui palju äärekäitumist agent juurde leiutab, mitte klassi järjekorrast.
- **Likely:** Lõpureavahetuse klass puudutab iga funktsiooni eraldi (igaüks peab olemasoleva faili lõppu kontrollima), osalise kirjutuse klass lahendati ühe ühise abifunktsiooniga; see on üks mõõtmine ühe ülesandega.

## 4. Esmaallikas (vaiksemalt)

- **Fact:** Pythoni ametlik io dokumentatsioon ütleb, et teksti-I/O teeb kodeerimise ja platvormi reavahetuste teisendamise läbipaistvaks, binaarne I/O ei tee mingit reavahetuste teisendust. Allikas: https://docs.python.org/3/library/io.html [aste: esmaallikas]
- **Logic-deduction:** Mõlemad agendid kasutasid newline parameetrit või baiditaseme lugemist, et teisendus välja lülitada; nõue sundis nad dokumenteeritud vaikekäitumise vastu töötama, ja see töö on hinna osa.

## 5. Vastuväited ja piirid (ausalt)

- **Fact (mõõdetud):** Kindlusmärked funktsioonide tasemel: agent A sure 2/2 ja unsure 4/4, agent B sure 5/6; koond pakkidest 55 kuni 88 on sure 322/408 ehk 78,9 protsenti ja unsure 76/108 ehk 70,4 protsenti. Tulemus: hidden_files/lisp-uuring/reavahetus-pakk88/tulemus.txt
- **Logic-deduction:** Kindlus ei ole värav ka siin: ainus kukkumine oli sure märgega ja kõik unsure märked läbisid, aga üks juhtum ei tee märget reegliks.
- **Logic-deduction:** Nõude sõnastus oli siin laiem kui pakis 87 (iga funktsioon, mis olemasolevat sisu muudab), seega osa hinna vahest võib olla sõnastuse, mitte klassi enda hind; võrdlus ei ole täiesti puhas.
- **Theory:** Kui üks klass toob teise klassi tee tasuta kaasa, siis klasside kaupa ostmine ei ole alati odavaim järjestus: õige esimene klass võib katta kaks klassi ühe hinnaga, vale esimene klass jätab teise täishinnaga ostmata.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46

## 6. Marguse nurk (julgemalt ja vaiksemalt)

- **Logic-deduction:** Agentruumi reegel täpsustub: enne klassi kaupa nõude lisamist tuleb küsida, millise tee nõue peale sunnib ja millised teised klassid sama tee peal juba kaetud on; tee on ühik, mitte klassi nimi.
- **Theory (julgemalt):** Värava BLOCK valik on sama kujuga: üks hästi valitud BLOCK klass, mille kontrollitee on ühine, võib katta mitu nimetamata klassi, ja klassi kaupa BLOCK ei ole automaatselt kolmandiku odavam, nagu pakk 87 arvas.
- **Likely:** Järgmine mõõdetav samm ilma otsuseta on kahe klassi koos ostmine samas ülesandes, et näha, kas koos hind on väiksem kui kahe klassi hindade summa, nagu ühise tee argument ennustab.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 88 kaart teise klassi hinna kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks kahe klassi koos hind samas ülesandes.
- Tõestamata jäi: klassinõuete hinnad teise mudeliperega, kahe klassi koos hind ja kas tee-ühik kehtib väljaspool failitöö registrit.
