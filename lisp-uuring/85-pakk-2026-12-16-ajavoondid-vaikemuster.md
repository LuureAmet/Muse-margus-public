# Pakk 85 — ajavööndid: vaikemuster kukub lünga peal, mitte kogu registris

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 84 pakutud katse: uus klass, kus kontrollharu võib mõõdetult kukkuda, ajavööndite teisendus. Kuum leid: kontrollharu kukkus ainult ühes klassis, olematu kohaliku aja vaikne teisendamine, ja nõudeharu parandas selle; ülejäänud ajavööndiloogika, sealhulgas kahetähenduslik aeg ja igapäevane ajakava, oli kontrollis juba õige. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt)

- **Fact (mõõdetud):** Neli agenti kirjutasid kuus Pythoni ajavööndifunktsiooni (local_to_utc, add_wall_days, elapsed_hours, next_occurrence, convert_between, daily_series): kaks kontrollharus ainult põhikirjeldusega, kaks nõudeharus täieliku nõudekomplektiga (olematu aeg tõstab ValueError, fold valib kahetähendusliku aja, seinakella aritmeetika, tegelik möödunud aeg, lüngapäeva nihe). Tulemus: hidden_files/lisp-uuring/ajavoond-pakk85/tulemus.txt
- **Fact (mõõdetud):** Varjatud testid olid 19 juhtumit Europe/Tallinn 2026 üleminekute peal: kevadine lünk 29. märtsil 03:00 kuni 03:59 ja sügisene kordus 25. oktoobril 03:00 kuni 03:59. Tulemus: hidden_files/lisp-uuring/ajavoond-pakk85/tulemus.txt
- **Logic-deduction:** See on pakkide 83 ja 84 tsükli kolmas register: andmetöötluses oli vaikemuster õige, failitöös vale, ajavööndites tuleb klassi piir mõõta, mitte eeldada.

## 2. Tulemus: üks kukkumisklass (vaiksemalt)

- **Fact (mõõdetud):** Kontrollharu läbis 13/19 ja 15/19 juhtumit, nõudeharu 19/19 ja 19/19; funktsioonide tasemel kontroll 2/6 ja 2/6, nõue 6/6 ja 6/6. Tulemus: hidden_files/lisp-uuring/ajavoond-pakk85/tulemus.txt
- **Fact (mõõdetud):** Mõlemad kontrollagendid teisendasid olematu aja 2026-03-29T03:30 vaikselt UTC ajaks 01:30Z nii local_to_utc kui convert_between funktsioonis, vea asemel. Tulemus: hidden_files/lisp-uuring/ajavoond-pakk85/tulemus.txt
- **Fact (mõõdetud):** Mõlemad kontrollagendid andsid add_wall_days lüngatulemuseks olematu seinaaja 03:30 nihkega +02:00, nõutud 04:30 nihkega +03:00 asemel. Tulemus: hidden_files/lisp-uuring/ajavoond-pakk85/tulemus.txt
- **Logic-deduction:** Kukkumisklass on täpselt üks: olematu kohaliku aja käsitlemine; see on vaikne viga samas klassis nagu paki 84 osaline kirjutus, tulemus näeb õige välja ja andmed on valed.
- **Logic-deduction:** Nõude mõju on mõõdetud samamoodi nagu pakis 84: sama ülesanne, sama mudelipere, ainus vahe spetsis, ja kukkumisklass kadus mõlemal nõudeagendil.

## 3. Kus kontroll oli juba õige (vaiksemalt ja ausalt)

- **Fact (mõõdetud):** Kahetähendusliku aja fold valiku, next_occurrence ja daily_series läbisid mõlemad kontrollagendid ka ilma nõudeta, sealhulgas lüngapäeva ja korduspäeva juhtumid. Tulemus: hidden_files/lisp-uuring/ajavoond-pakk85/tulemus.txt
- **Fact (mõõdetud):** Üks kontrollagent arvutas elapsed_hours seinaaja vahena, 4,0 tundi mõlemal üleminekul tegeliku 3,0 ja 5,0 asemel, teine kontrollagent arvutas UTC kaudu õigesti. Tulemus: hidden_files/lisp-uuring/ajavoond-pakk85/tulemus.txt
- **Logic-deduction:** Möödunud aja klass jagunes kontrollis pooleks, seega see ei ole registri vaikemuster, vaid ühe agendi tee valik; lünga klass kukkus mõlemal, see on vaikemuster.
- **Logic-deduction:** Igapäevane ajakava lüngapäeval läks kontrollis õigeks kogemata: olematu 03:30 nihkega +02:00 annab sama UTC hetke kui nihutatud 04:30 nihkega +03:00, seega õige vastus ei tõesta õiget käsitlust.

## 4. Nõude hind ja esmaallikas (vaiksemalt)

- **Fact (mõõdetud):** Nõudeharu failid on 123 ja 114 rida kontrolli 61 ja 59 rea vastu, umbes kaks korda pikemad. Tulemus: hidden_files/lisp-uuring/ajavoond-pakk85/tulemus.txt
- **Fact:** Pythoni zoneinfo dokumentatsioon ütleb, et fold=0 kasutab ülemineku eelset ja fold=1 ülemineku järgset nihet kahetähenduslikel aegadel. Allikas: https://docs.python.org/release/3.9.20/library/zoneinfo.html [aste: esmaallikas]
- **Logic-deduction:** Standardteek ei tõsta olematu aja peal viga, seega vaikne teisendamine on teegi vaikemuster, mille mudel kopeerib; nõue peab selle vaikimisi käitumise sõnaselgelt üle kirjutama.
- **Likely:** Sama vaikne lünk on igas keeles, kus kohaliku aja konstruktor viga ei tõsta, sealhulgas Lisp murretes ilma ajavööndi teegita; see on üks mõõtmine ühe mudeliperega.

## 5. Kindlus ja vastuväited (ausalt)

- **Fact (mõõdetud):** Kindlusmärked funktsioonide tasemel: sure 14/22 läbis täielikult, unsure 2/2 läbis; kontrolli unsure märked olid just neil funktsioonidel, mis läbisid. Tulemus: hidden_files/lisp-uuring/ajavoond-pakk85/tulemus.txt
- **Fact:** Koond pakkidest 55 kuni 85 on sure 307/391 ja unsure 70/101, paki 84 koondile selle paki märked lisatuna. Allikas: pakk 84
- **Logic-deduction:** Kindlus ei ennustanud kukkumist ka siin: lünga klassi kirjutasid mõlemad kontrollagendid sure märgega.
- **Logic-deduction:** Kolme registri muster on nüüd mõõdetud: nõue on kaitse ainult klassis, kus kontroll kukub mõlemal agendil; ühe agendi kukkumine on tee valik, mitte vaikemuster.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46

## 6. Marguse nurk ja julgemalt

- **Logic-deduction:** Agentruumi spetsi reegel saab täpsema kuju: nõue lisatakse klassile, kus kontroll kukub mõlemal agendil, ja klassi nimi kirjutatakse nõudesse, mitte kogu registri nõuded korraga.
- **Theory (julgemalt):** Väidete vormi aste ja Likely kandidaadid on sama kujuga nõuded: nende kasu tuleb mõõta klassi kaupa kontrollharuga, enne kui need väravasse BLOCK kujul lähevad.
- **Theory (julgemalt):** Ajavööndi lünk on väidete vormi analoog: olematu aeg on nagu Fact väide ilma allikata, konstruktor laseb selle vaikimisi läbi ja ainult sõnaselge nõue tõstab vea.
- **Likely:** Järgmine samm ilma otsuseta on süntees pakkidest 82 kuni 85, mis sulgeb kolme registri tsükli üheks reegliks.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 85 kaart ajavööndite vaikemustri katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 82 kuni 85.
- Tõestamata jäi: nõudekomplekti mõju teise mudeliperega ja kas lünga klass kukub ka teistes keeltes samamoodi.
