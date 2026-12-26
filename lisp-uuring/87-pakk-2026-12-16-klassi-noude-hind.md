# Pakk 87 — klassi kaupa nõude hind: nõue ostab täpselt nimetatud klassi, kolmandiku odavamalt

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 86 pakutud mõõtmine: sama failitöö ülesanne nagu pakis 84, aga nõue ainult osalise kirjutuse klassile, mitte kogu registrile. Kuum leid: klassinõue ostis täpselt nimetatud klassi ja mitte midagi muud — mõlemad agendid läbisid kõik kuus vea-süstimise juhtumit, mõlemad kukkusid ainsas nimetamata klassis (lõpureavahetuse säilimine), ja hind oli 2,11 korda kontrolli pikkus kogu registri nõude 3,19 vastu ehk kolmandiku odavam. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt)

- **Fact (mõõdetud):** Kaks agenti kirjutasid samad kuus Pythoni failifunktsiooni nagu pakis 84 (save_records, update_setting, append_unique, replace_first, merge_json_files, write_sorted_unique) põhikirjelduse ja ühe lisanouega: vea korral jääb sihtfail baitidena samaks ja viga levib; järjekorda, lõpureavahetust, duplikaate ega tühja sisendit nõudes ei nimetatud. Tulemus: hidden_files/lisp-uuring/klassnoude-pakk87/tulemus.txt
- **Fact (mõõdetud):** Mõõtmine kasutas paki 84 varjatud teste muutmata kujul, 15 juhtumit, neist kuus vea-süstimist. Tulemus: hidden_files/lisp-uuring/klassnoude-pakk87/testid.py
- **Logic-deduction:** Ainus muudetud tingimus paki 84 nõudeharu vastu on nõude ulatus: üks nimetatud klass kogu registri komplekti asemel, seega hinna ja tulemuse vahe on ulatuse hind.

## 2. Tulemus: ostetud täpselt nimetatud klass (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad klassinõude agendid läbisid 14/15 juhtumit; ainus kukkumine mõlemal oli append_unique lõpureavahetuse säilimine, mida nõue ei nimetanud. Tulemus: hidden_files/lisp-uuring/klassnoude-pakk87/tulemus.txt
- **Fact (mõõdetud):** Kõik kuus vea-süstimise juhtumit läbisid mõlemad agendid, 12/12; paki 84 kontroll läbis samadest kuuest kolm agendi kohta ja kaotas originaali kolmes kohas. Tulemus: hidden_files/lisp-uuring/klassnoude-pakk87/tulemus.txt
- **Fact (mõõdetud):** Mõlemad klassinõude agendid kasutasid sama teed nagu paki 84 nõudeharu: sisu valmistatakse ette enne sihtfaili puudutamist, ajutine fail samas kaustas, fsync ja os.replace. Tulemus: hidden_files/lisp-uuring/klassnoude-pakk87/klass_a.py
- **Logic-deduction:** Nõue ei leki kõrvalklassi: nimetamata lõpureavahetuse klass jäi täpselt kontrollharu tasemele, kuigi nimetatud klass paranes täielikult; nõude kasu piir on nõude teksti piir.
- **Logic-deduction:** See on paki 86 reegli teine pool mõõdetuna: klassi nimetamine ei nõrgenda nimetatud klassi kaitset, see jätab ainult nimetamata klassid ostmata.

## 3. Hind (vaiksemalt)

- **Fact (mõõdetud):** Klassinõude failid on 157 ja 145 rida, kokku 302; paki 84 kontroll 72 ja 71 ehk kokku 143, kogu registri nõue 234 ja 222 ehk kokku 456. Tulemus: hidden_files/lisp-uuring/klassnoude-pakk87/tulemus.txt
- **Fact (mõõdetud):** Pikkuse suhe kontrolli on klassinõudel 2,11 ja kogu registri nõudel 3,19; klassinõue on kogu registri nõudest 33,8 protsenti lühem. Tulemus: hidden_files/lisp-uuring/klassnoude-pakk87/tulemus.txt
- **Fact (mõõdetud):** Leiutatud äärekäitumine ei kadunud klassinõudega: mõlemad agendid lisasid failiõiguste säilitamise ja üks sümbolilingi lahendamise, mida nõue ei küsinud. Tulemus: hidden_files/lisp-uuring/klassnoude-pakk87/klass_b.py
- **Logic-deduction:** Klassi kaupa nõue on odavam, aga mitte odav: aatomilise kirjutuse tee ise maksab kahekordse pikkuse ka siis, kui nõue on üks lause, sest tee tuleb iga funktsiooni juurde ehitada.
- **Likely:** Hinna põhiosa on tee, mitte nõude tekst: üks klass maksis 2,11 ja kõik klassid 3,19, seega lisaklasside hind on väiksem kui esimese klassi hind; see on üks mõõtmine ühe ülesandega.

## 4. Vastuväited ja piirid (ausalt)

- **Fact (mõõdetud):** Kindlusmärked funktsioonide tasemel: agent A sure 3/3 ja unsure 2/3, agent B sure 5/6; koond pakkidest 55 kuni 87 on sure 315/400 ehk 78,8 protsenti ja unsure 72/104 ehk 69,3 protsenti. Tulemus: hidden_files/lisp-uuring/klassnoude-pakk87/tulemus.txt
- **Logic-deduction:** Kindlus ei ole värav ka siin: agent B ainus kukkumine oli sure märgega ja agent A unsure märge nimetas täpselt kukkunud funktsiooni, aga üks juhtum ei tee märget reegliks.
- **Logic-deduction:** Varjatud testid ja nõue on sama autori kirjutatud, seega nimetatud klassi täielik läbimine võib osaliselt olla testi ja nõude sama kuju; nimetamata klassi kukkumine mõlemal on sellest hoolimata mõõdetud piir.
- **Theory:** Kui klassid tuleb ükshaaval avastada kontrollharu kukkumiste kaudu, maksab iga klass oma mõõtmistsükli; kogu registri nõue ostab ka klassid, mida keegi ei ole veel nimetanud, ja see on tema ainus eelis klassinõude ees.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46

## 5. Marguse nurk (julgemalt ja vaiksemalt)

- **Logic-deduction:** Agentruumi ja väidete vormi reegel saab nüüd hinnasildi: iga nõue kannab klassi nime, kontrollharu tulemust ja pikkuse suhet, ning nimetamata klassi kaitset ei tohi eeldada.
- **Theory (julgemalt):** Värava BLOCK kuju on sama valik: klassi kaupa BLOCK ostab nimetatud klassi kaitse kolmandiku odavamalt kui kogu atlase BLOCK, aga iga nimetamata klass jääb lahti, kuni kontrollharu selle paljastab.
- **Likely:** Järgmine mõõdetav samm ilma otsuseta on teine klass samas ülesandes, näiteks ainult lõpureavahetuse nõue, et näha, kas teise klassi hind on esimesest väiksem nagu hinna jaotus ennustab.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 87 kaart klassi kaupa nõude hinna kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks teise klassi hind samas ülesandes.
- Tõestamata jäi: klassinõude hind teise mudeliperega, lisaklassi hind ja kas nimetamata klasside avastamise tsükkel maksab kokku rohkem kui kogu registri nõue.
