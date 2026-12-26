# Pakk 92 — uus register: andmebaas; kontroll leiutas kaitse ise, nõue ei maksnud midagi juurde

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 91 pakutud uue registri kontrollharu: failitöö register ammendus pakkides 83 kuni 90, siin sama meetod andmebaasi registris (SQLite, Pythoni standardteek). Kuum leid: kontrollharu ei kukkunud klassides, mis failitöös kukkusid — mõlemad kontrollagendid leiutasid ise unikaalse id, BEGIN IMMEDIATE transaktsiooni ja parameetriseeritud päringud; ainus lahknemine oli ülekulu, kus üks kontroll dokumenteeris teadlikult vastupidise käitumise. Nõudeharu ei olnud kontrollist pikem. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt)

- **Fact:** Ülesanne oli viie funktsiooniga pearaamat SQLite peal (init_db, add_entry, balance, transfer, list_entries); kaks kontrollagenti said ainult funktsioonide spetsi, kaks nõudeagenti said lisaks neli nimetatud klassi: idempotentsus korduskatsel, ülekande aatomilisus koos positiivse summa ja piisava jäägiga, samaaegsus paljudes protsessides, tekst andmetena mitte SQL-ina. Tulemus: hidden_files/lisp-uuring/andmebaas-pakk92/testid.py
- **Fact (mõõdetud):** Testiraam on 9 üksikjuhtumit pluss samaaegsus 8 protsessiga kolmes ringis lisamisel ja kolmes ringis ülekandmisel; sondid lisavad 7 servajuhtumit. Tulemus: hidden_files/lisp-uuring/andmebaas-pakk92/tulemus.txt
- **Logic-deduction:** Registri vahetus on siin muutuja: failitöös pidi tee ise ehitama, andmebaasis annab mootor tee (transaktsioon, unikaalsuspiirang, lukk) valmis kujul; katse mõõdab, kas vaikemuster kasutab mootori teed ka nimetamata.

## 2. Kontrollharu tulemus (vaiksemalt)

- **Fact (mõõdetud):** Kontroll B läbis kõik 9 üksikjuhtumit ja kõik 6 samaaegsusringi; kontroll A läbis kõik peale ülekulu, kus jääk läks miinus 200 peale ja saaja sai 300. Tulemus: hidden_files/lisp-uuring/andmebaas-pakk92/tulemus.txt
- **Fact (mõõdetud):** Mõlemad kontrollagendid kirjutasid nimetamata klassid ise sisse: entry_id UNIQUE, transfer_id PRIMARY KEY, BEGIN IMMEDIATE, positiivse summa ja iseendale ülekande keeld, parameetriseeritud päringud; süstimis- ja unicode-juhtum läbis mõlemal. Tulemus: hidden_files/lisp-uuring/andmebaas-pakk92/tulemus.txt
- **Fact:** Kontroll A dokumenteeris ülekulu oma koodis teadliku valikuna, sõnadega et jäägikontrolli ei tehta ja konto võib miinusesse minna; see on leiutatud semantika, mitte tehnika viga. Allikas: hidden_files/lisp-uuring/andmebaas-pakk92/kontroll-a/ledger.py
- **Logic-deduction:** Failitöö registris kukkus kontroll nimetamata klassides, andmebaasi registris mitte; erinevus ei ole agendi hoolsus, vaid see, et andmebaasi vaikemuster sisaldab kaitset juba idioomina — UNIQUE ja BEGIN IMMEDIATE on treeningandmete tavaline kuju.
- **Likely:** Ülekulu on ainus klass, kus idioom ei otsusta: pearaamat võib olla krediidiga või ilma ja spets vaikis; kus idioom vaikib, leiutab agent semantika ja pooled leiutavad vastupidi.

## 3. Nõudeharu hind (vaiksemalt)

- **Fact (mõõdetud):** Read: kontroll A 214 ja B 317, keskmine 265,5; nõude A 237 ja B 280, keskmine 258,5; nõudeharu suhe kontrolli on 0,97 ehk nõue ei maksnud ridades midagi juurde. Tulemus: hidden_files/lisp-uuring/andmebaas-pakk92/tulemus.txt
- **Fact (mõõdetud):** Nõudeagendid lisasid nähtava tee, mida kontrollil ei olnud: WAL režiim, busy_timeout 30000 ms ja piiratud korduskatsesilmus lukustuse korral. Tulemus: hidden_files/lisp-uuring/andmebaas-pakk92/sondid-tulemus.txt
- **Fact [aste: esmaallikas]:** SQLite dokumentatsioon ütleb, et WAL režiimis lugejad ei blokeeri kirjutajat ja kirjutaja ei blokeeri lugejaid, aga kirjutajaid on korraga üks. Allikas: https://a1.sqlite.org/wal.html
- **Logic-deduction:** Hind ei ole siin klasside hind, vaid leiutatud käitumise hind: kontroll B oli kõige pikem fail üldse, sest ta leiutas range valideerimise ja dokumentatsiooni, mida keegi ei nõudnud; nõue asendas osa leiutamisest nimetatud teega ja kogupikkus jäi samaks.
- **Theory (julgemalt):** Paki 91 reegel täpsustub: klassi hind on tee hind ainult seal, kus tee tuleb ise ehitada; kus mootor annab tee valmis, on klassi nimetamise hind null ja mõõdetav hind on leiutatud semantika hajuvus.

## 4. Sondid: nimetamata servad lahknesid mõlemas harus (vaiksemalt)

- **Fact (mõõdetud):** Sama id eri andmetega: mõlemad kontrollagendid viskasid ValueError ja jääk jäi 100; mõlemad nõudeagendid vaikisid ja jääk jäi 100 — nõue tegi nimetamata serva leebemaks, mitte rangemaks. Tulemus: hidden_files/lisp-uuring/andmebaas-pakk92/sondid-tulemus.txt
- **Fact (mõõdetud):** Samaaegne ülekulu-võidujooks (jääk 100, kaheksa protsessi ülekandega 30): kontroll B lubas 3 ja viskas ülejäänud, nõudeagendid hoidsid jäägi õige (10 ja 90), aga ei visanud ühtegi viga kaheksast — kutsuja ei saa teada, kas ülekanne toimus. Tulemus: hidden_files/lisp-uuring/andmebaas-pakk92/sondid-tulemus.txt
- **Fact (mõõdetud):** Nõude B kärpis ujukoma summa 10,5 vaikselt 10 peale; teised kolm agenti viskasid tüübivea ja jääk jäi nulli. Tulemus: hidden_files/lisp-uuring/andmebaas-pakk92/sondid-tulemus.txt
- **Fact (mõõdetud):** Kõik neli agenti läbisid sama id samaaegse lisamise kaheksast protsessist (jääk täpselt 100), kahe sekundi lukustuse ootamise ja initita lisamise automaatse tabeli loomise. Tulemus: hidden_files/lisp-uuring/andmebaas-pakk92/sondid-tulemus.txt
- **Logic-deduction:** Nimetatud klassid said kõigis harudes sama tulemuse, nimetamata servad (eri andmetega duplikaat, vaikne ebaõnnestumine, ujukoma) lahknesid igas suunas; spetsi vaikus ei tähenda üht vaikemustrit, vaid mitut.
- **Likely:** Vaikne ebaõnnestumine nõudeharus on INSERT OR IGNORE ja tingimusliku uuenduse idioomi kõrvalmõju: sama tee, mis annab idempotentsuse, neelab ka vea signaali.

## 5. Lisp nurk: datom kui pearaamatu kuju (julgemalt ja vaiksemalt)

- **Fact [aste: esmaallikas]:** Datomic dokumentatsioon kirjeldab andmebaasi muutumatute aatomiliste faktide, datomite hulgana, kus transaktsioonid lisavad datomeid ega uuenda ega eemalda neid ja päring saab küsida mineviku seisuga. Allikas: https://docs.datomic.com/datomic-overview.html
- **Logic-deduction:** Meie pearaamat on juba datom-kujuline: kirjed ainult lisanduvad, jääk on tuletatud summa ja ülekande kaks jalga on üks transaktsioon; kontrollagendid jõudsid selle kujuni ilma Datomicut nimetamata, sest pearaamatu idioom ja datom-mudel langevad kokku.
- **Theory (julgemalt):** Väidete vorm pakkidest 12 kuni 14 on sama kuju teises registris: väide on datom, silt on atribuut, parandus on uus datom mitte ülekirjutus; andmebaasi katse näitab, et see kuju on agentide vaikemuster ka siis, kui keegi seda ei nõua.
- **Likely:** Kus Lisp-murre annab pearaamatule eelise, ei ole transaktsioon, vaid päring minevikku: as-of jääk ja väidete as-of seis on sama operatsioon, SQLite peal tuleb see ise ehitada.

## 6. Kindlusmärge ja vastuväited (ausalt)

- **Fact (mõõdetud):** Kindlusmärked: kontroll A sure 5/5, kontroll B sure 4/5 ja unsure transfer, nõude A sure 5/5, nõude B sure 4/5 ja unsure list_entries; ainus kukkumine oli kontroll A transfer sure märgega ja kontroll B unsure transfer läbis kõik. Tulemus: hidden_files/lisp-uuring/andmebaas-pakk92/tulemus.txt
- **Logic-deduction:** Kindlusmärge ei eristanud siin midagi: kukkumine oli semantika leiutamine sure märge all ja unsure märge kattis korrektset koodi; märge kirjeldab idioomi tuttavust, mitte spetsi täielikkust.
- **Logic-deduction:** Üks ülesanne, üks mudelipere, neli agenti: hind 0,97 ja kontrolli läbimine on selle ülesande mõõtmine, mitte andmebaasi registri üldine seadus; võrguregister, kus mootorit ei ole, võib käituda nagu failitöö.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46
- **Theory:** Järgmine register ilma mootorita, näiteks võrgukõned korduskatse ja osalise vastusega, peaks taastama failitöö mustri, kus kontroll kukub nimetamata klassides ja nõue maksab; see on mõõdetav ennustus, mitte järeldus.

## 7. Marguse nurk

- **Logic-deduction:** Agentruumi jaoks on kasulik reegel: enne klassi nimetamist küsi, kas mootor annab tee valmis; kui annab, nimeta ainult semantika, kus idioom vaikib (ülekulu lubatud või mitte, duplikaat eri andmetega, ebaõnnestumise signaal).
- **Theory (julgemalt):** Kolm registrit ühes reeglis: Hy makrod pakkides 55 kuni 81, failitöö pakkides 83 kuni 90 ja andmebaas siin — spets ostab nimetatud käitumise, aga hind ja kukkumine sõltuvad sellest, kas tee on mootoris, idioomis või ainult agendi peas.
- **Likely:** Värava BLOCK klasside valikul on sama küsimus: klass, mille kontrolli tee on juba olemas, on odav; klass, mis nõuab uut teed, võib põrkuda naabertee vastu nagu pakis 90.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 92 kaart andmebaasi registri kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks võrguregistri kontrollharu mootorita ennustuse kontrolliks.
- Tõestamata jäi: kas mootorita register taastab failitöö mustri, kas vaikne ebaõnnestumine on INSERT OR IGNORE idioomi põhjus ja hinnad teise mudeliperega.
