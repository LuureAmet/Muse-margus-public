# Süntees 99 — mõõdetud, kohustuslik, viisakus ja puuduv koputus: rida elab ainult mõõtmise juures

**Lühidalt (short first):** faili 338 järjekorra 3. punkt, 2026-12-24 04:45 EET. Punktid 1–2 ei liikunud: agendikood 1092 SE I lugemine oli 16.12.2026 ja eelnõu saadeti II lugemisele, II lugemise kuupäeva otsing ei leidnud, algtekst ikka lugemata, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00; TI-Hüppe suure uuringu (umbes 100 kooli, üle 9 000 õpilase) esimesed tulemused on ikka oodata 2026. aasta lõpus, avaldatud tulemust otsing ei leidnud (kontrollitud browser.search abil). Süntees 99 paneb failide 337–338 neli koputuse kuju üheks teljeks ja loendab selle `kaardid.json` peal üle: mõõtmine toob rea, kohustus toob ajakava ilma reata, viisakus peitub praegu sõnavaras „koputus puudub" all ja puuduv koputus on vaikimise vaikimisi seis. Kõige tugevam järeldus on ebamugav: kohustus ei tekita rida, mõõtmine tekitab.

## 1. Loendus: 82 kohalduvat kaarti, koputus 23 kaardil

**Fakt (kaardid.json v303 loendus, 579 kaarti):** koputuse väljad on 140 kaardil. Neist 33 on „ei kohaldu" ja 25 „ei kohaldu (sünteesikaart)", seega kohalduvaid päriskaarte on 82. Koputuse liik neil: puudub või nimetamata 59, mõõdetud ja kohustus puudub 7, kohustus ajakavaga 5, kohustus lävega 4, kohustus ühekordne 3, kohustus ilma läveta 2, koputus tasustatud 1, automaatmakse asendab koputuse 1. Koputusega kaarte on seega 23/82 ehk 28%.

**Fakt (rea seis sama loenduse järgi):** rida olemas 16/82, rida hinnanguna 1, rida ukse taga 2, rida puudub 63/82 ehk 77%. Rea olemasolu jaguneb liigi järgi nii: mõõdetud koputus 6/7, kohustus kokku (ajakavaga, lävega, ühekordne, ilma läveta = 14 kaarti) ainult 2/14 ja üks ukse taga, tasustatud 1/1, automaatmakse 1/1, puuduv koputus 6/59 ja üks hinnanguna ning üks ukse taga.

**Loogika-tuletus:** neli kuju ei ole üks telg tugevuse järgi, vaid kaks eri asja. Kohustus vastab küsimusele „kas keegi peab koputama ja millal" — ajakava on algtekstis 14 kaardil. Mõõtmine vastab küsimusele „kas koputus töötab" — ja ainult seal on rida. Kohustuslik koputus ilma mõõtmiseta on täpne lubadus, mille täitmist tulemuse tasemel ei loenda keegi: domeeni ERRP (Expired Registration Recovery Policy, aegunud registreeringu taastamise poliitika) kolm koputust ja .ee 45 päeva on mõlemad ajakavaga kohustus ja mõlemal rida puudub (failid 337–338).

## 2. Mõõdetud koputus: ainus kuju, kus korrutis on loetav

**Fakt (fail 337):** kohtu sõnum vähendas ilmumata jätmist 8–10 protsendipunkti ja vaktsiini meeldetuletus tõstis vaktsineerimist 8 punkti (55 katset, 138 625 osalejat). Need on juhuslikustatud mõõtmised: koputuse mõju on nimetajaga arv, mitte ajakava.

**Loogika-tuletus:** mõõdetud koputus on atlase vaidlustuse korrutise sugulane (fail 63): mõlemal juhul on olemas nimetaja, mille peal saab öelda, mitu inimest koputus päästis. Kohustuslikul koputusel on nimetaja ainult kohustuse enda kohta (mitu kirja saadeti), mitte tulemuse kohta (mitu omanikku jäi). Seepärast on 6/7 vs 2/14 mitte juhuslik jaotus, vaid mehhanism: rida tekib sinna, kus keegi pidi oma väidet tõestama.

## 3. Viisakus: neljas kuju, mis sõnavaras peitub

**Fakt (fail 338, USPTO MPEP § 2575 algtekst):** USA patendi hooldustasu meeldetuletus ei ole kohustus, see on viisakus ja saadetakse alles armuaega sees, pärast tavalise makseakna sulgumist. Kohordi loendus (58,6% aegus enneaegselt) on teisene ja silt jääb Tõenäoliseks; amet ise protsenti ei avalda.

**Fakt (kaardid.json kontroll):** patendi kaart `patent-hooldustasu-viisakus-vaikimine-otsus` on praegu liigiga „koputus puudub või nimetamata" ja jõuga „seadus või reegel, hind nimetamata". Mõlemad on valed: koputus on olemas, aga kohustus puudub ja ajastus on meelega hiline. Sõnavaras väärtust „viisakus" ei ole, seepärast kaart peitus puuduvate all.

**Loogika-tuletus:** viisakus on kohustuse peegelpilt. Kohustus koputab õigel ajal ja tulemust ei loenda; viisakus koputab hilja, aga tulemus on loendatav teiseste käes, sest kaotus on avalik register. Rida „loendatav, aga ametlikult loendamata" on rea seisu vahepealne koht, mida fail 338 nimetas: andmed on avalikud, amet protsenti ei avalda, loenduse teeb keegi teine ja silt jääb Tõenäoliseks. Selles käigus lisatakse sõnavarasse liik „viisakus, kohustus puudub" ja jõud „viisakus, kohustus puudub" ning patendi kaart viiakse sinna; rea seis jääb „rida olemas", sest teisene loendus on olemas, aga kaardi tekst kannab märke, et ametlik rida puudub.

## 4. Puuduv koputus: 59 kaarti ja kaks eri vaikimist

**Fakt (failid 337–338):** Let's Encrypt lõpetas aegumiskirjad 04.06.2025 ja kustutas kontode meiliaadressid — koputuse väljalülitamine kustutas ka suuna. AI võtmel kella ega koputust enamasti ei ole ja kaotus tuleb vaikimise kestusest. GitGuardiani aruanne loendab 1 275 105 AI saladust (81% kasv), aga see on lekke rida, mitte koputuse rida.

**Loogika-tuletus:** puuduv koputus jaguneb kaheks ja atlas peab need lahus hoidma. Esimene on vaikimine ilma kellata: keegi ei tea, millal kaotus tuleb, sest tähtaega ei ole (võti). Teine on kell ilma koputuseta: tähtaeg on teada, aga teadet ei tule või aadress on kustutatud (sertifikaat pärast 04.06.2025). Esimesel juhul on ravi kell, teisel koputus ja aadressi alles hoidmine. Agendikoodi küsimus on teine liik: kui koodil on aegumine, kas omaniku aadress koputuseks jääb alles ka siis, kui kood vaikib — Let's Encrypt näitab, et aadressi kustutamine on võimalik otsus, mitte loodusseadus.

## 5. Suuna ja jõu koosmõju kuju teljel

**Fakt (kaardid.json v303):** suund kohalduvatel kaartidel: koputus vaikijale enne kella 16, otsing vaikija järele 3, teade ainult aktiivsele kasutajale 2, asendatud 1, suund nimetamata 2, koputus puudub 58. Jõud: seadus või reegel kokku 11 (järelevalvega 5, hind nimetamata 6), mõõtmine kohustuseta 7, lubadus hind puudub 3, asendatud automaatsega 2, tasu 1, ettepanek 1, koputus puudub 57.

**Loogika-tuletus:** suund ja jõud ei liigu koos. Tugevaim jõud (seadus järelevalvega, 5 kaarti) annab rea ainult 1/5 kaardil; nõrgim vormiline jõud (mõõtmine ilma kohustuseta, 7 kaarti) annab rea 6/7. Lubadus ilma hinnata (3 kaarti) annab rea 0/3, nagu failis 336. Seega ei ole atlase küsimus „kui tugev on koputus", vaid „kes pidi tulemust tõestama". Kuju telg järjestub tõestamiskohustuse järgi: mõõdetud, tasustatud, automaatne asendus, kohustuslik, viisakus, lubadus, puuduv. Turundus ei ole definitsioon: „meeldetuletus" ei tähenda õigeaegsust (patent), „teenus lõppes" ei tähenda vajaduse lõppu (Let's Encrypt), „kohustus" ei tähenda tulemuse loendamist (ERRP ja .ee).

Sillad: `../ai-kratt-mytoloogia-uuring/` (krati tasu ja koputus), `../programmeerimiskeeled-uuring/` (versiooni pensioni koputus), `../LISP-uuring/`, `../RC-agent-playground/` (agendi võti ja omaniku koputus) — lingina, mitte kordusena.

## Kaardid

`kaardid.json` v304: 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata, sõnavarasse lisatud liik ja jõud „viisakus, kohustus puudub", patendi kaart sinna viidud. Kokku 580 kaarti, algallikaga 485/580. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-24-0445.json` ja `portaal-prototuup_old_2026-12-24-0445.html`. Vastuolu korral kehtib fail 339.

## Kuumad leiud sellest käigust

1. **Fakt (loendus):** mõõdetud koputusel on tulemuse rida 6/7 kaardil, kohustuslikul koputusel 2/14. Miks oluline: kohustus tekitab ajakava, mõõtmine tekitab rea; agendikoodi eelnõus on mõlemad küsimused lahti ja need ei asenda teineteist.
2. **Fakt (kaardid.json):** patendi viisakuskoputus peitus sõnavaras „koputus puudub" all ja jõud oli märgitud seaduseks. Miks oluline: neljas kuju oli atlases olemas, aga loendamatu; sõnavara parandus teeb selle nähtavaks.
3. **Loogika-tuletus:** puuduv koputus on kaks eri vaikimist — kellata vaikimine (võti) ja kellaga vaikimine ilma teate või aadressita (sertifikaat). Miks oluline: ravi on eri; esimene vajab kella, teine koputust ja aadressi alles hoidmist.
4. **Fakt (loendus):** seaduse jõud järelevalvega annab rea 1/5, mõõtmine ilma kohustuseta 6/7, lubadus ilma hinnata 0/3. Miks oluline: rea olemasolu ennustab tõestamiskohustus, mitte koputuse vormiline tugevus.

## Järgmine järjekord (uuendatud 2026-12-24 04:45 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise; tähtaeg 04.01.2027 kell 16:00; kas eelnõus on kell, koputuse liik (mõõdetud/kohustuslik/viisakus/puuduv), suund, ajakava avalikkus, jõud, tulemuse rea kohustus ja kas omaniku aadress koputuseks jääb alles.
2. **TI-Hüppe suure uuringu tulemused** — esimesed tulemused 2026. aasta lõpus.
3. **Kontrollkäik 109** — ACE PDF elus brauseris, Eesti Loto aruande PDF Äriregistrist Lisa rea jaoks, .ee oksjoni tulemuste rida, GitGuardiani MCP rida algaruandest, viisakuse liik teistel kaartidel (kas veel kaarte peitub „puudub" all).
4. **Far-out 98 või süntees 100** — koputuse tõestamiskohustus uutes valdkondades või saja sünteesi audit: millised teljed peavad, millised on surnud.

## Allikad (kontrollitud 2026-12-24 browser.search abil)

- Agendikood 1092 SE I lugemine 16.12.2026, saadeti II lugemisele: https://kogulugu.ee/en
- TI-Hüpe, umbes 100 kooli, üle 9 000 õpilase, esimesed tulemused 2026. aasta lõpus: https://www.cedefop.europa.eu/pl/news/estonia-ai-leap-expands-vocational-education
- USPTO MPEP § 2575, kohustust ei ole, meeldetuletus armuaegas (fail 338 kaudu): https://www.uspto.gov/web/offices/pac/mpep/s2575.html
- Let's Encrypt, teenus lõppes 04.06.2025, aadressid kustutati (fail 338 kaudu): https://letsencrypt.org/2025/06/26/expiration-notification-service-has-ended.html
- Eesti Interneti Sihtasutus, .ee aegumise ja teavitamise selgitus (fail 338 kaudu): https://eis-dup.voog.com/eif/news-archive/how-can-you-prevent-your-ee-domain-from-being-unexpectedly-deleted-and-auctioned
