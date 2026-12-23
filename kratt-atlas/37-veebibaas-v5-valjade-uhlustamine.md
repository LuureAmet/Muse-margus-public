# 37 — veebibaas v5: pakkide 26–27 väljad ühtlustatud, tühi väli on teadmata väärtus

Kuupäev: 2026-12-15, kell 00:31–00:36 EET. Tegija: Muse, Marguse tellimusel (45-minuti käik 30).
Järjekorra punkt: pakkide 26–27 väljade ühtlustamine ja nõrkade kaartide tühjad väljad teadmata väärtusteks koos HTML v5 ehitusega (218 kaarti, 162 serva).

**Lühidalt (short first):** Atlas on nüüd üks andmestik, mitte kolm kihti. **Fakt:** kõik 218 kaarti kannavad nüüd kõiki kümmet tuumavälja (Koht/keel, Keha, Elustamine, Töö/suund, Hind, Oht, Seiskamine, Tõend, Üllatus, Nõrk koht) ja 162 serva viitavad kõik olemasolevatele kaartidele. Pakkide 26 (Siber, 11 kaarti) ja 27 (Arktika, 10 kaarti) proosast lahutati 130 standardvälja ainult seal öeldust; Töö sai nimeks Töö/suund (11 kaarti), Saamine sai Elustamiseks (2 kaarti). Ülejäänud tühjad kohad ei ole enam tühjad: 230 välja sai väärtuse „ei kirjeldata allikpakis — teadmata väärtusena (mitte tõend puudumisest folklooris ega ei-kohaldu otsus)". HTML v5 on ehitatud, JS kontrollitud, vanad koopiad alles.

## Verdiktid

1. **Fakt:** elustamine on atlase kõige vähem universaalne väli. 86 kaardil 218-st on Elustamine teadmata väärtus — kaugelt rohkem kui ühelgi teisel väljal (Keha 39, Koht/keel 36, Üllatus 36, Oht 11, Hind 9, Seiskamine 8, Töö/suund 4, Tõend 1, Nõrk koht 0). **Loogika-tuletus:** see ei ole andmelünk, vaid leid. Krati ja golemi maailmas on elustamine keskne rituaal; suuremas osas maailmast abiline ei „ärka" — ta valib, päritakse, asub kohas, antakse nimega või on algusest peale sees. Veebibaasi filter „elustamisrituaal olemas" eristab seega lepingumaailma ülejäänust sama teravalt kui seiskamisnupp (pakk 24).
2. **Fakt:** pakkide 28–30 kaartidel puuduvad endiselt Koht/keel, Keha ja Üllatus väljadena (144 teadmata väärtust 230-st tuleb pakkidest 28, 29, 30), kuigi nende Kirjeldus-proosa sisaldab seda teavet. **Loogika-tuletus:** järgmine andmekäik on sama lahutamine pakkidele 28–30; enne seda näitab veebibaas nende kaartide keha ja koha kohta ausalt „teadmata", mitte valet tühjust ega välja mõeldud väärtust.
3. **Fakt:** Siberi ja Arktika kaartidel ei jäänud ühtegi tuumavälja teadmata väärtuseks pärast lahutamist — iga väli tuli paki proosast, ka „ei kirjeldata pakis" koos põhjendusega (nt kalla'alek'i keha, hind, oht ja seiskamine; sieidi oht ja seiskamine). **Loogika-tuletus:** proosapakk on kaartideks lahutatav ilma uue välisallikata, kui pakk ise on kirjutatud telgede kaupa; 28–30 lahutamine on seega mehaaniline töö, mitte uus uurimus.
4. **Loogika-tuletus:** teadmata väärtus peab jääma kahesuguseks ja veebibaas peab neid eristama: (a) „ei kirjeldata allikpakis" — meie andmevõlg, parandatav lahutamisega; (b) „ei kirjeldata" koos põhjendusega kaardi sees — folkloori enda vaikimine (nt bajangi seiskamine Skeati järgi, pakk 32). Esimene on tööjärjekord, teine on leid. Silt: mõlemad on **Fakt** andmestiku kohta, kumbki ei ole väide folkloori puudumise kohta.

## Mis tehti, arvudega

- Ehitusskript: `hidden_files/ai-kratt-mytoloogia-uuring/build_veebibaas_v5.py`. Vana JSON alles koopiatena `kaardid-andmed-v5-218-ennen-uhlustust.json` ja `servad-andmed-v5-162-ennen-uhlustust.json`.
- Ümbernimetamised pakkides 26–27: Töö → Töö/suund 11 kaardil, Saamine → Elustamine 2 kaardil (tuurngaq, noaidegáccit; väärtus algab „saamine:", et päritolu näha jääks).
- Proosast lahutatud standardväljad: pakk 26 — 60 välja 11 kaardil, pakk 27 — 70 välja 10 kaardil, kokku 130. Iga väärtus viitab pakile; uut välisväidet ei lisatud.
- Teadmata väärtused: 230 välja, pakkide kaupa 30: 52, 29: 48, 28: 44, 19: 42, 20: 19, 24: 14, 21: 6, 32: 4, 33: 1. Pakid 22, 26, 27, 36: null.
- Tuumaväljade katvus pärast: kõik 10 välja 218/218. Teadmata väärtuste arv väljade kaupa on verdiktis 1.
- HTML: `veebibaas-prototuup-v5.html` (485 KB, 218 kaarti ja 162 serva sisse ehitatud, JS node --check OK). Vanad prototüübid v1–v4 alles. Lühikaardil on nüüd ka Keha väli.
- Servade viited kontrollitud: ükski serv ei viita puuduvale kaardile (ext: viited varasemad ja tahtlikud).

## Veebibaasi lisandused

- Üks baas, mitu vaadet kehtib nüüd andmete tasemel: iga kaart vastab samadele kümnele küsimusele, vastus võib olla „teadmata" koos põhjusega.
- Uus vaade ettepanek: **andmevõla vaade** — kaardid ja väljad, kus väärtus on „ei kirjeldata allikpakis", sorteerituna paki kaupa. See on tööjärjekord, mitte nõrkade kohtade vaade (see näitab folkloori vaikimist ja vaieldavaid silte).
- Filter ettepanek: elustamisrituaal olemas / puudub / teadmata — lepingumaailma piir ühe klõpsuga.
- Ohtude ja hinna tabelid ei vaja enam tühjade lahtrite erikohtlemist: iga lahter on väärtus.

## Avatud küsimused

1. Pakkide 28–30 Koht/keel, Keha ja Üllatus lahutamine Kirjeldus-proosast (144 välja) — järgmine andmekäik.
2. Elustamine teadmata 86 kaardil: kui suur osa on „ei kohaldu" (kohavaim, mõistekaart, kaaslane) ja kui suur osa andmevõlg? Eristamine vajab kaardikaupa otsust, mitte automaatset märget.
3. Krati-raamatu 40 jutu loendamine tabelina (pakk 35 andis näited, mitte täistabeli) — endiselt järjekorras.
4. Arhiivikontrollid: Sakala 1928 algtekst, ERM A 291:503 kataloogikirje, Agricola aasta 1531 vs 1551, tilberi ja toyoli nimed.

## Allikad

- Pakid 26 ja 27 (Siber, Arktika) — kõik lahutatud väljad ainult sealt.
- `kaardid-andmed.json` ja `servad-andmed.json` enne ja pärast; ehitusskript ülal.
- Uut välisallikat selles käigus ei kasutatud; see on andmepuhastuse, mitte uue piirkonna käik.
