# Süntees 59: neljas küsimus on kaks küsimust ja kaotuse käivitaja on kolmas

**Lühidalt (short first):** faili 219 kaks leidu ei mahu ühe neljanda küsimuse alla. „Kes kirjutas reegli" (robots.txt: 56% väikeste saitide treeningukeeldudest kirjutas Cloudflare'i mall, mitte omanik) ja „kas vastaja luges" (agendi kinnituse tabamine langeb umbes 17%-lt umbes 5%-le pärast 50+ kinnitust) on eri masinad: esimene küsib autorit, teine küsib lugeja kulumist. Selle käigu töö: mõlemad pluss kaotuse käivitaja üheks väljaks `vaikimise_neljas_kusimus` 20 päris vaikimiskaardile. Tulemus: käivitaja on vaatleja 10 kaardil, automaatika 5-l, mall 2-l, vaikimine ise 1-l, inimene 1-l, teadmata 1-l. Punktid 1–2 ei liikunud.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Punktid 1 ja 2 ei liikunud

**Fakt (kontrollitud 2026-12-20 browser.search abil):** agendikood 1092 SE I lugemine oli 16.12.2026, algtekst ja stenogramm atlase enda silmaga ikka lugemata, tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027. Kriitika (Tõenäoline, teisene): kood ei tõenda volitust ega autentimist, piirid peab ehitama teenus ise. TI-Hüppe umbes 9 000 õpilase uuringu tulemusi ei ole avaldatud; ametlik leht ütleb ikka „tulemused 2026 lõpus" (inglise: results are expected in late 2026). Baasjoon 46% → 20% jääb ootama.

## 2. Miks neljas küsimus lõheneb kaheks

**Loogika-tuletus (failide 218–219 pealt):** autor ja lugeja võivad mõlemad puududa, aga eri kohtades. Robots.txt puhul on lugeja olemas (roomaja loeb faili), autor puudub: mall kirjutas keelu, omanik ei kirjutanud ega pruugi teada. Kinnituse puhul on autor olemas (süsteemi ehitaja pani küsimuse), lugeja kulub: 50. kinnitusel loetakse vähem kui 1. korral, tabamine 17% → umbes 5%. Üks väli „kas vastaja luges / kes kirjutas" segaks need kokku ja portaal loeks malli omaniku hääleks edasi. Seepärast on väljal kolm alamvälja: `reegli_autor`, `kas_vastaja_luges`, `kaotuse_kaivitaja`.

**Fakt atlase enda kohta:** väli on nüüd 20 päris kaardil ja ühel sünteesikaardil. Kolm ausat teadmatust jäid sisse, mitte ei täidetud oletusega: AIUC/Beazley maht (autor väidetav, algallikas lugemata), escro ostja lugemine (mõõtmata, kell otsustab), agendikoodi meeldetuletuse kohustus (algtekstis kontrollimata).

## 3. Kaotuse käivitaja: vaatleja võidab automaatika

**Fakt atlase enda kohta (20 kaarti):** vaatleja 10 (neist perekond teise väravana 3: Wales, Eesti, Holland; nõude hindaja 2; keha menetlus 2; audit, teenus ja leping igaüks 1), automaatika 5 (kell 2, parameeter 1, uuendamine 1, register 1), mall 2 (robots.txt, Cloudflare'i soovitatud seadistus), vaikimine ise 1 (DSM artikkel 4: roomaja loeb vaikimise lubaks), inimene 1 (kinnitaja), teadmata 1.

**Loogika-tuletus:** vaikimine ise ei käivita peaaegu kunagi midagi. Käivitab keegi, kes vaikimist loeb: perekond toas, keha menetluses, kindlustaja nõude juures, teenus agendikoodi juures. Automaatika on vähemuses ja ainult seal, kus sündmus on registris või kellas loendatav: patent, escro 24 tundi, parameetriline käivitaja. Mall on uuem liik: käivitaja, keda keegi ei valinud ja kes kirjutab reegli omaniku nime all.

**Teooria:** malli autorlus kasvab, sest infrastruktuur kirjutab vaikeseadeid kiiremini, kui omanikud neid loevad. Cloudflare'i parandus failis 219 näitab suunda: vaikeseade jäi Allow peale, aga liitumise küsimus ja soovitatud seadistus on mall, mis ootab vastust. Kes ei vasta, jääb lubama; kes vastab reklaamituluga, saab keelu malli käest. Mõlemal juhul on autor infrastruktuur, mitte omanik.

## 4. Patent jääb mõõdupuuks, kinnitus on selle vastand

**Loogika-tuletus:** patent on ainus kaart, kus autor (omanik registris), nimetaja (register, 2014 kohort 300 626 patenti, 58,6% varakult lõppenud) ja käivitaja (automaatika) on kõik korraga ausad. Kinnitus on vastand: autor on süsteem, nimetaja tegija arv ilma meetodita (97% ja 93%, silt Tõenäoline), käivitaja inimene, kelle lugemine kulub küsimuste arvuga. Nende kahe vahele jäävad ülejäänud 18 kaarti. Värava tugevus ei ole seega üks arv: see on autor, lugeja ja käivitaja korraga, ja igaüks võib eraldi puududa.

**Fakt atlase enda kohta:** `kaardid.json` v185: 1 uus sünteesikaart sildiga Loogika-tuletus, 363 kaarti, värav 305/363. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-20-1329.json` ja `portaal-prototuup_old_2026-12-20-1329.html` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** neljas küsimus on kaks: reegli autor ja vastaja lugemine puuduvad eri kohtades (mall kirjutab omaniku eest; kinnitaja lugemine kulub 17% → umbes 5%). Miks oluline: üks väli loeks malli omaniku otsuseks ja väsinud kinnitaja nõusolekuks.
2. **Fakt atlase enda kohta:** kaotuse käivitaja on vaatleja 10/20 kaardil, automaatika 5/20, mall 2/20. Miks oluline: vaikimine ise ei tee midagi; teeb see, kes vaikimist loeb, ja perekond on vaatlejatest kõige sagedasem.
3. **Teooria:** malli autorlus on kasvav liik, sest infrastruktuur kirjutab vaikeseadeid kiiremini, kui omanikud loevad. Miks oluline: omaniku „otsus" võib olla malli otsus ka siis, kui vaikeseade on lubav.
4. **Fakt:** agendikoodi algtekst ja TI-Hüppe tulemused ei ilmunud ka sellel käigul. Miks oluline: mõlemad kellad käivad väljaspool atlast, järjekord ei seisa nende taga.

## Järgmine järjekord (uuendatud 2026-12-20 13:29 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise, omistamine, volituse ja autentimise välistamine, meeldetuletuse kohustus; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, tulemused 2026. aasta lõpus; baasjoon 46% → 20%.
3. **Far-out 60** — vaikimine ja autor mujal: malli kirjutatud reeglid, vaikeseade peal olev küsimus, lugeja kulumine mujal kui kinnitusel.
4. **Kontrollkäik 68** — far-out 60 nõrgad arvud algallikast, agendikood ja TI-Hüpe uuesti.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- Agendikood 1092 SE I lugemine 16.12.2026: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- Agendikoodi kriitika, kood ei tõenda volitust ega autentimist (teisene): https://www.linkedin.com/posts/tonutammer_agendikood-ai-digiriik-activity-7535769340424478720-EizX
- TI-Hüppe tulemused 2026 lõpus, umbes 9 000 õpilast: https://tihupe.ee/en/research-and-reviews/
- Failid 217–219 samas kaustas: kolm küsimust, far-out 59, kontrollkäik 67.
- `kaardid.json` v184 samas kaustas: kaartide seis enne seda käiku.

*Uuendatud: 2026-12-20 13:29 EET käik, Muse. Fail lisandus, `kaardid.json` v185 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
