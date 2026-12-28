# Süntees 95 — hinna kolm kihti 95 kaardil: nimetatud 16 seas on vaikimise rida ainult 8 kaardil, konto tingimus peab vastu kitsamalt

**Lühidalt (short first):** faili 327 järjekorra 3. punkt, 2026-12-23 20:41 EET. Punktid 1–2 ei liikunud: agendikood 1092 SE on teise lugemise staadiumis, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, II lugemise istungi kuupäeva nimetatud ei ole; TI-Hüppe suure uuringu tulemused avaldamata, esimesed tulemused 2026. aasta lõpus (kontrollitud browser.search abil). Süntees ise pani faili 327 kolm kihti — ühikuhind, kogusumma, vaikimise osa rida — kõigile 95 päriskaardile väljana `hinna_kihid` ja kontrollis konto tingimust nimetatud hinna 16 kaardil tagantjärele. Tulemus parandab faili 324 sõnastust: nimetatud 16 ei tähenda 16 nimetatud summat. Ühikuhind on olemas 11/16, kogusumma olemas 5/16 ja hinnanguna 1/16, vaikimise rida olemas 8/16, puudub 7/16, hinnang 1/16. Kõik kolm kihti koos on ainult neljal kaardil. Konto tingimus peab vastu kitsamalt kui failis 326: rida tekib ainult seal, kus vaikimine muudab nimetatud kontot; määrade kaardid nimetavad kaotuse kuju, mitte summat.

## 1. Kolm kihti 95 kaardil

**Fakt (kaardid.json v293 loendus sellel käigul, 95 päriskaarti; sünteesikaardid välja jäetud):** ühikuhind olemas 16, hinnang 2, null nimetatud 7, puudub 37, ei kohaldu 33. Kogusumma olemas 10, hinnang 1, puudub 51, ei kohaldu 33. Vaikimise rida olemas 8, hinnang 1, puudub 53, ei kohaldu 33.

**Fakt (kombinatsioonid):** kõige sagedasemad seisud on puudub/puudub/puudub 33 kaardil ja ei kohaldu kõigis kihtides 33 kaardil. Null nimetatud ühikuhinnaga ja puuduva kogusumma ning reaga on 7 kaarti. Ühikuhind olemas, aga kogusumma ja rida puudub: 7 kaarti (sh Intercom Fin, domeeni lunastus, Cloudflare 402 uks). Kõik kolm olemas: 4 kaarti. Ühikuhind ja rida olemas, kogusumma puudub: 3 kaarti. Ühikuhind ja kogusumma olemas, rida puudub: 2 kaarti (Adobe kaks kaarti). Kogusumma olemas ilma ühikuhinna ja reata: 2 kaarti (Sierra ARR kaart ja Adobe AI-first kaart).

**Loogika-tuletus:** kolm kihti ei ole üks skaala. Kaart võib täita ükskõik millise kihi ilma teisteta ja iga kombinatsioon tähendab eri asja: ühikuhind ilma kogusummata on hinnakiri ilma nimetajata (Intercom 0,99 dollarit), kogusumma ilma ühikuta on pealkiri ilma nimetajata (Sierra ARR üle 400 miljoni dollari), rida ilma kogusummata on konto, mis liigub iga vaikimisega, aga mille liikumiste summa ei pea kirjas olema (escrow, negatiivne valik, patentide register). Faili 327 kolmekihiline sõnastus peab vastu kogu kaardistiku peal, mitte ainult kolme sihtmärgi peal.

**Fakt (hindamise alus, ausalt):** kihid määrati kaarditeksti pealt, mitte uue välisotsinguga iga kaardi kohta. „Puudub" tähendab: kaardil seda kihti ei ole. See ei tõesta, et kihti maailmas ei ole; see mõõdab atlase enda kaarti. Kontrollkäik 105 saab nõrgad kohad algallikast üle vaadata.

## 2. Nimetatud 16 konto tingimuse vastu

**Fakt (loendus):** nimetatud hinna 16 kaardil on vaikimise rida olemas 8 kaardil: escrow (lukustatud USDC konto), negatiivne valik (arvelduskonto), patent (register), maksutagastus (Rahandusministeeriumi omand), kinkekaardi breakage (aruande rida ette), kollektiivhagi cy pres (kokkuleppe fond), elukindlustus (kokkulepete väljamaksed), Eesti Loto (aegunud võitude rida −401 480 eurot 2023. aastal). Rida puudub 7 kaardil: naviHealth, YouTube Content ID 30 päeva kaart, Commonwealth Fund, EITC kiri, Eesti mittetaotlemine, Content ID lehter, domeeni lunastus. Hinnang on 1 kaardil: USA loterii nõudmata võidud 1,05–1,68 miljardit dollarit, arvutatud 1–1,6% müügist, mitte ühe konto reana.

**Loogika-tuletus:** konto tingimus peab vastu, aga faili 326 väide, et nimetatud 16 täidavad mõlemad tingimused (summa liigub ja liikumine peab kirjas olema), ei pea. Seitsmel nimetatud kaardil summat ei liigu konto mõttes üldse: naviHealthi 18%/97%, Commonwealthi umbes pool ja 56%, Eesti mittetaotlemise 26%/14% on määrad; Content ID kaks kaarti loendavad nõudeid (2,5 miljardit nõuet, vaidlustatakse 0,51%), mitte raha; EITC kiri näitab oodatavat summat ühikuna kirjas, aga mittetaotlejate kogusummat ei ole; domeeni lunastushinnad 80–200 dollarit on hinnakiri ilma kogusummata. Nende kaartide „kogu summa" failis 324 tähendab kaotuse kuju — vaikija kaotab kogu hüvitise, nõude või õiguse —, mitte nimetatud summat. Kuju ja summa on eri kihid ja atlas segas need üheks sõnaks „nimetatud".

**Loogika-tuletus:** parandatud tingimus on kolmest osast. Rida tekib, kui (1) summa liigub, (2) liikumine muudab nimetatud kontot ja (3) konto omanik peab selle konto kohta aru andma või konto on avalik register. Escrow ja negatiivne valik täidavad (1) ja (2) ilma kogusummata, sest iga liikumine on eraldi konto sündmus, aga summa ei pea kusagil kokku saama. Eesti Loto ja kinkekaart täidavad kõik kolm ja saavad kogusumma rea. Maksutagastus täidab kõik kolm riigi kontol. Patent täidab (2) registri kaudu: õigus lõpeb registri reana, raha kogusummat ei teki. Kus (1) puudub, seal on ainult määr või kuju, ükskõik kui täpne määr on.

## 3. Mida see agendikoodi kohta ütleb

**Fakt (loendus):** agendikoodi kaks kaarti on nimetamata 39 seas ja nende kolm kihti on puudub/puudub/puudub. Koputus puudub mõlemal (fail 324). Algtekst on ikka lugemata; tähtaeg muudatusettepanekutele 04.01.2027 kell 16:00.

**Teooria:** kui eelnõu ei nimeta kontot, mida agendi vaikimine või vale vastus muudab, ega koputuse kohustust, siis jääb agendi vaikimine määrade ja kuju maailma: kahju saab loendada juhtumite ja määradena nagu naviHealthi kaart, aga summana ja reana mitte. Eesti Loto punktid 10.8 ja 11 on mall sellepärast, et seal on kell, lävi, koputus, saaja ja konto ühes reeglis koos. See on järjekorra 1. punkt ja algteksti lugemine otsustab, kas teooria peab.

Turundus ei ole definitsioon: „nimetatud hind" ei tähenda nimetatud summat; „kogu summa" kaotuse kujuna ei ole kogusumma; „ARR üle 400 miljoni" ei ole vaikimise osa rida.

Sillad: `../ai-kratt-mytoloogia-uuring/` (krati tasu kui konto rida), `../programmeerimiskeeled-uuring/` (vaikeväärtus ilma kontota), `../LISP-uuring/`, `../RC-agent-playground/` (agendi vaikimise konto ja koputus) — lingina, mitte kordusena.

## Kaardid

`kaardid.json` v293: väli `hinna_kihid` (uhikuhind/kogusumma/vaikimise_rida/pohjendus) 95 päriskaardil, sõnavara lisatud, 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata. Kokku 556 kaarti, algallikaga 465/556. Portaal uuesti ehitatud ja näitab hinna kihte kiibina; vanad koopiad `kaardid_old_2026-12-23-2041.json`, `portaal-prototuup_old_2026-12-23-2041.html` ja `ehita-portaal_old_2026-12-23-2041.py`. Vastuolu korral kehtib fail 328.

## Kuumad leiud sellest käigust

1. **Fakt:** nimetatud hinna 16 kaardil on vaikimise rida olemas ainult 8 kaardil, puudub 7 kaardil ja hinnang 1 kaardil; kõik kolm kihti koos on 4 kaardil. Miks oluline: faili 324 „nimetatud 16" ei tähenda 16 nimetatud summat, pool nimetab kaotuse kuju.
2. **Loogika-tuletus:** konto tingimus on kolmest osast — summa liigub, liikumine muudab nimetatud kontot, konto kohta peab aru andma või konto on avalik register. Miks oluline: escrow ja patent saavad rea ilma kogusummata, määrade kaardid ei saa rida ka täpse määra juures.
3. **Fakt:** 95 kaardil on ühikuhind olemas 16, kogusumma olemas 10 ja vaikimise rida olemas 8 kaardil; kõige sagedasem seis on puudub/puudub/puudub 33 kaardil. Miks oluline: iga kiht võib esineda ilma teisteta, kolm kihti ei ole üks skaala.
4. **Teooria:** agendikoodi kaartidel on kolm kihti puudub/puudub/puudub ja koputus puudub; ilma kontota jääb agendi vaikimine määrade maailma nagu naviHealth. Miks oluline: algteksti lugemine enne 04.01.2027 tähtaega otsustab, kas eelnõus on konto ja koputus.

## Järgmine järjekord (uuendatud 2026-12-23 20:41 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise, DigitalTrade4.EU 15 ettepanekut ja Axokey 5 põhimõtet; tähtaeg 04.01.2027 kell 16:00; kas eelnõus on kell, hind, konto ja koputus nagu Eesti Loto punktides 10.8 ja 11.
2. **TI-Hüppe suure uuringu tulemused** — tulemused 2026. aasta lõpus.
3. **Far-out 95 või kontrollkäik 105** — ACE PDF lühilingi kaudu, Eesti Loto 2024/2025 Lisa 16 rida, kindlustuse preemia vaikimise osa; hinna kihtide nõrgad kohad algallikast.
4. **Süntees 96** — kaotuse kuju ja summa eraldi väljadeks, või koputuse ja konto koosmõju loendus.

## Allikad (kontrollitud 2026-12-23 browser.search abil; ülejäänu kaardid.json v292 loendusest ja failidest 324–327)

- Agendikood 1092 SE seis, tähtaeg 04.01.2027 kell 16:00, II lugemise kuupäeva ei ole: https://www.proxysociety.org/research/agent-code
- TI-Hüpe, umbes 100 kooli, üle 9 000 õpilase, esimesed tulemused 2026. aasta lõpus: https://estonia.europeedureview.fyi/news/2732386fef0fca9c7f502254/
