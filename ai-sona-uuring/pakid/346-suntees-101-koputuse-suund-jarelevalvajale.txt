# Süntees 101 — koputuse suuna telg uuesti: hoiatus järelevalvajale vaikija kohta on oma suund, ja see ei ole ainus

**Lühidalt (short first):** faili 345 järjekorra 3. punkt, 2026-12-24 09:53 EET. Punktid 1–2 ei liikunud: agendikood 1092 SE I lugemine oli 16.12.2026, algtekst ikka lugemata, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00; TI-Hüppe suure uuringu (umbes 100 kooli, üle 9 000 õpilase) esimesed tulemused on ikka oodata 2026. aasta lõpus (kontrollitud browser.search abil). Süntees 101 teeb seda, mida fail 345 lubas: koputuse suuna telg (fail 336) käiakse uuesti läbi ja sinna lisatakse suund, mida telg ei nimetanud — **hoiatus järelevalvajale vaikija kohta**. EES-i kaart liigub suunalt „koputus puudub" sellele uuele suunale ja saab teise liikme samast valdkonnast väljaspool: GDPR-i andmelekketeade läheb järelevalveasutusele 72 tunniga, inimesele endale ainult kõrge riski korral. Suuna telg ennustab rea seisu ka pärast parandust, aga üks koht teljel on nüüd ausalt nõrk: „suund nimetamata" 2/2 reaga on nimetaja, mis ei saa murduda. Vastuolu korral kehtib fail 346.

## 1. Mis failis 336 oli ja mis vahepeal muutus

**Fakt (fail 336, süntees 98):** suuna teljel oli viis väärtust: koputus vaikijale enne kella, otsing vaikija järele, teade ainult aktiivsele kasutajale, koputus asendatud suunata, suund nimetamata. Hiljem lisandus kuues, koputus vaikijale kella lõpus. Rida olemas: otsingul 2/3, vaikijale enne kella 3/11, ainult aktiivsele 0/2.

**Fakt (fail 345, kontrollkäik 111, EUR-Lex määruse (EL) 2017/2226 kokkuvõte):** Entry/Exit System (EES, inglise: sisenemis- ja väljumisregistri süsteem) arvutab lubatud viibimise automaatselt ja tekitab Schengeni riikidele hoiatusi (alerts, inglise: hoiatused), kui lubatud viibimine on aegunud. Reisija ise saab ainult veebitööriista, kust ta peab järelejäänud päevi ise küsima; keegi ei koputa talle enne kella lõppu.

**Loogika-tuletus:** EES ei sobi ühelegi vanale suunale. See ei ole „koputus puudub", sest hoiatus on olemas ja sellel on saaja. See ei ole „koputus vaikijale", sest vaikija on reisija ja tema hoiatust ei saa. See ei ole „otsing vaikija järele", sest keegi ei liigu vaikija poole — register teatab väravale. Saaja on järelevalvaja ja teade käib vaikija kohta. See on oma suund ja selle nimi on nüüd sõnavaras: **hoiatus järelevalvajale vaikija kohta**.

## 2. Teine liige: GDPR-i lekketeade läheb samuti üles, mitte alla

**Fakt (GDPR, määrus (EL) 2016/679, artiklid 33–34):** isikuandmete rikkumise korral teavitab vastutav töötleja järelevalveasutust (supervisory authority, inglise: järelevalveasutus) põhjendamatu viivituseta ja võimalusel 72 tunni jooksul teadasaamisest, välja arvatud juhul, kui rikkumine tõenäoliselt ei ohusta inimeste õigusi ja vabadusi. Andmesubjekti ennast teavitatakse ainult siis, kui rikkumine põhjustab tõenäoliselt kõrge riski (high risk, inglise: kõrge risk). Iga rikkumine dokumenteeritakse (artikkel 33 lõige 5).

**Loogika-tuletus:** GDPR on sama suuna astmeline kuju. EES-il on lävi üks: hoiatus riigile, reisijale mitte kunagi. GDPR-il on lävi kaks: järelevalvajale peaaegu alati, inimesele ainult kõrge riski korral. Mõlemal juhul on vaikimise või rikkumise kohta teade olemas, aga selle esimene saaja ei ole inimene, keda asi puudutab. Suund ei ole seega EES-i eripära, vaid kordub teises valdkonnas teise mehhanismiga — see on telje väärtuse tunnus faili 343 seaduse järgi: uus kaart oleks võinud telje murda, aga kinnitas seda.

**Tõenäoline:** astmelisus ongi järelevalvaja-suuna tavakuju: seadusandja tahab, et keegi loendaks, aga ei taha, et iga inimene saaks iga teate. EES on astme nulljuhtum, kus inimese aste puudub. Seda ei ole veel kolmanda näitega kontrollitud; kontrollkäik 112 või far-out 100 peab tooma kolmanda liikme või näitama, et neid ei ole.

## 3. Suuna telg pärast parandust, loendusega

**Fakt (kaardid.json v310 loendus sellel käigul, enne parandust):** suuna väli on 92 kohalduval päriskaardil. Koputus vaikijale enne kella 23 (rida olemas 8, rida puudub 14, rida ukse taga 1), koputus puudub 58 (rida olemas 5, puudub 51, ukse taga 1, hinnanguna 1), otsing vaikija järele 3 (rida 2/3), koputus vaikijale kella lõpus 3 (rida 0/3), teade ainult aktiivsele 2 (rida 0/2), suund nimetamata 2 (rida 2/2), asendatud 1 (rida 1/1).

**Fakt (parandus sellel käigul):** Schengeni/EES-i kaart liigub suunalt „koputus puudub" suunale „hoiatus järelevalvajale vaikija kohta" ja GDPR-i lekketeade lisatakse uue kaardina samale suunale. Pärast parandust: kohalduvaid 93, koputusega 36, hoiatus järelevalvajale 2 kaardil (EES rida olemas, GDPR-i avalikku rida sellel käigul ei kontrollitud, kaart kannab seisu „rida puudub" kate märkega), koputus puudub 57.

**Loogika-tuletus:** suuna telg ennustab endiselt. Ainult aktiivsele teade annab rea 0/2 ja kella lõpus koputus 0/3, sest mõlemal juhul kuuleb koputust ainult see, kes niikuinii kohal on või juba hilines. Otsing annab 2/3, sest otsingu kulu sunnib loendama. Järelevalvaja suund on ainus, kus koputus ja rida tekivad ilma vaikija teadmata: register loendab vaikija eest ja vaikija saab sellest teada alles väravas. Agendikoodi küsimus muutub seega täpsemaks: mitte ainult „kas koputus läheb omanikule enne kella", vaid „kas hoiatus läheb registrile või järelevalvajale omaniku kohta, ilma et omanik seda näeks". EES ja GDPR näitavad, et Euroopa seadusandja vaikeseade on üles, mitte alla.

## 4. Telje nõrk koht ausalt

**Loogika-tuletus:** „suund nimetamata" 2/2 reaga ja „asendatud" 1/1 ei ole leiud, vaid väikesed nimetajad. Nimetamata suund ei saa murduda, sest iga uus kaart, mille suunda ei teata, kas kinnitab seda või liigub sealt ära, kui suund selgub. Faili 343 seadus — telg on elus ainult siis, kui uus kaart võib selle murda — kehtib suuna telje kohta tervikuna, aga mitte selle kahe lahtri kohta. Need lahtrid on riiulid telje sees, nagu kiht ja alamkiht olid riiulid atlase sees.

**Loogika-tuletus:** kuju ei ennusta rida (fail 345: pass ja EES on sama värava arvutuse kuju eri tulemusega), aga suund ja loendamine ennustavad. Passil ei ole registrit, EES-il on; passi koputus tuleb väravas vedaja käest, EES-i hoiatus läheb riigile. Sama kuju, eri suund, eri rida. Seega on atlase elus küsimus nüüd kolmekordne: kes koputab, kelle poole, ja kes loendab. Agendikoodi algtekst peab vastama kõigile kolmele, mitte ainult päevade arvule.

Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## Kaardid

`kaardid.json` v311: uus suuna väärtus „hoiatus järelevalvajale vaikija kohta" sõnavarasse, Schengeni/EES-i kaardi suund parandatud, 1 uus kaart algallikaga (GDPR-i lekketeade järelevalvajale) ja 1 uus sünteesikaart sildiga Loogika-tuletus, kokku 594 kaarti, algallikaga 497/594. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-24-0953.json` ja `portaal-prototuup_old_2026-12-24-0953.html`.

## Kuumad leiud sellest käigust

1. **Fakt (EUR-Lex, määrus (EL) 2017/2226):** EES tekitab hoiatusi riikidele, reisija saab ainult ise küsitava tööriista. Miks oluline: koputus on olemas, aga suund on üles väravale, mitte alla vaikijale; vana telg nimetas selle ekslikult puuduvaks koputuseks.
2. **Fakt (GDPR artiklid 33–34):** lekketeade järelevalveasutusele 72 tunniga, inimesele ainult kõrge riski korral. Miks oluline: järelevalvaja suund kordub teises valdkonnas astmelise kujuna, seega ei ole see EES-i eripära.
3. **Fakt (loendus):** ainult aktiivsele 0/2 ja kella lõpus 0/3 reaga, otsing 2/3. Miks oluline: suund ennustab rida ka pärast parandust; kuju üksi ei ennusta (pass vs EES).
4. **Loogika-tuletus:** „suund nimetamata" 2/2 on riiul telje sees, mitte leid. Miks oluline: agendikoodi küsimus on nüüd kolmekordne — kes koputab, kelle poole, kes loendab — ja Euroopa vaikeseade on hoiatus üles, omanikule nähtamatult.

## Järgmine järjekord (uuendatud 2026-12-24 09:53 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise; tähtaeg 04.01.2027 kell 16:00; kes koputab, kelle poole (omanikule, registrile või järelevalvajale omaniku kohta) ja kes loendab.
2. **TI-Hüppe suure uuringu tulemused** — esimesed tulemused 2026. aasta lõpus.
3. **Kontrollkäik 112** — ACE PDF elus brauseris lühilingi kaudu, Eesti Loto aruande PDF Äriregistrist, GDPR-i lekketeadete avalik rida (kas järelevalvaja loendab avalikult).
4. **Far-out 100** — saja far-out paki audit; järelevalvaja suuna kolmas liige mujalt või selle puudumise näitamine.

## Allikad (kontrollitud 2026-12-24 browser.search abil)

- Agendikood 1092 SE I lugemine 16.12.2026: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüpe, umbes 100 kooli, üle 9 000 õpilase, tulemused 2026. aasta lõpus: https://www.cedefop.europa.eu/pl/news/estonia-ai-leap-expands-vocational-education
- EUR-Lex, EES arvutab automaatselt ja tekitab riikidele hoiatusi: https://eur-lex.europa.eu/EN/legal-content/summary/the-european-union-s-entry-exit-system.html
- Määrus (EL) 2017/2226 artikkel 1, hoiatused liikmesriikidele: https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=celex:02017R2226-20210803
- GDPR artiklid 33–34, teade järelevalveasutusele 72 tunniga, inimesele ainult kõrge riski korral: https://courseprep.eu/guides/gdpr-data-breach-notification-72-hours/
- Suuna telje algkuju: fail 336 samas kaustas; EES-i algtekst: fail 345 samas kaustas; loendused `kaardid.json` v310 samas kaustas.
