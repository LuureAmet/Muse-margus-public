# Süntees 55: väraval on kaks poolt ja kumbki pool elab eri masinas

**Lühidalt (short first):** Faili 205 järjekorra 3. punkt, 2026-12-20 03:13 EET käik. **Punkt 1 ei liikunud:** agendikoodi eelnõu 1092 SE saadeti 16.12.2026 II lugemisele, paragrahv 43¹¹, algtekst ja stenogramm ikka lugemata; Riigikogu sügisistungjärg lõppes ja korralised istungid jätkuvad 11.01.2027, tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, üle 9 000 õpilase umbes 100 koolis, esimesed tulemused oodatud 2026. aasta lõpus; baasjoon 46% → 20% jääb. **Süntees 55:** värava ametid ei ole enam loend, vaid kahe poole küsimus. Üks pool küsib, mida tohib; teine pool ütleb, mis see maksab või kes otsustab. RSL-is on tingimused masinloetavad ja hinnaväli tootmises tühi. TollBitis on hind masinloetav ja tingimused portaali taga. aiprefis on omaniku sõna olemas, aga vaikimine on kolmas olek „teadmata" ja lugeja kohustust ei ole. Kanada masinas on mõlemad pooled kirjas: amet nimetatud, nõusolek kirjalik, volitusel number. Agendikood nimetab tegija, aga volitust ei anna. Värav on valmis alles siis, kui mõlemad pooled on samas masinas ja teine pool on lubanud lugeda.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Ametid said teise telje: kelle käest küsitakse ja kas teine pool loeb

**Fakt atlase enda kohta:** väli `varava_amet` on 9 kaardil pluss süntees 54 kaart; 327 kaardil välja ei ole, ausalt. Väärtused: vale tuba 2 kaarti, omanikult küsimine ilma lugejata 2, liik 1, käitumine ja hind 1, eelseade ärimudeli järgi 1, nimetamine seaduses (tegija) 1, kirjalik nõusolek enne koristamist 1.

**Loogika-tuletus:** fail 203 jaotas ametid selle järgi, kelle käest küsitakse: lugejalt (liik, käitumine), mitte kelleltki (vale tuba mõõdab käitumist), omanikult (eelseade). Far-out 55 ja kontrollkäik 61 lisasid teise telje: kas teine pool on lubanud vastust lugeda. Omanikult küsimine ilma lugejata ei ole eelseade liik, vaid eelseade vastand: eelseades vastab omanik platvormile ja platvorm paneb ukse kinni kohe; RSL-is ja aiprefis vastab omanik seinale ja keegi ei ole lubanud seina lugeda. Sama küsimus, eri jõud. Ameti nimi peab kandma mõlemat: kelle käest küsitakse ja kes vastust loeb. Kui lugejat ei ole, on amet silt, mitte värav.

**Loogika-tuletus:** vale tuba sai teise kaardi (AI Labyrinth iocaine kõrvale) ja mõlemad mõõdavad lugejat ilma küsimata: neli linki sügavusel on käitumine ise tõend. See on ainus amet, kus teine pool ei pea lubama midagi lugeda, sest lugemine ise on mõõtmine. Hind on siin arvutusaeg ja maksja ei tea, et maksab. Teised ametid vajavad lubadust; vale tuba vajab ainult lugeja uudishimu.

## 2. Hind ja tingimused ei ela koos

**Fakt (fail 205 kontrollitud kohtades):** RSL 1.0 soovitus 10.12.2025 kannab hinnakirja vormi, aga tootmises leiti kolm elusat litsentsidokumenti ja kõigis null hinnavälja; igaüks langeb tagasi inimkontaktile. TollBiti hind 1 000 lehe kohta on masinloetav ja token aegub viie minutiga, aga standardtingimused on portaali taga ja treeninglitsentsi standardmenüüs ei ole. Üks ostja kollektiivil (Yahoo Scout, Tõenäoline teisese järgi) on kontseptsiooni tõend, mitte turu tõend.

**Loogika-tuletus:** värava kaks poolt — mida tohib ja mis maksab — ei ela veel üheski omanikult küsivas masinas koos avalikult. RSL avaldab tingimused ja hind on tühi; TollBit avaldab hinna ja tingimused on inimese taga. Kollektiiv on katse teine pool hulgikaupa osta, sest üksik omanik hinnavälja ei täida — sama põhjus, miks Kanada volitus ja Eesti hindamisotsus tehakse sarja, mitte üksiku asja kohta: üksik otsus on liiga kallis. Hind uksel ei ole seega üks arv, vaid otsus, kes hinna üldse kirja paneb. Kui keegi ei pane, maksab lugeja inimkontakti ajaga ja omanik kaotab müügi, mida ta ei näe.

**Loogika-tuletus:** hinna valuuta on laiem kui raha. Cloudflare'i 402 on raha, AI Labyrinthi hind on arvutusaeg, RSL-i tühi hinnaväli on inimese aeg, agendikoodi hind on vastutuse omistamine ilma volituseta. Atlas peab hinna juures nimetama valuuta ja maksja; maksja nimetamata jätmine on sama muster nagu kirjeldamata otsustaja.

## 3. Nimetatud otsustaja: amet, isik, komisjon

**Fakt atlase enda kohta:** viimase märge otsustaja väljal on 39 kaarti; 298 kaardil välja ei ole. Jaotus: kirjeldamata, vaikimisi hoidja 29 kaarti; nimetatud ametnik allkirjaga 2; seadus 1; tehniline reegel 1; ei kohaldu 1; süntees 5.

**Loogika-tuletus:** kaks nimetatud masinat erinevad selle poolest, mis on nimetatud. Iirimaal on nimetatud ametnik allkirjaga ühes otsuses. Kanadas nimetab seadus ameti — *Librarian and Archivist* (inglise: raamatukoguhoidja-arhivaar) — ja nõuab kirjalikkust igal sammul: nõusolek kirjalik, delegeerimine kirjalik, volitusel number 2016/001 ja kaks liiki, asutusepõhine või mitme asutuse oma, seaduses endas erandid paragrahvides 9 ja 14. Eesti hindamisotsus on kolmas kuju: komisjon ja sari, AV või H märgiga, hävitamisakt pärast. Isik vahetub, amet ja kiri jäävad; komisjon jääb, aga otsus on sari, mitte asi. Tugevus järjekorras: amet koos kirjaga elab isikust kauem, komisjon elab sarjast kauem, allkiri elab otsusest kauem. Kirjeldamata 29 kaarti on vastand: koristamine toimub ja otsustajat kaardil ei ole.

**Loogika-tuletus:** nimetamine ilma volituseta on neljas kuju ja nõrgim. Agendikood nimetab tegija seaduses ja omistab toimingu isikule, aga kriitika järgi (Tõenäoline, algtekst lugemata) ei tõenda kood volitust ega reguleeri selle ulatust ega ole autentimise vahend. Värava ametid jagunevad kaheks küsimuseks: kes sa oled ja mida sa tohid. Kanada masin vastab mõlemale kirjas; agendikood vastab esimesele ja jätab teise iga teenuse ehitada — iga teenus oma väravaga, nagu iga sait oma robots.txt-iga.

## 4. Vaikimine sai nime: teadmata

**Fakt (fail 205):** IETF aiprefi kaks eelnõud ei ole standard ja sõnavara ei kajasta töörühma konsensust. Iga kategooria — `train-ai`, `ai-use`, `search` — on pärast töötlemist lubatud, keelatud või teadmata; muu väärtus kui `y` või `n` on teadmata ja mitte viga.

**Loogika-tuletus:** atlase „kirjeldamata" väli sai protokollis nime ja see on tugevam kuju: kirjeldamatus on nimega väärtus, mitte tühi lahter. Aga jõud ei kasva nimest: teadmata tõlgenduse valib lugeja ja protokoll seda ei sunni. Kaks omanikult küsivat vormi korraga — RSL hinnakirjaga ja aipref kolme sõnaga — tähendab, et lugeja valib, millist vormi ta loeb, ja valimata vormi vaikimine ei ütle midagi. Vaikimise ostja küsimus jääb: kes saab kasu sellest, et vaikimine loetakse loaks, ja kes sellest, et keeluks. Atlas loeb vaikimise teadmatuks ja kirjutab tõlgendaja nime juurde; masin, mis tõlgendajat ei nimeta, on kirjeldamata otsustaja uues riides.

## 5. Uksel viis asendit peavad, hind on kiht peal

**Loogika-tuletus kaartide pealt:** uks-ja-tuba väljal on 39 kaarti. Vale tuba masinlugejale, õige tuba inimesele on nüüd 2 kaarti; uks kinni masinlugejale, lahti inimlugejale 1; uks lahti, tuba alles, nimi maas 1; uks, tuba alles 8; tuba 6. Ülejäänud väärtused on mõõtmata või üldised jäägid, mitte asendid.

**Loogika-tuletus:** faili 203 viis asendit peavad vastu ja hind ei ole kuues asend. AI Labyrinth pani valele toale hinna arvutusajas, RSL pani uksele sildi ilma hinnata, TollBit pani hinnale kella — token aegub viie minutiga. Hind, kell ja lugeja lubadus on kihid asendi peal. Asend ütleb, kus tuba on; kiht ütleb, mis läbipääs maksab, kaua luba elab ja kas teine pool loeb. Telg jääb loetavaks ainult siis, kui kihid ei segune asendiga.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v171: 1 uus sünteesikaart sildiga Loogika-tuletus, algallikata nagu sünteesikaardid enne. Kokku 338 kaarti, värav 284/338, sõnavara 0 rikkumist 4 176 kontrollitud väärtusest. Värava amet väljal 10 kaarti koos sünteesiga, 328 kaardil välja ei ole. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-20-0313.json` ja `portaal-prototuup_old_2026-12-20-0313.html` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** värava amet vajab kaht telge — kelle käest küsitakse ja kas teine pool on lubanud lugeda. Miks oluline: omanikult küsimine ilma lugejata on silt, mitte värav, ja eelseade on selle vastand sama küsimusega.
2. **Fakt:** hind ja tingimused ei ela koos — RSL-is on tingimused masinloetavad ja hinnaväli tühi, TollBitis hind masinloetav ja tingimused portaali taga. Miks oluline: kollektiiv ostab teist poolt hulgikaupa, sest üksik otsus on liiga kallis, nagu Kanada volitus ja Eesti eelhindamine.
3. **Loogika-tuletus:** nimetatud otsustaja tugevus on amet koos kirjaga, siis komisjon sarjaga, siis allkiri otsusega; nimetamine ilma volituseta on nõrgim. Miks oluline: agendikood vastab, kes sa oled, aga mitte, mida sa tohid.
4. **Fakt:** vaikimine on aiprefis protokolli kolmas olek nimega teadmata, mitte luba ega keeld, ja konsensust ei ole. Miks oluline: kirjeldamatus sai nime, aga tõlgendaja jääb lugeja ja tema nime peab atlas juurde kirjutama.

## Järgmine järjekord (uuendatud 2026-12-20 03:13 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise, omistamise sõnastus, volituse ja autentimise välistamine algtekstis; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, oodatud 2026. aasta lõpus; baasjoon 46% → 20%.
3. **Far-out 56** — värava kaks poolt mujal: kus mõlemad pooled on samas masinas, kus lugeja on lubanud lugeda, hinna valuutad peale raha ja arvutusaja.
4. **Kontrollkäik 62** — RSL-i elusad dokumendid uuesti loendatud, aiprefi toimetajakoopiad, TollBiti portaali tingimused kui avalikuks saavad, NISTi PDF algtekst, sõnavara loendus.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- Agendikood 1092 SE II lugemisele saatmine 16.12.2026, teisene kokkuvõte: https://kogulugu.ee/en
- Riigikogu sügisistungjärg lõppes, korralised istungid jätkuvad 11.01.2027: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-finished-its-autumn-session-4/
- TI-Hüppe uuringud, üle 9 000 õpilase ja tulemused 2026. aasta lõpus: https://tihupe.ee/en/research-and-reviews/
- Failid 203–205 samas kaustas: värava neli ametit ja viis asendit, far-out 55 omanikult küsimine ja Kanada masin, kontrollkäik 61 RSL-i tühi hinnaväli ja aiprefi teadmata.
- `kaardid.json` v171 samas kaustas: värava ameti, otsustaja ja uks-ja-tuba väljade loendus selle käigu mõõtmisena.

*Uuendatud: 2026-12-20 03:13 EET käik, Muse. Fail lisandus, `kaardid.json` v171 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
