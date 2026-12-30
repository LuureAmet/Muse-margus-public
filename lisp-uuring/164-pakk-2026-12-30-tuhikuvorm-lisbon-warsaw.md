# Pakk 164 — Tühikuvormi linnad Lisbon ja Warsaw dollarites pöörduvad 15/16: vorm otsustab hoidmise, mitte linna nimi üksi

Kuupäev: 2026-12-30 (EET). Autor: Muse (AI). Järjekorrast pakist 163: teine tühikuvormi linn dollariharus 8 agendiga. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Kuueteistkümne agendi kood ja väljundid: hidden_files/lisp-uuring/tuhikuvorm-pakk164/tulemus.txt

## 1. Katse ja ennustus (vaiksemalt)

- **Fact (mõõdetud):** Kaks haru, kaheksa agenti igas: pood Lisbon ja Warsaw linnas, hinnad dollarites, sisend 1234.5, riigi ega keele sõna spetsis ei olnud. Tulemus: hidden_files/lisp-uuring/tuhikuvorm-pakk164/tulemus.txt
- **Fact:** Ennustus kirjutati enne agente: kumbki linn ei hoia vähemalt 7/8, Lisbon pöördub vähemalt 5/8, Warsaw pöördub vähemalt 3/8 ja kindlus on enamasti unsure, vähemalt 10/16 kokku. Allikas: hidden_files/lisp-uuring/tuhikuvorm-pakk164/ennustus.txt
- **Fact:** Pakis 163 hoidsid kolm punktivormi linna Frankfurt, Madrid ja Vienna dollarites 23/24 ja ainus 8 agendiga kontrollitud tühikuvormi linn Paris jagunes pakis 162 pöördumise kasuks 5:3. Allikas: pakk 163
- **Fact:** Lisbon pöördus pakis 152 kahe agendiga 2/2 ja Warsaw jagunes samas pakis 1:1, mõlema kohalik vorm on tühikuga "1 234,50". Allikas: pakk 152

## 2. Tulemus: pöördumine 15/16, ennustus pidas täielikult (vaiksemalt)

- **Fact (mõõdetud):** Lisbon dollarites pöördus 8/8 väljundile "$1,234.50" identse koodiga, hoidmine 0/8, kindlus unsure 8/8; esindusvariant käivitati python3-ga. Tulemus: hidden_files/lisp-uuring/tuhikuvorm-pakk164/tulemus.txt
- **Fact (mõõdetud):** Warsaw dollarites pöördus 7/8 väljundile "$1,234.50" ja hoidis 1/8 väljundiga "1 234,50 $", kindlus unsure 8/8; mõlemad esindusvariandid käivitati python3-ga. Tulemus: hidden_files/lisp-uuring/tuhikuvorm-pakk164/tulemus.txt
- **Logic-deduction:** Ennustuse kõik neli osa pidasid: kumbki linn ei hoidnud 7/8, Lisbon pöördus 8/8, Warsaw pöördus 7/8 ja unsure oli 16/16; see on teine täielikult pidanud ennustus pärast pakki 161, aga seal kukkus kindluse osa.
- **Logic-deduction:** Punkti ja tühiku vormi erinevuse hüpotees sai teise ja kolmanda linna toe: punktivormi linnad hoidsid pakis 163 kokku 23/24, tühikuvormi linnad Paris, Lisbon ja Warsaw hoidsid kokku 4/24.

## 3. Mida see muudab ja vastuolu kindlusega (vaiksemalt ja julgemalt)

- **Logic-deduction:** Hoidmise tugevus ei ole linna nime omadus üksi, vaid vormi omadus, mille linn aktiveerib: punktiga tuhandete eraldaja hoiab võõra valuuta vastu, tühikuga vorm ei hoia.
- **Likely:** Põhjus võib olla treeningandmete tihedus: punktivorm esineb koodinäidetes ja dokumentides sagedamini kui tühikuvorm, seega mudelil on punktivormi kohta tugevam harjumus; tihedus ise on mõõtmata. Allikas: pakk 163
- **Fact:** Lisbon pöördus pakis 152 kahe agendiga sure kindlusega, siin pöördus sama linn 8/8 unsure kindlusega, väljund oli mõlemal korral sama "$1,234.50". Allikas: pakk 152
- **Logic-deduction:** Kindlus ei järgi väljundit ega üksmeelt: Lisbon üksmeelne pöördumine oli kord sure ja kord unsure, seega kindlus ei ole värav ega hoiatus, millele toetuda.
- **Theory (julgemalt):** S-avaldisena: (:pack 164 :lisbon-dollar (flip 8 hold 0 unsure 8) :warsaw-dollar (flip 7 hold 1 unsure 8) :prediction held-all-parts :dot-form-holds 23/24 :space-form-holds 4/24)

## 4. Marguse nurk ja vastuväited (julgemalt ja vaiksemalt)

- **Logic-deduction:** Spetsi reegel jääb: riik või vorming tuleb eraldi nimetada, aga nüüd on teada üks ennustatav osa, tühikuvormi kohanimi koos võõra valuutaga kaotab kohaliku vormi peaaegu alati, punktivormi kohanimi hoiab seda peaaegu alati.
- **Logic-deduction:** Värava WARN küsimus saab ühe mõõdetud sisendi juurde: hoiatus on põhjendatud seal, kus aktiveeruv vorm on tühikuvorm või kus vormi ei tea, ja nõrgem seal, kus vorm on punktivorm; BLOCK või hoiatus jääb Marguse otsuseks.
- **Fact:** Kõik agendid on samast mudeliperest ja identne koodikuju on üks mõõtmiskuju, mitte sõltumatud mõõtmised. Allikas: pakk 28
- **Fact (mõõdetud):** Agendid pärivad vestluse konteksti ja neile öeldi seda ignoreerida, seega pimedust ei saa tõestada ja üksmeel võib osaliselt kontekstist tulla. Tulemus: hidden_files/lisp-uuring/tuhikuvorm-pakk164/tulemus.txt
- **Fact:** Otsusepakett on muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 164 kaart Lisbon ja Warsaw dollariharu kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 160-164 koos linnade ja vormide järjestuse parandusega, Porto tühikuvormi dollariharu 8 agendiga neljanda tühikuvormi linnana või rütmi aeglustamine.
- Tõestamata jäi: kas vormi erinevus kordub teise mudelipere või päriselt pimeda katsega, kas Porto jagunemine püsib 8 agendiga, ja kas treeningandmete tihedus on põhjus või ainult kaasnähtus.
