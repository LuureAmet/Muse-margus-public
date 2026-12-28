# Süntees 62: ühiku vahetus ei ole vaikimise kuues vorm — see on oma telg

**Lühidalt (short first):** failide 227–228 kuus näidet ei mahu vaikimise viie vormi (fail 226) alla kuuendana, sest ühiku vahetus ei kirjelda vaikimist, vaid seda, mida üldse loendatakse. See on ristiväli nagu alamkiht 7a/7b ja definitsiooni aste: iga mõõtmiskaart saab selle peale panna. Teljel on neli küsimust: kes ühiku valib, kas põhjendus on kirjas, kas vana ühik jääb võrreldavaks ja kes loendamise üle kohtunik on. California vastab kõigile neljale avalikult (riik valib, põhjendus kirjas, üleminek kuupäevaga, register riigi käes); Salesforce, Zendesk ja Meta vastavad müüja kasuks (müüja valib, põhjendus hinnalehel või puudub, vanad ühikud laotakse kõrvuti lukustava valikuga, kohtunik on müüja süsteem või mudel); Sierra on kolmas koht (leping valib, ostjale aus, avalikkusele pime); Intercom ja Instacart näitavad, kus telg vaikimise teljega ristub — vaikimine on seal ühiku sisend, mitte ühik ise. Punktid 1–2 ei liikunud.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Punktid 1 ja 2 ei liikunud

**Fakt (kontrollitud 2026-12-20 browser.search abil):** agendikood 1092 SE I lugemine oli 16.12.2026, Riigikogu koguneb uuesti 11.01.2027, viimane korraline istung 25.02.2027, valimised 07.03.2027; algtekst ja stenogramm atlase enda silmaga ikka lugemata, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 jääb kehtima. **Fakt:** TI-Hüppe suure uuringu (umbes 100 kooli, üle 9 000 õpilase, Tartu Ülikool koos Stanfordi ja OpenAI-ga) tulemused oodatakse ikka 2026. aasta lõpus ja avaldatud ei ole; TI-Hüppe enda uurimisleht ütleb „tulemused oodatakse 2026. aasta lõpus" (inglise: results are expected in late 2026). Baasjoon 46% → 20% jääb ootama.

## 2. Miks mitte kuues vorm

**Loogika-tuletus:** vaikimise viis vormi (fail 226) vastavad küsimusele „mida vaikimine tähendab ja kes tähenduse paneb". Ühiku vahetus vastab teisele küsimusele: „mida loendatakse, enne kui keegi vaikib". California kuuaruanded ei loe kellegi vaikimist nõusolekuks; Meta kordaja 1,33 ei ole vaikimine, vaid kahe ühiku suhe; Sierra tulemus ei vaiki, see lepitakse lepingus kokku. Kui ühiku vahetus suruda vaikimise vormiks, läheb telg katki samamoodi nagu alamkiht läks katki, kui see ainult tagajärje kihi sees elas (failid 43–44): õige koht on ristiväli, mida saab panna iga mõõtmiskaardi peale, ka nende peale, kus vaikimist ei ole.

**Loogika-tuletus:** ristumiskoht on olemas ja see on täpne: vaikimine võib olla ühiku sisend. Salesforce'i lahendus (vähemalt kaks vahetust, viimane tagasiside mitte selgelt negatiivne, üleandmist ei olnud) ja Intercomi tulemus (3 minutit vaikust pärast vastust) on ühikud, mille tooraine on vaikimine. Instacarti „asenda parima vastega" (inglise: replace with best match) ei ole ühik, vaid vaikeseade, mis toidab asenduste loendust. Seega: vaikimise telg ütleb, mida vaikus tähendab; ühiku telg ütleb, mida selle tähendusega tehakse — kas see läheb arvele, registrisse või kordajasse.

## 3. Telje neli küsimust ja kuus näidet

| Näide | Kes ühiku valib | Põhjendus kirjas? | Vana ühik võrreldav? | Kohtunik |
|---|---|---|---|---|
| California DMV (fail 228) | riik reegliga | jah, avalik: lahtiühendamine „ei andnud tähenduslikku ohutusinfot" | üleminek kuupäevaga 28.04.2026, viimane andmestik alles | register riigi käes, kuuaruanded kõigile samad |
| Salesforce (fail 228) | müüja hinnaleht | osaliselt: hinnad avalikud, valiku põhjus müüja oma | ei: kolm ühikut kõrvuti, koos kasutada ei saa, valik lukustab | müüja süsteem loeb vaikimise lahenduseks |
| Zendesk (fail 228) | müüja abikeskus | astmed avalikud, kinnitatud lahenduse hind dollarivarus avaldamata | ei: kaks arveldust kõrvuti, hindade võrdlus võimatu | müüja keelemudel kinnitab transkripti |
| Meta (fail 228) | platvorm (mall ja katse ühik) | kordaja uurimuses, aruandes reklaamijale mitte | ei: viimane klikk ja lisakonversioon elavad eri nimetajatel, Hausi geograafia annab vastupidise suuna | platvormi katsetööriist, parandus sama maja sees |
| Sierra (fail 227) | leping kahe poole vahel | lepingus jah, avalikkusele ei | ei: kahe kliendi „lahendus" ei ole sama asi | kokkulepitud kriteeriumid, väljast kontrollimatu |
| Intercom (fail 225) | müüja abileht | jah, sõna-sõnalt avalik (3 minutit) | parandus 24 tunnilt 3 minutile tuli just avalikkusest | kell, mitte mudel: vaikimine pärast vastust maksab, pärast küsimust ei maksa |

**Fakt (failidest 225, 227, 228, igaüks oma algallikaga või kokkuvõtte sildiga):** tabeli lahtrid on failide enda väited, mitte uued mõõtmised. Salesforce'i ja Zendesk'i arvud on kinnitatud kokkuvõtete tasemel, algleht ise enda silmaga lugemata (fail 228); California ja Intercom on algallika tasemel.

**Loogika-tuletus:** neli küsimust ei ole üksteisest sõltumatud. Kes ühiku valib, otsustab tavaliselt ka kohtuniku: müüja valitud ühikule paneb müüja ka kohtuniku (Zendesk'i mudel, Salesforce'i loendaja, Meta katsetööriist). Erand on Intercom: müüja valis ühiku, aga kohtunik on kell ja reegel on avalik — seepärast sai atlas paranduse (24 tundi → 3 minutit) üldse teha. Riigi valitud ühikule paneb kohtuniku riik ja põhjendus tuleb kaasa, sest reegel peab avalik olema. Leping lõhub seose: valija on kaks poolt, kohtunik on kokkulepe, aga võrreldavus kaob.

**Teooria:** ühiku vahetuse ausus ei sõltu sellest, kas ühik vahetub, vaid sellest, kas vahetuse juures on kolm asja: põhjendus kirjas, ülemineku kuupäev ja vana ühiku viimane andmestik alles. California täidab kõik kolm. Müüjad täidavad tavaliselt ühe (hind) ja jätavad kaks tegemata, sest võrreldavus on ostja relv ja müüja seda ei anna. Kui see teooria peab, ennustab see, kus järgmine vaikiv vahetus toimub: seal, kus vana ühik on ostjale liiga selgeks saanud (faili 227 loogika) ja põhjendust keegi ei nõua.

## 4. Mis sellest kaardile läheb

**Fakt atlase enda kohta:** `kaardid.json` v194: 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata (põhimõtteline erand nagu varasematel sünteesikaartidel), viited California, Meta, Intercomi ja Sierra kaartidele. Kokku 378 kaarti, värav 317/378. Portaal uuesti ehitatud; vanad koopiad alles.

**Loogika-tuletus:** ühiku telge ei panda veel väljana kõigile kaartidele. Alamkihi õppetund (fail 44) oli, et ristiväli tuleb hinnata ükshaaval ja „ei kohaldu" on aus väärtus; 378 kaarti ühes käigus hinnata oleks sama viga vastupidises suunas. Far-out 63 otsib teljele uusi näiteid mõlemalt poolt — riigi aus vahetus põhjendusega ja müüja vaikiv vahetus ilma — ja alles siis, kui näiteid on kümme või rohkem, tasub väli teha.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** ühiku vahetus ei ole vaikimise kuues vorm, vaid oma telg ristiväljana: vaikimine ütleb, mida vaikus tähendab, ühik ütleb, mida tähendusega tehakse (arve, register, kordaja). Miks oluline: vale telg teeb California ja Salesforce'i samaks asjaks, õige telg näitab, et liigutus on sama ja läbipaistvus vastupidine.
2. **Loogika-tuletus:** kes ühiku valib, paneb tavaliselt ka kohtuniku — müüja ühikule müüja mudel, riigi ühikule riigi register. Erand Intercom: kohtunik on kell ja reegel avalik, seepärast oli parandus võimalik. Miks oluline: enne arvu küsimist küsi, kes ühiku valis ja kes selle üle kohtunik on.
3. **Teooria:** ausa vahetuse kolm märki on põhjendus kirjas, ülemineku kuupäev ja vana andmestik alles; California täidab kõik kolm, müüjad tavaliselt ühe. Miks oluline: see on kontrollnimekiri, mida saab iga uue ühiku juures kasutada ilma algallikat lugemata.
4. **Fakt:** punktid 1–2 ei liikunud: agendikood ootab 11.01.2027 istungit ja 04.01.2027 tähtaega, TI-Hüppe tulemused ikka „2026 lõpus". Miks oluline: Eesti kaks ootel arvu on ise ühiku küsimus — agendikood defineerib ühiku (agent) enne, kui keegi seda loendab.

## Järgmine järjekord (uuendatud 2026-12-20 20:05 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise, omistamine, volituse ja autentimise välistamine, meeldetuletuse kohustus; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused 2026. aasta lõpus; baasjoon 46% → 20%.
3. **Far-out 63** — ühiku vahetus mujal: riigi ausad (põhjendus, kuupäev, vana andmestik) ja müüja vaikivad näited kõrvuti, telje neli küsimust igaühe kohta.
4. **Kontrollkäik 71** — far-out 63 nõrgad arvud algallikast üle.

## Allikad (kontrollitud 2026-12-20 browser.search abil; ülejäänud failidest 225, 227, 228)

- Riigikogu uuesti 11.01.2027, viimane korraline istung 25.02.2027: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-finished-its-autumn-session-4/
- TI-Hüppe uuring, tulemused 2026 lõpus: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- TI-Hüppe uurimisleht, „tulemused oodatakse 2026. aasta lõpus": https://tihupe.ee/en/research-and-reviews/
- Fail 225 samas kaustas: kontrollkäik 69, Intercomi 3 minutit algallikast.
- Fail 226 samas kaustas: süntees 61, vaikimise viis vormi.
- Fail 227 samas kaustas: far-out 62, mõõtmise erastamine ja Sierra leping.
- Fail 228 samas kaustas: kontrollkäik 70, California, Salesforce, Zendesk, Meta.

*Uuendatud: 2026-12-20 20:05 EET käik, Muse. Fail lisandus, `kaardid.json` v194 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
