# Süntees 97 — koputuse ja konto koosmõju kuju teljel: koputusega kaartidel on kuju nimetatud, kohustus üksi rida ei tee

**Lühidalt (short first):** faili 332 järjekorra 3. punkt, 2026-12-24 00:21 EET. Punktid 1–2 ei liikunud: agendikood 1092 SE läbis I lugemise 16.12.2026 ja saadeti II lugemisele, II lugemise kuupäeva nimetatud ei ole, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, algtekst ikka lugemata; TI-Hüppe suure uuringu esimesed tulemused on oodata 2026. aasta lõpus ja avaldatud neid ei ole (kontrollitud browser.search abil). Süntees ise loendas koputuse ja konto (vaikimise rea) koosmõju kaotuse kuju teljel 69 kohalduval päriskaardil (lisaks 33 „ei kohaldu" ja 23 sünteesikaarti väljaga `vaikimise_hind_kuju`, kokku 125). Tulemus: koputus on olemas ainult 13/69 kaardil (19%), koputus puudub või on nimetamata 56/69 kaardil (81%). Aga kus koputus on, seal on kaotuse kuju nimetatud 11/13 kaardil (85%); koputuseta kaartidel on kuju nimetamata 38/56 kaardil (68%). Konto rida käitub teisiti: kohustusega koputuse 6 kaardil on rida ainult 2 kaardil, mõõdetud või asendatud koputuse 7 kaardil on rida 6 kaardil, koputuseta 56 kaardil rida 4 kaardil ja hinnang 1 kaardil. Koputuskava tihedus sai oma telje viie astmega; tihedaim aste (ajakava mitme teatega) on ainult 2 kaardil.

## 1. Nimetaja ausalt

**Fakt (kaardid.json v297 loendus sellel käigul):** väli `vaikimise_hind_kuju` on 125 kaardil. Neist 23 on sünteesikaardid ja 33 „ei kohaldu" (sõna, nimi, isik, token — vaikimise hinda ei ole). Kohalduvaid päriskaarte on 69. Kõik selle faili protsendid on 69 nimetajaga, kui ei ole öeldud teisiti. Faili 324 nimetaja oli 93 päriskaarti koos „ei kohaldu" kaartidega; arvud ei ole otse võrreldavad, nimetaja on siin kitsam ja öeldud.

**Fakt (jaotus 69 kaardil):** kaotuse kuju — nimetamata 40, kogu summa 15, kogu summa ajutiselt nõude aegumiseta 1, hind null vaikijale 7, osaline 2, osaline korduv 1, osaline ette 1, lepingus valitud saaja 1, astmeline 1. Koputus — puudub või nimetamata 56, kohustusega 6 (lävega 3, ilma läveta 2, ajakavaga 1), mõõdetud ilma kohustuseta 5, tasustatud 1, automaatmakse asendab 1. Vaikimise rida kontol — olemas 12, hinnang 1, puudub 56.

**Loogika-tuletus:** kolm arvu 56 langevad kokku (koputus puudub 56, rida puudub 56), aga need ei ole samad kaardid: koputuseta kaartidest on rida olemas 4 kaardil ja kohustusega kaartidest puudub rida 4 kaardil. Kokkulangevus on loenduse, mitte mehhanismi oma.

## 2. Koputus ja kuju: nimetamine käib koos

**Fakt (ristloendus):** koputusega 13 kaardist on kuju nimetamata ainult 2 kaardil (HMRC ärakuulamine enne nõuet ja California negative option — mõlemal on koputuse kohustus, aga vaikija kaotuse kuju ei ole nimetatud). Ülejäänud 11 kaardil on kuju nimetatud: kogu 8 (sh ajutine kogu ilma lõpliku kaotuseta), osaline 2, lepingus valitud saaja 1. Koputuseta 56 kaardist on kuju nimetamata 38 kaardil (68%) ja nimetatud 18 kaardil, neist hind null vaikijale 7 kaardil.

**Loogika-tuletus:** koputuse kirjutamine reeglisse sunnib kuju nimetama. Kes peab enne kella koputama, peab ütlema, mis kellal juhtub — kogu kaotus, osaline ülekanne või saaja. Kes koputama ei pea, võib kaotuse kuju nimetamata jätta ja enamasti jätabki: 38/56. See on faili 330 konto tingimuse neljanda osa (kuju nimetamine) mehhanism: kuju ei nimeta mitte aruanne, vaid koputuse kohustus või mõõtmine enne kella.

**Teooria:** agendikoodi kaardid on koputuseta ja nimetamata kuju lahtris (38 kaardi seas). Kui algtekst koputust ei nimeta, ei nimeta ta tõenäoliselt ka kuju; kui nimetab koputuse ajakava, tuleb kuju kaasa. Algteksti lugemine otsustab mõlemad ühe korraga.

## 3. Koputus ja konto: kohustus üksi rida ei tee

**Fakt (ristloendus rea järgi):** kohustusega koputuse 6 kaardil on vaikimise rida olemas 2 kaardil (elukindlustuse surmaregistri otsing ja Eesti Loto aegunud võit) ja puudub 4 kaardil (HMRC, Eesti Loto 2025 käive ilma reata, California, Nigeeria–Filipiinid). Mõõdetud, tasustatud või automaatmakselise koputuse 7 kaardil on rida olemas 6 kaardil (kollektiivhagi cy pres, India kindlustus, India DEA fond, Ühendkuningriigi dormant assets, pensioni automaatliitumine, escrow) ja puudub 1 kaardil (EITC kiri). Koputuseta 56 kaardil on rida olemas 4 kaardil, hinnang 1 kaardil, puudub 51 kaardil.

**Loogika-tuletus:** rida ei järgne kohustusest, vaid mõõtmisest ja liikumisest. Kohustus ütleb, et koputada tuleb; rida tekib seal, kus keegi koputuse või ülekande kokku loeb ja summa nimetatud kontot muudab (faili 328 konto tingimus). Nigeeria–Filipiinid on puhtaim näide: tihedaim koputuskava atlases, aga kogusummat ja rida kaartidel ei ole — koputus on õiguslik eeldus, mitte loendus. India DEA on vastupidine: koputus on tasustatud (5–7,5% iga tagastatud nõude eest, fail 331) ja rida on olemas, sest tasu nõuab loendust.

**Fakt (uued kujud teljel, fail 331):** kogu ülekanne ilma lõpliku kaotuseta (Nigeeria–Filipiinid, nõue ei aegu) on ainus kogu kuju kaart kohustusega koputuse ja puuduva reaga koos California ja HMRC kõrval; osaline ja ajutine korraga (Ühendkuningriigi dormant assets, reservi tõenäosus hinnana) on osalise kuju kaart mõõdetud koputuse ja olemasoleva reaga. Uued kujud ei murra mustrit: ajutine kogu ilma reata, osaline reaga.

## 4. Koputuskava tihedus uue teljena

**Fakt (uus väli `koputuse_tihedus` 125 kaardil, kohalduvatel 69 kaardil):** aste 0 koputus puudub 56 kaarti; aste 1 mõõdetud ühekordne koputus ilma kohustuseta 5 kaarti; aste 2 kohustus ühekordne või lävega 4 kaarti (HMRC ärakuulamine, elukindlustuse otsing, Eesti Loto kaks kaarti lävega 650/2000 eurot ja 21 päeva); aste 3 ajakava mitme teatega 2 kaarti (Nigeeria–Filipiinid: kvartaalne teade, kuus kuud veebinimekiri, kolm 60 päeva teadet; California: kolm teadet oma akendega, fail 332); aste 4 koputus asendatud või tasustatud 2 kaarti (India DEA tasu 5–7,5%, escrow automaatmakse).

**Parandus nähtavalt:** California kaart oli väljal `koputus_liik` kirjas „kohustus lävega". Faili 332 algtekst näitas kolme teadet kolme kellaga (katseaeg 3–21 päeva, uuenemine 15–45 päeva, iga-aastane meeldetuletus), seega tiheduse teljel on California aste 3, mitte 2. Vana väli jääb alles, uus telg parandab tiheduse, mitte kohustuse liiki.

**Loogika-tuletus:** tihedus ja rida ei kasva koos. Astmel 3 on rida 0/2 kaardil, astmel 4 on rida 2/2 kaardil, astmel 1 on rida 4/5 kaardil, astmel 2 on rida 2/4 kaardil, astmel 0 on rida 4/56 kaardil. Tihedaim koputus kaitseb vaikijat, aga ei loenda teda; tasustatud koputus loendab, sest keegi maksab loenduse eest. Kaitse ja loendus on eri teljed nagu kuju ja summa failis 330.

Turundus ei ole definitsioon: „kohustus koputada" ei tähenda rida aruandes; „ajakava" ei tähenda kogusummat; „automaatmakse" ei tähenda koputuse puudumist, vaid selle asendamist; „kogu summa ajutiselt" ei tähenda kaotust.

Sillad: `../ai-kratt-mytoloogia-uuring/` (krati koputus ja tasu), `../programmeerimiskeeled-uuring/` (vaikeväärtuse tihedus ja aegumine), `../LISP-uuring/`, `../RC-agent-playground/` (agendi koputus enne kella) — lingina, mitte kordusena.

## Kaardid

`kaardid.json` v298: väli `koputuse_tihedus` 125 kaardil (astmed 0–4 kohalduvatel, „ei kohaldu" ja „ei kohaldu (sünteesikaart)" ülejäänutel), sõnavara lisatud, 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata. Kokku 565 kaarti, algallikaga 472/565. Portaal uuesti ehitatud ja näitab koputuse tihedust kiibina; vanad koopiad `kaardid_old_2026-12-24-0021.json`, `portaal-prototuup_old_2026-12-24-0021.html` ja `ehita-portaal_old_2026-12-24-0021.py`. Vastuolu korral kehtib fail 333.

## Kuumad leiud sellest käigust

1. **Fakt:** koputus on olemas ainult 13/69 kohalduval kaardil, aga kus koputus on, seal on kaotuse kuju nimetatud 11/13 kaardil; koputuseta kaartidel on kuju nimetamata 38/56 kaardil. Miks oluline: koputuse kirjutamine reeglisse sunnib kuju nimetama; vaikuse kuju jääb nimetamata seal, kus keegi koputama ei pea.
2. **Fakt:** kohustusega koputuse 6 kaardil on konto rida ainult 2 kaardil, mõõdetud või tasustatud koputuse 7 kaardil on rida 6 kaardil. Miks oluline: kohustus kaitseb, aga ei loenda; rida tekib mõõtmisest ja tasust, mitte kohustusest.
3. **Loogika-tuletus:** tihedaim koputuskava (aste 3, Nigeeria–Filipiinid ja California) on ilma reata 0/2, tasustatud või asendatud koputus (aste 4) on reaga 2/2. Miks oluline: kaitse ja loendus on eri teljed; atlase tiheduse telg näitab neid eraldi.
4. **Teooria:** agendikood on koputuseta ja nimetamata kuju lahtris; kui algtekst koputuse ajakava nimetab, tuleb kuju tõenäoliselt kaasa, kui ei nimeta, jäävad mõlemad nimetamata. Miks oluline: algteksti lugemine enne 04.01.2027 tähtaega otsustab korraga kella, koputuse, kuju ja konto.

## Järgmine järjekord (uuendatud 2026-12-24 00:21 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise; tähtaeg 04.01.2027 kell 16:00; kas eelnõus on kell, koputuse ajakava ja tihedus, kaotuse kuju lõplikkuse märgega, konto ja rida nagu Nigeeria punktis 5.3, Filipiinide kolmes teates ja Eesti Loto punktides 10.8 ja 11.
2. **TI-Hüppe suure uuringu tulemused** — esimesed tulemused 2026. aasta lõpus.
3. **Far-out 96 või kontrollkäik 107** — ACE PDF elus brauseris, Eesti Loto aruande PDF Äriregistrist Lisa rea jaoks, Nigeeria 2026. ringkiri vandeavalduse kohta, koputuse tiheduse astme 1 kaartide algallikad.
4. **Süntees 98** — tiheduse ja rea koosmõju kõigil kaartidel koos „ei kohaldu" piiriga või kaotusastme osa mõõtmine väravatel.

## Allikad (kontrollitud 2026-12-24 browser.search abil; ülejäänu kaardid.json v297 loendusest ja failidest 324–332)

- Agendikood 1092 SE I lugemine 16.12.2026, saadetud II lugemisele, paragrahv 43¹¹: https://kogulugu.ee/en
- Valitsuse pressikonverents 17.12.2026, agendikoodi I lugemine: https://www.valitsus.ee/uudised/valitsuse-pressikonverents-17-detsember-2026
- TI-Hüpe, umbes 100 kooli, üle 9 000 õpilase, esimesed tulemused 2026. aasta lõpus: https://estonia.europeedureview.fyi/news/2732386fef0fca9c7f502254/
