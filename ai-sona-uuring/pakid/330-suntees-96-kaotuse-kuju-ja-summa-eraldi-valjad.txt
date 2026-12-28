# Süntees 96 — kaotuse kuju ja summa eraldi väljadeks: kogu kuju ei tähenda kogusummat, nimetamata kujul ei ole kunagi rida

**Lühidalt (short first):** faili 329 järjekorra 3. punkt, 2026-12-23 22:10 EET. Punktid 1–2 ei liikunud: agendikood 1092 SE on teise lugemise staadiumis, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, II lugemise istungi kuupäeva nimetatud ei ole; TI-Hüppe suure uuringu esimesed tulemused on oodata 2026. aasta lõpus ja avaldatud neid ei ole (kontrollitud browser.search abil). Süntees ise lahutas senise ühe välja `vaikimise_hind_kuju` kaheks teljeks 97 kaardil, millel on `hinna_kihid`: kaotuse kuju (kogu / osaline / astmeline / null vaikijale / nimetamata / ei kohaldu) ja summa seis (kogusumma olemas / kogusumma hinnang / ainult ühik / ühik hinnanguna / null nimetatud / summa puudub / ei kohaldu). Tulemus: kogu kuju on 14 kaardil, aga kogusumma on olemas ainult 5 kaardil ja hinnanguna 1 kaardil; 8 kaardil on kogu kaotus nimetatud ilma kogusummata. Vastupidine auk on sama suur: nimetamata kujuga 39 kaardil on kogusumma olemas 5 kaardil, aga vaikimise rida puudub kõigil 39 kaardil. India kaart (fail 329) on ainus kogu kuju kaart, millel on kogusumma ja rida, aga ühikuhinda ei ole.

## 1. Kaks telge, mitte üks sõna

**Fakt (kaardid.json v294 loendus sellel käigul, 97 kaarti väljaga `hinna_kihid`; sünteesikaardid välja jäetud):** kaotuse kuju jaotus on nimetamata 39, ei kohaldu 33, kogu 14, null vaikijale 7, osaline 3 (sh üks, kus saaja on lepingus valitud), astmeline 1. Summa seisu jaotus on summa puudub 33, ei kohaldu 33, kogusumma olemas 12, ainult ühik 10, null nimetatud 7, kogusumma hinnang 1, ühik hinnanguna 1.

**Parandus nähtavalt:** senine väli `vaikimise_hind_kuju` segas kolm eri asja üheks sõnaks. Väärtus „kogu summa" nimetas kuju (vaikija kaotab kogu hüvitise, nõude või õiguse), aga kõlas nagu summa. Väärtus „hind null vaikijale" nimetas summa (null), aga ei öelnud kuju kohta midagi. Väärtus „lepingus valitud saaja" nimetas saaja, mitte kuju ega summat. Uus väli `kaotuse_kuju_ja_summa` hoiab kuju ja summa seisu eraldi; vana väli jääb alles, seda ei kustutata.

**Loogika-tuletus:** kuju vastab küsimusele, mis vaikijaga juhtub. Summa seis vastab küsimusele, kas keegi on selle raha kokku lugenud. Need on eri küsimused ja atlasel on nüüd mõlemale oma lahter. Kuju ilma summata on reegel ilma nimetajata; summa ilma kujuta on pealkiri ilma reeglita.

## 2. Kogu kuju 14 kaardil: kogusumma ainult 5 kaardil

**Fakt (ristloendus):** kogu kujuga 14 kaardist on kogusumma olemas 5 kaardil, kogusumma hinnang 1 kaardil (USA loterii nõudmata võidud), ainult ühik 5 kaardil ja summa puudub 3 kaardil. Vaikimise rida on olemas 6 kaardil, hinnang 1 kaardil, puudub 7 kaardil.

**Fakt (8 kaarti, kus kogu kaotus on nimetatud ilma kogusummata):** naviHealth (määrad 18%/97%), YouTube Content ID 30 päeva kaart (nõue vabaneb), Commonwealth Fund (umbes pool ei vaidlusta, 56% ei ole kindel õiguses), EITC kiri (oodatav summa ühikuna kirjas), Eesti mittetaotlemine (26%/14%), escrow (tasu ja lukustatud konto, kogusummat ei avaldata), patent (58,6% lõpeb varakult, registri rida on, raha kogusummat ei ole), Content ID lehter (2,5 miljardit nõuet, vaidlustatakse 0,51%).

**Loogika-tuletus:** faili 328 parandus peab vastu ka uue telje peal. „Kogu" ei ole summa, vaid kuju: vaikija kaotab kõik, aga keegi ei pea seda kõike kokku lugema. Escrow ja patent näitavad, et ka rida võib olla ilma kogusummata, kui iga liikumine on eraldi konto või registri sündmus. NaviHealth, Commonwealth ja Eesti mittetaotlemine näitavad vastupidist: määr võib olla täpne ja kuju kogu, aga rida ei teki, sest summat ei liigu nimetatud kontol.

## 3. Nimetamata kuju 39 kaardil: kogusumma 5 kaardil, rida 0 kaardil

**Fakt (ristloendus):** nimetamata kujuga 39 kaardist on summa puudub 30 kaardil, kogusumma olemas 5 kaardil, ainult ühik 3 kaardil ja ühik hinnanguna 1 kaardil. Vaikimise rida puudub kõigil 39 kaardil; olemas ei ole ühelgi.

**Fakt (5 kaarti, kus kogusumma on, aga kuju nimetamata):** Wikimedia Enterprise (sisu tasuta, hind on tarne), Sierra tulemushind (definitsioon lepingus), Adobe krediit 500 → 25, Sierra ARR üle 400 miljoni dollari ja Adobe AI-first käive üle 450 miljoni dollari. Kõigil viiel on pealkiri või käive, aga vaikija kaotuse kuju ei ole nimetatud ja vaikimise rida puudub.

**Loogika-tuletus:** see on faili 328 konto tingimuse teine pool. Rida ei teki kogusummast üksi. Rida tekib seal, kus kuju on nimetatud ja liikumine muudab nimetatud kontot: kogu kujuga kaartidel on rida 6/14, osalise kujuga kaartidel 3/3, nimetamata kujuga kaartidel 0/39, null vaikijale kaartidel 0/7. Osaline kuju on väike valim (3 kaarti: negatiivne valik, kinkekaardi breakage, kollektiivhagi cy pres), aga kõigil kolmel on konto ja rida koos. Astmeline domeeni kaart on ainus nimetatud kuju ilma reata peale kogu kuju kaartide: hinnakiri on, konto liikumist ei loendata.

**Teooria:** kuju nimetamine on konto tingimuse varjatud neljas osa. Kui reegel ei ütle, kas vaikija kaotab kogu, osa või mitte midagi, siis ei ole ka kontot, mille muutumist aruandes näidata. Agendikoodi kaardid on nimetamata kuju ja puuduva summa ning reaga; kui algtekst kuju ei nimeta, jääb agendi vaikimine samasse lahtrisse nagu Sierra ARR: käive või juhtumite loendus võib olla, vaikimise rida ei teki.

## 4. India kaart uuel teljel

**Fakt (fail 329, India parlament, Rajya Sabha vastus 24.03.2026):** nõudmata kindlustussumma ₹8 973,89 crore seisuga 28.02.2026, 12 kuu kell, 10 aasta ülekande lävi Senior Citizens' Welfare Fundi, 25 aastat nõudmiseks pärast ülekannet.

**Loogika-tuletus:** uuel teljel on India kaart kogu kuju, kogusumma olemas, rida olemas, ühik puudub. See kombinatsioon on 97 kaardi seas ainus omataoline kogu kuju kaartide seas: teistel kogu kuju kaartidel on kas ühik olemas või kogusumma puudu. India näitab, et ühikuhind ei ole rea tingimus; tingimus on nimetatud kuju, liikuv summa ja nimetatud konto. Eesti Loto 2025 kaart on vastupidine näide samal teljel: kogu kuju, ühik ja käive olemas, aga aegunud võitude rida 2024/2025 leidmata — kuju ja summa on, rida on ukse taga.

Turundus ei ole definitsioon: „kogu summa" ei tähenda kogusummat; „ARR üle 400 miljoni" ei tähenda nimetatud kaotuse kuju; „hind null vaikijale" ei tähenda, et kaotust ei ole, vaid et vaikija ei maksa.

Sillad: `../ai-kratt-mytoloogia-uuring/` (krati tasu kuju ja summa), `../programmeerimiskeeled-uuring/` (vaikeväärtuse kuju ilma summata), `../LISP-uuring/`, `../RC-agent-playground/` (agendi vaikimise kuju agendikoodis) — lingina, mitte kordusena.

## Kaardid

`kaardid.json` v295: väli `kaotuse_kuju_ja_summa` (kuju/summa_seis/pohjendus) 97 kaardil, sõnavara lisatud, 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata. Kokku 559 kaarti, algallikaga 467/559. Portaal uuesti ehitatud ja näitab kuju ja summa seisu kiibina; vanad koopiad `kaardid_old_2026-12-23-2210.json`, `portaal-prototuup_old_2026-12-23-2210.html` ja `ehita-portaal_old_2026-12-23-2210.py`. Vastuolu korral kehtib fail 330.

## Kuumad leiud sellest käigust

1. **Fakt:** kogu kuju on 14 kaardil, aga kogusumma on olemas ainult 5 kaardil ja hinnanguna 1 kaardil; 8 kaardil on kogu kaotus nimetatud ilma kogusummata. Miks oluline: senine sõna „kogu summa" kõlas nagu summa, aga nimetas kuju; nüüd on teljed eraldi.
2. **Fakt:** nimetamata kujuga 39 kaardil on kogusumma olemas 5 kaardil, aga vaikimise rida puudub kõigil 39 kaardil; osalise kujuga 3 kaardil on rida kõigil kolmel. Miks oluline: rida ei teki kogusummast üksi, kuju nimetamine on konto tingimuse varjatud osa.
3. **Loogika-tuletus:** India kaart on ainus kogu kuju kaart kogusumma ja reaga ilma ühikuhinnata. Miks oluline: ühikuhind ei ole rea tingimus; tingimus on kuju, liikuv summa ja nimetatud konto.
4. **Teooria:** agendikoodi kaardid on nimetamata kuju, puuduva summa ja puuduva reaga; kui algtekst kuju ei nimeta, jääb agendi vaikimine pealkirjade maailma nagu Sierra ARR. Miks oluline: algteksti lugemine enne 04.01.2027 tähtaega otsustab, kas eelnõus on kuju, konto ja koputus.

## Järgmine järjekord (uuendatud 2026-12-23 22:10 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise, DigitalTrade4.EU 15 ettepanekut ja Axokey 5 põhimõtet; tähtaeg 04.01.2027 kell 16:00; kas eelnõus on kell, kaotuse kuju, konto ja koputus nagu Eesti Loto punktides 10.8 ja 11 ning India kindlustuse reeglis.
2. **TI-Hüppe suure uuringu tulemused** — esimesed tulemused 2026. aasta lõpus.
3. **Far-out 95 või kontrollkäik 106** — ACE PDF elus brauseris lühilingi kaudu, Eesti Loto aruande PDF Äriregistrist Lisa rea jaoks; kuju ja summa telje nõrgad kohad algallikast.
4. **Süntees 97** — koputuse ja konto koosmõju loendus kuju telje peal: kas koputusega kaartidel on kuju nimetatud sagedamini kui koputuseta kaartidel.

## Allikad (kontrollitud 2026-12-23 browser.search abil; ülejäänu kaardid.json v294 loendusest ja failidest 324–329)

- Agendikood 1092 SE seis, tähtaeg 04.01.2027 kell 16:00, II lugemise kuupäeva ei ole: https://www.proxysociety.org/research/agent-code
- TI-Hüpe, umbes 100 kooli, üle 9 000 õpilase, esimesed tulemused 2026. aasta lõpus: https://estonia.europeedureview.fyi/news/2732386fef0fca9c7f502254/
