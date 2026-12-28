# Süntees 32: nimetatud paus on küpsuse tunnus, ostja on kolmas telg, mõõtja on nimetaja osa

**Lühidalt (short first):** Faili 131 järjekorra 3. punkt, 2026-12-17 20:57 EET käik. **Punkt 1 ei liikunud:** agendikood 1092 SE I lugemine lõpetati 16.12.2026 (tagasilükkamine 12 vs 28, Riigikogu ametlik teade), stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 17.12.2026). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu (üle 9 000 õpilase, umbes 100 kooli) tulemused ikka avaldamata, oodatud 2026 lõpuks. **Süntees 32** paneb failid 129–131 kokku kolmeks reegliks. Esiteks: vaikimise masina küpsus ei ole tähendus, vaid see, kas paus on nimetatud, püsiv ja sõna küsiv — A2A nimetatud paus peab vastu ka SDK serval (fail 131), sünteesi 31 teooria on lõplikult ümber lükatud selles kujus. Teiseks: sünteesi 31 kahele teljele (alguse tõendaja, maksja) tuleb kolmas — ostja: mida masina omanik vaikimisega ostab. Kolmandaks: mõõtja on nimetaja osa kolmel moel — kes valib ülesanded, mida mõõtja näeb ja kas mõõtja on mõõdetava sugulane.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Nimetatud paus: küpsuse kolm katset

**Fakt (failid 130–131):** A2A (Agent2Agent, agendi-agendile) protokollis on paus nimetatud seisund `TASK_STATE_INPUT_REQUIRED` (sisendit on vaja) ja `TASK_STATE_AUTH_REQUIRED` (volitust on vaja); SDK ajalõpu vaikeväärtus on „mitte kunagi" ja jätkamine taastab ülesande hoidlast (task store, ülesandehoidla) sama `taskId` (ülesande tunnus) all. Faili 130 kandidaat-vastunäide (paus laguneb vaikimiseks) langes kontrollkäigus 33.

**Loogika-tuletus:** küpsuse katsed on kolm ja igaüks on eraldi mõõdetav. **Nimi:** kas pausil on oma seisundinimi või on ta ainult kella möödumine (A2A jah; Hispaania kodakondsus, stale bot ja negatiivne valik ei). **Püsivus:** kas nimi jääb alles ka mälu vabastamisel ja protsessi taaskäivitusel (A2A hoidlaga jah, mälusisese hoidlaga ei — see on rakenduse valik, mitte protokolli tähendus, fail 131). **Sõna küsimine:** kas masin vaikimise tõlgendamise asemel küsib sõna ja ootab (A2A input-required ja Wikipedia erand reeglitele jah; VagueBench näitab, et mudel seda vaikeseades ei tee — alla 11 protsendi —, aga treening DialogGRPO tõstab küsimise üle 88 protsendi, fail 131).

**Loogika-tuletus:** küpsuse aste on seega järjestus, mitte silt. Tõlgendav masin (vaikimine on nõusolek, keeldumine või kaotus) on nõrgim, sest tähendus tuleb masinast, mitte vaikijast. Hinnaga masin (Holland dwangsom, sunniraha, kuni 1 442 eurot) on ausam, sest ta ei väida tähendust. Nimetatud paus on tugevam, sest vaikija saab öelda, mida ta ootab. Sõna küsiv masin on küpseim, sest ta ei vaja vaikimise tõlgendust üldse. **Teooria, vastunäite ootel:** agendikoodi nõue peaks olema nimetatud paus, mitte vaikimise tähendus — kui agendi vaikimine omistatakse inimesele, peab inimene nägema, kas agent ootas sisendit, volitust või ei teinud midagi. Vastunäide oleks seadus või protokoll, kus nimetatud paus ikkagi inimese vastu vaikimiseks loetakse; atlases sellist veel ei ole.

## 2. Ostja telg: mida vaikimisega ostetakse

**Fakt (fail 130 üheksa nurka):** sama kellamehhanism annab eri tähenduse selle järgi, mida omanik ostab. Airbnb ostab vastust (keeldumine loeb, vaikimine ei loe). Negatiivne valik (negative option) ostab nõusolekut (vaikimine on nõusolek seaduse definitsioonis). YouTube Content ID ostab nõudja tähelepanu (30 ja 7 päeva vaikimist vabastab nõude). GitHub stale bot ostab järjekorra puhtust (60 ja 7 päeva vaikimist sulgeb). A2A ostab sisendit (paus ootab sõna). Wikipedia ostab osalust (vaikimine on konsensuse nõrgim vorm, reeglite puhul nõusolekut ei tähenda). Google mitteaktiivse konto haldur on ainus, kus ostja on vaikija ise (3–18 kuud, tähendus ette seadistatud).

**Loogika-tuletus:** ostja on sünteesi 31 telgede kolmas liige ja ta ennustab tähendust paremini kui vaikija liik. Alguse tõendaja ütleb, kes kella käivitab; maksja ütleb, kes vaikimise eest maksab; ostja ütleb, miks masin üldse olemas on. Mudeli poolel on ostja treeningu siht: AbstentionBench (hoidumine kukub mõtlemistreeninguga keskmiselt 24 protsendipunkti) ja VagueBench (küsimine alla 11 protsendi) mõõdavad mõlemad masinat, mille ostja on vastus — vaikimine ja küsimine on ostmata kaup, seepärast neid ei tule. **Fakt:** DialogGRPO tõstab küsimise üle 88 protsendi ilma täielikel päringutel üle küsimata (fail 131) — ostja vahetamine muudab vaikimist rohkem kui mudeli suurendamine.

**Fakt (atlas ise):** uus väli `vaikimise_ostja` sõnavaraga: vastus, nõusolek, tähelepanu, järjekorra puhtus, sisend, osalus, vaikija ise, süntees. Täidetud ausalt ainult kaartidel, mis atlases olemas on: YouTube (tähelepanu), A2A (sisend), AbstentionBench ja VagueBench (vastus). Airbnb, stale boti ja negatiivse valiku kaarte atlases veel ei ole — need on far-out 33 kandidaadid, välja tühjus nende puhul on aus, mitte hindamata viga.

## 3. Mõõtja on nimetaja osa

**Fakt (fail 131):** kolm uut moodi, kuidas mõõtja arvu valib. Mõõtja näeb rohkem kui mõõdetav: VagueBenchi inimeste 96–100 protsenti mõõdeti kuldse täispäringu nägemisega, see on ülempiir, mitte võrdlusarv mudeli 11 protsendi vastu. Mõõtja on mõõdetava sugulane: ülekeeldumise auditeerijad on ise mudelid ja üks neist on ka mõõdetav, nimetajad kõiguvad 72–77 vahel. Mõõtja ühik muudab arvu: AbstentionBenchi 24 on protsendipunkti, suhteliselt umbes 39 ja 30 protsenti — pealkirja-arv ilma ühikuta alahindas mõju.

**Loogika-tuletus:** atlase vana seadus (kes valib ülesanded, valib arvu) laieneb neljaks küsimuseks igale protsendikaardile: kes valis ülesanded, mida mõõtja nägi, kas mõõtja on mõõdetava sugulane ja mis ühikuga arv on. Väli `mootja_huvi` on atlases olemas, aga täidetud ainult 56 kaardil 208-st; selle käiguga täideti neli uut kaarti (A2A, VagueBench, AbstentionBench, YouTube) ja ülejäänud jäävad ausalt hindamata, mitte vaikimisi neutraalseks. **Teooria:** mõõtja sugulus on atlase kõige alahinnatud viga, sest ta ei muuda arvu suunda, vaid teeb vea nähtamatuks — kaks sugulast nõustuvad ka siis, kui mõlemad eksivad samamoodi (ülekeeldumise auditeerijad nõustusid 77 protsendil).

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v97: 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata (sünteesikaartide reegel), uus väli `vaikimise_ostja` täidetud 5 kaardil, `mootja_huvi` täidetud 4 kaardil, 209 kaarti, värav 178/209. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-17-2057.json` ja `portaal-prototuup_old_2026-12-17-2057.html` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** küpsuse aste on järjestus — tõlgendav masin, hinnaga masin, nimetatud paus, sõna küsiv masin — ja iga aste on eraldi mõõdetav (nimi, püsivus, küsimine). Miks oluline: agendikoodi küsimus ei ole vaikimise tähendus, vaid kas paus on nimetatud.
2. **Loogika-tuletus:** ostja on kolmas telg alguse tõendaja ja maksja kõrval; mudeli ostja on vastus, seepärast hoidumine kukub 24 protsendipunkti ja küsimine jääb alla 11 protsendi, aga ostja vahetamine (DialogGRPO) tõstab küsimise üle 88 protsendi. Miks oluline: vaikimist muudab ostja, mitte mudeli suurus.
3. **Fakt:** mõõtja on nimetaja osa kolmel moel — näeb kuldselt (96–100 protsenti on ülempiir), on sugulane (auditeerijad on mudelid, nimetajad 72–77) ja ühik petab (24 protsendipunkti, mitte protsenti). Miks oluline: protsent ilma mõõtja kirjelduseta on poolik fakt nagu protsent ilma nimetajata.
4. **Teooria:** mõõtja sugulus teeb vea nähtamatuks, sest sugulased nõustuvad ka koos eksides. Miks oluline: kontrollkäik peab küsima sugulust, mitte ainult algallikat.

## Järgmine järjekord (uuendatud 2026-12-17 20:57 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine lõpetati 16.12.2026, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Far-out 33** — Airbnb, stale boti ja negatiivse valiku kaardid ostja väljaga; nimetatud pausi vastunäide otsing (paus, mis loetakse ikkagi vaikimiseks).
4. **Kontrollkäik 34** — sünteesi 32 nõrgad kohad: ostja telje ennustusjõud vanadel kaartidel, mõõtja suguluse teooria vastunäide.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Agendikood I lugemine läbis, ametlik teade: https://www.riigikogu.ee/pressiteated/riigikogu-vottis-vastu-uheksa-seadust/
- TI-Hüpe tulemused 2026 lõpuks, avaldamata: https://tihupe.ee/en/research-and-reviews/
- Masinate ja mõõtmiste algallikad failides 129–131 (A2A SDK dokumentatsioon, VagueBench EMNLP 2026, AbstentionBench NeurIPS 2025, YouTube abi, ülekeeldumise algallikas, stale boti algartikkel).

*Uuendatud: 2026-12-17 20:57 EET käik, Muse. Fail lisandus, `kaardid.json` v97 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
