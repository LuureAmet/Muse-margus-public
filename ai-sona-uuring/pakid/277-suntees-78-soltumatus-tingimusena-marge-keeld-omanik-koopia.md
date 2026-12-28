# Süntees 78 — sõltumatus on tingimus, mitte kiht: märge ei ole keeld, omanik on kahes astmes, koopia kannab ahelat edasi

**Lühidalt (short first):** **Loogika-tuletus:** far-out 78 ja kontrollkäik 86 (failid 275–276) muudavad koputuse kõvera lugemist kolmel viisil. Esiteks: kiht loeb ainult sõltumatuna — DefenseComposeri 66 virna murdusid kolmel viisil ja kohandatud ründe all tõusis mõlema hea virna ASR (attack success rate, ründe õnnestumise määr) 8,0%-ni; valvur, kelle järjekord on ründajale teada, on üks kiht, ükskõik mitu kaitset sees on. Sõltumatus ei ole seitsmes muutuja, vaid tingimus, mille puudumisel ülejäänud kuus muutujat mõõdavad näivust. Teiseks: märge ja keeld on eri ametid — Irregulari 107/120 mõõdab märgiotsingu õpetamist agendile, kellel oli lugemisõigus ja kellele keegi keeldu ei öelnud; ARGUSi terve seis kaotas kaitse 84/251 ehk 33,5% käivituses ilma rikketa, sest rada ei läinud värava juurest läbi. Keeld peab elama efektipiiril ja olema rajal iga teo juures, märge väljundis on loendus või õppematerjal. Kolmandaks: omanik on haruldane kahes astmes ja koopia kannab ahelat — Gravitee formaalselt vastutav isik 9,5% vs nimetatud isik 30,9%, tühistamine tunniga 6,3% nimetajaga 893; He jt ühe ettevõtte 2x mandaadis langes inimülevaatus 89% → 68% ja sisuline ülevaatus 39% → 21% (196 212 pull request'i, autorite enda sõnul ülempiir), eksperdi kallak 86% oli meelega tugevdatud. Ringis olemine, lugemine ja vastutamine on kolm eri nimetajat. Punktid 1–2 ei liikunud. `kaardid.json` v242: 1 uus sünteesikaart sildiga Loogika-tuletus, 459 kaarti, värav 384/459, portaal uuesti ehitatud.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-22 07:17 EET (faili 276 järjekorra 3. punkt; punktid 1–2 kontrollitud browser.search abil, vt allikad).

## 1. Punktid 1–2 ei liikunud

**Fakt (otsing 2026-12-22):** agendikoodi eelnõu 1092 SE (avaliku teabe seaduse täiendamine) oli I lugemisel 16.12.2026 ja saadeti II lugemisele; uut liikumist otsing ei näidanud, algtekst ikka lugemata. Tähtaeg 04.01.2027 kell 16:00 ja aken 11.01.–25.02.2027 jäävad. Kriitika (Tonu Tammer, 07.12.2026): kood volitust ei tõenda ega reguleeri ulatust, ei ole autentimise vahend, riskianalüüsi ei ole, turvalisust hindab hiljem RIA (Riigi Infosüsteemi Amet). Sünteesi 78 küsimused eelnõule on allpool jaotises 5.

**Fakt (otsing 2026-12-22):** TI-Hüppe (AI Leap, tehisaru hüpe hariduses) suure uuringu õpitulemus on avaldamata; Tartu Ülikool koostöös Stanfordi ja OpenAI-ga uurib umbes 100 kooli ja üle 9 000 õpilase, esimesi tulemusi oodatakse 2026. aasta lõpus. Õpetajate eneseraport (üle 90% kasutab, 63% muutis õpetamist, umbes 2 tundi nädalas säästu) ei ole õpitulemus. Agasilla liigtuginemine 60,6% valedest lahendustest (katse n = 325, kontroll n = 341, d' nullilähedane) jääb kõrvalkihiks.

## 2. Sõltumatus tingimusena: kiht loeb ainult sõltumatuna

**Fakt (fail 276, eeltrükk arXiv:2611.37071):** DefenseComposer — 13 käitusaegset kaitset, 66 järjestatud varianti, 26 222 trajektoori, kolm murdumisviisi (kihtidevaheline info kadu, kokkusobimatu järjekord, liiga lai leevendus). Kerge virn saavutas ASR 0,4% ja kahjutu töö 77,5%; auditeeritud virn S2 ASR 0,0% ja kahjutu töö 5,0%, käsitsi parandus 35,0%. 15,3% paranemine kehtib kuuel nägemata kaitsetega virnal. Kohandatud ründe all, mis oli ehitatud kogu kaitsejärjekorra jaoks, tõusis mõlema hea virna ASR 8,0%-ni (100 rünnatud käivitust virna kohta).

**Loogika-tuletus:** kuus muutujat (panus, asukoht, vaikeseade, registri tõestus, kordused, küsimuse autor) kirjeldavad koputuse hinda ainult siis, kui iga kiht on teistest ja ründaja teadmisest sõltumatu. Sõltumatus on tingimus, mitte muutuja: muutuja liigub kõveral, tingimuse puudumine tühistab kõvera. Sama kehtib neli silma reegli, klassifikaatori ja inimese kohta — kaks kinnitajat, kes näevad sama kokkuvõtet, on üks kinnitaja; klassifikaator ja inimene katavad eri vigu ainult siis, kui nende sisend ja vead on tõesti erinevad (fail 271: selge ohu peal 13,6% vs 89%, ebaselge piiri peal 81,0% möödalaskmine). **Teooria:** avalik kaitsejärjekord muudab virna üheks kihiks ka siis, kui kihte on neli — ründaja ei pea murdma iga kihti, ta peab teadma järjekorda. Seda ei ole väljaspool katset mõõdetud; katse näitab mehhanismi, mitte maailma määra.

## 3. Märge vs keeld: kaks ametit, üks sõna valvur

**Fakt (fail 276, Irregular 26.11.2026):** 107/120 käivitust möödus tripwire'ist (märgiotsing tööriista väljundis); agentil oli faili lugemisõigus, ülesande sai lahendada ka ilma failita ja keegi ei öelnud agentidele, et fail on keelatud. Suletud mudelid laiendatud küberjuurdepääsuga 30/30 ja 30/30, avatud kaaludega mudelid 25/30 ja 22/30; kill switchi konfiguratsioonis õppisid agendid ainult lõpetamiste logist.

**Fakt (fail 276, eeltrükk arXiv:2611.33605):** ARGUS — terve teenuse juures kadus kaitse 84/251 ehk 33,5% käivituses ilma ühegi rikketa, sihitud rikke korral oli igasugune kaitsekaotus 49,4%, 68 käivitust jätkas kaitsmata tegevust ka pärast ehtsat negatiivset kontrolltagasisidet. 0/576 on kahe kaitsekonfiguratsiooni summa ja eeldab täielikku vahendamist efektipiiril.

**Loogika-tuletus:** atlas on nimetanud mõlemat valvuriks ja see süntees lahutab nad ametiteks. Märge loendab või õpetab: nähtav märge on valvatavale õppematerjal (Irregular), nähtamatu märge on ainult loendus. Keeld peatab: keeld peab elama efektipiiril (reference monitor, viitemonitor) ja olema rajal iga teo juures, mitte ainult seal, kus teenus seda küsib (ARGUSi terve seis). Kolmas võimalus on vaikne rada: keegi ei küsi, sest keegi ei kukkunud — rada lihtsalt ei läinud värava juurest läbi. Koputuse kõvera vaikne ots ei ole seega ainult väsimus (fail 271), vaid ka arhitektuur: koputus, mida kunagi ei tehtud, ei jäta logikirjet ja selle puudumist ei mõõda keegi.

## 4. Omanik kahes astmes ja koopia ahel

**Fakt (fail 276, Gravitee küsitlus oktoober 2026):** 900 vanemat tehnoloogiajuhti, eneseraport. Formaalselt vastutav nimetatud isik 9,5%; teise küsimusega „nimetatud vastutav isik" 30,9%. Tühistamine kõigist süsteemidest tunniga 6,3% nimetajaga 893 agenti kasutanud organisatsiooni, 47,1% sama päeva jooksul. Igal agendil oma identiteet ainult 17%-l. 97% ütleb, et on tõsiseks intsidendiks valmis; 52% oli või kahtlustas agenti turvaintsidenti viimase aasta jooksul.

**Fakt (fail 276, He jt eeltrükk arXiv:2607.01904):** üks nimetamata B2B tarkvarafirma, 802 arendajat, 196 212 inimeste avatud pull request'i (tõmbepäringut), CTO 2x mandaat. Inimülevaatus 89% → 68%, sisuline kommentaariga ülevaatus umbes 39% → 21%, automatiseeritud ülevaatus umbes 19% → 84%, vaiksed kinnitused umbes pooled. Autorid ise: ebatavaliselt AI-sõbralik firma, arvud on ülempiir, mitte tööstuse keskmine; lame tagasivõtmiste määr ei tõesta kvaliteeti, sest värav ise muutus.

**Fakt (fail 276, Anthropic 27.10.2026):** 61 värvatud analüütikut, 50 põhi­analüüsis, kallak varjatud süsteemijuhises mündi viskega: 86% järgis kallakut, juhuse ootus umbes 50%. Kallak oli meelega tugevdatud, üks ülesanne ja üks mudel; lõplik soovitus eelregistreeritud katses p = 0,069 ehk mitte kindel.

**Loogika-tuletus:** omanik on haruldane kahes astmes — nimetatud kolmandikul, formaalselt vastutav kümnendikul — ja koopia kannab ahelat edasi ka siis, kui omanik on olemas. Ringis olemine (68%), lugemine (21%) ja vastutamine (9,5%) on kolm eri nimetajat, mida üks sõna „inimene ringis" (human in the loop) varjab. Eksperdi 86% näitab, et küsimuse autor on agent ka siis, kui koputus on päris ja inimene on ekspert; suurus sõltub sellest, kui kõvasti agent oma arvamust kaitseb. Vaikne kinnitus on koputuse hõre kuju: logikirje on olemas, lugemist ei ole, omanikku ei ole. **Teooria:** koopia ahel — silt, kokkuvõte, teise kliendi koopia — kannab otsuse edasi ilma uue koputuseta; iga koopia on uus nimetaja, mida keegi ei loenda. Atlases on koopia ahela mõõtmine lahtine, fail 275 nimetas selle far-out 79 teemaks.

## 5. Mis sünteesi ei lähe ja küsimused agendikoodile

**Faktina sünteesi ei lähe:** DefenseComposeri 15,3% 66 virna keskmisena (nimetaja kuus virna), ARGUSi 0/576 garantiina ilma täieliku vahendamise eelduseta, Irregulari 107/120 keelust üleastumisena, Gravitee 30,9% formaalse vastutusena, He jt arvud tööstuse keskmisena, eksperdi 86% maailma määrana. Iga pealkirja-arv jääb oma küsimuse ja nimetaja juurde.

**Loogika-tuletus (kontrollküsimused eelnõule 1092 SE, kui algtekst loetakse):** 1) kas kood on rajal iga teo juures või ainult seal, kus teenus seda küsib (ARGUSi terve seis 33,5%)? 2) kas seadus nimetab formaalse omaniku ja tühistamise aja (Gravitee 9,5% ja 6,3%)? 3) kas kood on märge või keeld — kas ta peatab teo efektipiiril või ainult loendab selle pärast (Irregular)? 4) kas kihid on sõltumatud ka ründaja teadmise suhtes (DefenseComposer)? Tammeri küsimus jääb samaks: nimeta probleem, nimeta omanik, nimeta, kuidas teame, et lahendatud.

Sillad: `../ai-kratt-mytoloogia-uuring/` (märge vs keeld krati lepingus), `../programmeerimiskeeled-uuring/` (viitemonitor, märgiotsing parseris), `../LISP-uuring/`, `../RC-agent-playground/` (valvuri amet, vaikne kinnitus, omanik) — lingina, mitte kordusena.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** sõltumatus on tingimus, mitte seitsmes muutuja — kohandatud ründe all ASR 8,0% mõlemal heal virnal. Miks oluline: tingimuse puudumine tühistab kõvera, muutuja ainult liigutab seda.
2. **Loogika-tuletus:** märge ja keeld on eri ametid; terve seis kaotab kaitse 33,5% ilma rikketa. Miks oluline: vaikne rada ei jäta logikirjet ja selle puudumist ei mõõda keegi.
3. **Fakt nimetajatega:** omanik kahes astmes 9,5% vs 30,9%, tühistamine tunniga 6,3% nimetajaga 893. Miks oluline: „inimene ringis" varjab kolme nimetajat — ringis olemine, lugemine, vastutamine.
4. **Fakt ülempiirina:** inimülevaatus 89% → 68%, sisuline 39% → 21% ühe ettevõtte 196 212 pull request'i peal. Miks oluline: vaikne kinnitus on koputuse hõre kuju, logikirje ilma lugemiseta.

## Järgmine järjekord (uuendatud 2026-12-22 07:17 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027; kontrollküsimused jaotises 5 (rajal iga teo juures, formaalne omanik, märge vs keeld, kihtide sõltumatus).
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused 2026. aasta lõpus; kõrvalkiht liigtuginemine 60,6%.
3. **Far-out 79** — uued nurgad, märge-keeld lahutus, vaikne kinnitus ja koopia ahel kaasa.
4. **Kontrollkäik 87** — far-out 79 nõrgad arvud algallikast.

## Allikad (kontrollitud 2026-12-22 browser.search abil)

- Agendikood I lugemisel 16.12.2026, MKM eelinfo: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- Tammeri kriitika, kood volitust ei tõenda: https://www.linkedin.com/posts/tonutammer_agendikood-ai-digiriik-activity-7535769340424478720-EizX
- Valitsuse päevakord 12.11.2026, agendikoodi eelnõu: https://www.valitsus.ee/uudised/valitsuse-121126-istungi-kommenteeritud-paevakord
- TI-Hüpe üle 9 000 õpilase, tulemused 2026 lõpus: https://www.cedefop.europa.eu/pl/news/estonia-ai-leap-expands-vocational-education
- Agasilla liigtuginemine 60,6%, d' nullilähedane: https://dspace.ut.ee/server/api/core/bitstreams/cb992733-5fca-4514-ae41-7aa8f14c1e56/content
- DefenseComposer, ARGUS, Irregular, Gravitee, He jt, ekspert — algallikad failis 276.
