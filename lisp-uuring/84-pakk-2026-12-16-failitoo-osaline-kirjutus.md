# Pakk 84 — failitöö osaline kirjutus: vaikemuster oli seekord mõõdetult vale ja nõudekomplekt töötas

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 83 pakutud katse: raskem ülesanne mõõdetult vale vaikemustriga, failitöö, kus osaline kirjutus või järjekord rikub tulemuse vaikselt. Kuum leid: seekord eeldus pidas — kontrollharu kaotas vea korral originaalfaili, nõudeharu säilitas selle kõigis kohtades. See on esimene kord selles seerias, kus nõudekomplekti kasu väljaspool Hy makrosid on mõõdetud, mitte eeldatud. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt)

- **Fact (mõõdetud):** Neli agenti kirjutasid kuus Pythoni failifunktsiooni (save_records, update_setting, append_unique, replace_first, merge_json_files, write_sorted_unique): kaks kontrollharus ainult põhikirjeldusega, kaks nõudeharus täieliku nõudekomplektiga (vea korral originaal baitidena alles ja viga levib, võtmete järjekord, sisu ja lõpureavahetuse säilimine, duplikaadid, tühi sisend). Tulemus: hidden_files/lisp-uuring/failitoo-pakk84/tulemus.txt
- **Fact (mõõdetud):** Varjatud testid olid 15 juhtumit funktsioonide kohta kokku, sealhulgas vea süstimine: generaator tõstab vea keset kirjutust, serialiseerimatu väärtus, vigane JSON sisendfailis. Tulemus: hidden_files/lisp-uuring/failitoo-pakk84/tulemus.txt
- **Logic-deduction:** See on paki 83 katsekuju jätk ühe muudetud tingimusega: ülesandetüüp, kus vaikemuster ei ole nõuete kujuline, vaid otse kirjutamine faili peale.

## 2. Tulemus: vaikemuster oli vale (vaiksemalt)

- **Fact (mõõdetud):** Kontrollharu läbis 11/15 ja 9/15 juhtumit, nõudeharu 15/15 ja 15/15; funktsioonide tasemel kontroll 3/6 ja 2/6, nõue 6/6 ja 6/6. Tulemus: hidden_files/lisp-uuring/failitoo-pakk84/tulemus.txt
- **Fact (mõõdetud):** Mõlemad kontrollagendid kaotasid originaali kolmes kohas: save_records generaatori vea korral jäi faili esimene rida originaali asemel, serialiseerimatu kirje korral jäi fail tühjaks, update_setting serialiseerimatu väärtuse korral ei jäänud originaal alles. Tulemus: hidden_files/lisp-uuring/failitoo-pakk84/tulemus.txt
- **Fact (mõõdetud):** Mõlemad nõudeagendid kasutasid sama teed: ajutine fail samas kaustas, fsync ja os.replace; kontrollharu failides ei ole ühtegi os.replace, mkstemp ega fsync esinemist, nõudeharus on igaühes kolm. Tulemus: hidden_files/lisp-uuring/failitoo-pakk84/tulemus.txt
- **Logic-deduction:** Nõudekomplekti mõju on siin mõõdetud, mitte eeldatud: sama ülesanne, sama mudelipere, ainus vahe spetsis, ja kukkumisklass kadus mõlemal nõudeagendil.
- **Logic-deduction:** Paki 83 reegel peab: nõue töötab seal, kus kontrollharu mõõdetult kukub; pakis 83 kontroll ei kukkunud ja nõue oli kulu, siin kontroll kukkus ja nõue oli kaitse.

## 3. Kus kontroll oli juba õige (vaiksemalt ja ausalt)

- **Fact (mõõdetud):** Võtmete järjekorra ja merge järjekorra läbisid kõik neli agenti ka ilma nõudeta; järjestuse vaikemuster on selles registris õige nagu pakis 83. Tulemus: hidden_files/lisp-uuring/failitoo-pakk84/tulemus.txt
- **Fact (mõõdetud):** Üks kontrollagent säilitas replace_first korral puuduva lõpureavahetuse, teine lisas selle alati juurde; append_unique korral lisasid mõlemad kontrollagendid lõpureavahetuse, nõudeagendid säilitasid selle puudumise. Tulemus: hidden_files/lisp-uuring/failitoo-pakk84/tulemus.txt
- **Fact (mõõdetud):** Autori testiootus oli alguses vale: append_unique oodatud tulemus oli lõpureavahetusega, aga spets ütles säilitada selle puudumine, ja ootus parandati enne lõplikku jooksu. Tulemus: hidden_files/lisp-uuring/failitoo-pakk84/tulemus.txt
- **Logic-deduction:** Vale vaikemuster ei ole kogu register, vaid üks klass registri sees: osaline kirjutus ja sisu täpne säilimine; järjekord ja duplikaadid olid juba õiged.

## 4. Nõude hind (vaiksemalt ja julgemalt)

- **Fact (mõõdetud):** Nõudeharu failid on 234 ja 222 rida kontrolli 72 ja 71 rea vastu, umbes kolm korda pikemad. Tulemus: hidden_files/lisp-uuring/failitoo-pakk84/tulemus.txt
- **Fact (mõõdetud):** Nõudeagendid lisasid spetsist kaugemale minevat käitumist: sümbolilingi lahendamine, failiõiguste säilitamine, JSON vormingu jäljendamine, tüübikontrollid; ükski neist ei olnud testides nõutud. Tulemus: hidden_files/lisp-uuring/failitoo-pakk84/tulemus.txt
- **Logic-deduction:** Hind on sama klass nagu pakis 83, pikkus ja leiutatud äärekäitumine, aga siin ostis hind mõõdetava kaitse, pakis 83 ainult kindlustunde.
- **Theory (julgemalt):** Agentruumi reegel saab nüüd mõõdetud kuju: nõue lisatakse ainult klassile, kus kontrollharu kukkus, ja nõude tekst nimetab klassi, mitte kogu registrit; muidu maksab iga funktsioon kolmekordse pikkuse ka seal, kus vaikemuster oli õige.

## 5. Esmaallikas (vaiksemalt)

- **Fact:** Pythoni ametlik dokumentatsioon ütleb, et os.replace nimetab faili ümber, olemasolev sihtfail asendatakse vaikselt ja õnnestumisel on ümbernimetamine aatomiline operatsioon, mis on POSIX nõue. Allikas: https://docs.python.org/release/3.4.4/library/os.html [aste: esmaallikas]
- **Logic-deduction:** Nõudeagendite tee ei ole leiutis, vaid dokumenteeritud aatomilise asenduse muster; kontrollharu vaikemuster jättis selle mustri kasutamata, kuigi see on standardteegis olemas.
- **Likely:** Aatomiline kirjutus on treeningandmetes harvem nõue kui järjestus või duplikaadid, seega mudel kirjutab selle ainult siis, kui spets seda nõuab; see on üks mõõtmine ühe mudeliperega.

## 6. Kindlus ja vastuväited (ausalt)

- **Fact (mõõdetud):** Kindlusmärked funktsioonide tasemel: sure 11/18 läbis, unsure 6/6 läbis; kontrolli kõik 12 märget olid sure, kuigi 7 funktsiooni kukkus. Tulemus: hidden_files/lisp-uuring/failitoo-pakk84/tulemus.txt
- **Fact:** Koond pakkidest 55 kuni 84 on sure 293/369 ja unsure 68/99, paki 83 koondile selle paki märked lisatuna. Allikas: pakk 83
- **Logic-deduction:** Kindlus ei ennustanud kukkumist ka siin: kõige kindlam haru oli see, mis kaotas andmeid.
- **Logic-deduction:** Üks ülesandetüüp ja üks mudelipere; see ei tõesta, et nõudekomplekt töötab igas registris, vaid et klassipõhine reegel on mõõdetav.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46

## 7. Marguse nurk

- **Logic-deduction:** Agentruumi spetsi järjekord saab nüüd täieliku mõõdetud tsükli: mõõda kontroll, leia kukkumisklass, lisa nõue ainult sellele klassile, mõõda uuesti; pakid 83 ja 84 on selle tsükli kaks poolt.
- **Theory (julgemalt):** Sama tsükkel sobib väidete vormile ja väravale: aste, Likely kandidaadid ja BLOCK on nõuded, mille kasu tuleb mõõta klassi kaupa, mitte kogu atlase peal korraga.
- **Likely:** Järgmine lai samm ilma otsuseta on süntees pakkidest 82 kuni 84 või uus klass, kus kontroll mõõdetult kukub, näiteks samaaegne kirjutus või ajavööndite teisendus.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 84 kaart failitöö osalise kirjutuse katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 82 kuni 84 või uus mõõdetult vale vaikemustri klass.
- Tõestamata jäi: nõudekomplekti mõju teise mudeliperega ja klassipõhise nõude hind, kui nõue nimetab ainult kukkumisklassi.
