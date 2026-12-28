# Kontrollkäik 23: ravimite II faas 19,5 protsenti uuemas loenduses, vesimärk oli koopia mitte toode, kaamerate tingimus osaliselt täidetav

**Lühidalt (short first):** Faili 100 järjekorra 3. punkt, 2026-12-16 22:13 EET käik. Punkt 1 (agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg) on ikka leidmata: otsing andis kogulugu.ee, Riigikogu eelinfo ja kriitilise kommentaari, ametlikku stenogrammi mitte; II lugemisele saatmine jääb sildiga Tõenäoline (fail 98). Punkt 2 (TI-Hüppe õppimistulemused) ikka avaldamata: TI-Hüppe enda leht ütleb umbes 9 000 õpilast ja tulemused 2026 lõpuks. Far-out 22 nõrgad arvud üle kontrollitud. **Parandused nähtavalt:** (1) ravimite 117 on ASCO abstrakti vana loendus; sama rühma ajakirjaartikkel loendab 129 varakandidaati ja II faasi õnnestumine on seal 19,5 protsenti, mitte umbes 40 — kaks loendust, kaks reeglit, kumbki ei tühista teist, aga pealkiri peab reegli ütlema; (2) vesimärgi 98,3 protsenti on MarkLLMi avatud koopia pealt, mitte Google'i ega Anthropicu tootelt, ja autorid ütlevad selle ise piiranguna; (3) tulekahjukaamerate tingimus ei ole täiesti tühi: inimene kinnitab iga häire ja süsteem filtreerib 8–16 miljonit pilti päevas, aga valehäire määr on ikka avaldamata. Orkaani arv kinnitus NHC aruande kirjeldusest: 66,5 vs 81,4 meremiili 72 tunni peal, 103 prognoosi. Vastuolu korral failiga 100 kehtib see fail.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Ravimid: 117 ja 129 on sama rühm kahe reegliga, II faas 40 ja 19,5

**Fakt:** Jayatunga jt (Boston Consulting Group, *Drug Discovery Today* 2024) analüüsis AI-põhiste biotehnoloogiafirmade torustikke: I faasi lõpetanud 24 molekulist õnnestus 21 ehk 80–90 protsenti (87,5 protsenti on hilisem jagamine, mitte artikli enda arv), II faasi lõpetanud 10-st õnnestus 4 ehk umbes 40 protsenti, autorite sõnul ajaloolise taseme sees ja väikese valimiga. Haque jt ASCO 2026 abstrakt loendas teise reegliga 117 varakandidaati 63 firmalt (seis 01.12.2025; 60 lõpetanud I faasi, 8 II faasi). Sama rühma artikkel *Cancer Treatment Reviews* 2026 (151:103223) loendab 129 varakandidaati 69 firmalt, katsetesse sisenenud kuni 01.03.2026, range reegliga: avalik tõend, et AI aitas just selle molekuli sihtmärgi, kandidaadi või optimeerimise juures. Seal on I faasi õnnestumise tõenäosus 77,8 protsenti ja II faasi oma **19,5 protsenti** (usaldusvahemik 9,4–29,7), II faasi lõpetanud 24, III faasi jõudnud 5, heakskiitu ei ole. Autorid ise: võrdlusrühma tavaravimitega ei ole, seega ei saa öelda, kas AI tõstab õnnestumist.

- **Tingimus:** loenduse reegel ja faas korraga. „AI-ravim" tähendab ühes loenduses AI-firma molekuli, teises tõendatud AI panust molekuli kohta. 40 ja 19,5 ei ole sama arvu kaks mõõtmist, need on kahe reegli arvud.
- **Omaniku olek:** mõõtjad on konsultatsioonifirma ja akadeemiline rühm; kumbki ei müü ravimit. Omaniku huvi on nõrk, reegli valik on tugev.
- **Tõendi liik:** eelretsenseeritud analüüsid ja üks konverentsi abstrakt. Fail 100 kasutas abstrakti 117 arvu ilma ajakirjaversiooni 129 ja 19,5-ta; see on parandatud.

**Loogika-tuletus:** Faili 100 järeldus (I faas võidab, II faas ei võida) peab vastu ja tugevneb: uuemas ja rangemas loenduses on II faas pigem ajaloolisest allpool, kuigi vahemik on lai ja võrdlusrühm puudub. Aga silt jääb ausaks: 19,5 protsenti ei ole „AI-ravimid ebaõnnestuvad" fakt, see on ühe reegli ja ühe meetodi (tee-kaupa arvutus) arv. Pealkirja viga ei ole arvus, reegli mahajätmises — sama seadus nagu failis 99.

## 2. Vesimärk: 98,3 protsenti on koopia, mitte toote, pealt

**Fakt:** Tamim ja Khan (arXiv:2607.16010, juuli 2026 eeltrükk) hindasid kolme skeemi MarkLLMi teostuses: KGW ja Unigram Qwen2.5-1.5B peal, SynthID-Text Gemma-2-9b-it peal kaalutud keskmise detektoriga ja ebakindla tsooniga. Ümbersõnastamine eemaldas vesimärgi algselt tuvastatud tekstidest 100 protsenti (100/100 ja 41/41) ja SynthID koopial 98,3 protsenti (58/59); enne rünnakut oli vale-negatiivsete määr 70–83 protsenti ja SynthID koopia pani 80 protsenti oma puhtatest väljunditest ebakindlasse tsooni. Autorid nimetavad piiranguna ise: avatud MarkLLMi teostused, mitte Google'i omanduslik SynthID, üks ümbersõnastaja, ainult ümbersõnastamise rünnak.

- **Tingimus:** teostus, mudel, detektori lävi ja rünnak. Arv kehtib koopia ja ühe ründaja sees.
- **Omaniku olek:** toote omanikud (Google, Anthropic) ei ole mõõdetud; mõõdetud on nende meetodi avalik koopia. Omaniku olek on siin puuduv tunnistaja: tootelt ei ole avalikku sõltumatut rünnakutestit leitud.
- **Tõendi liik:** eeltrükk kohtukõlblikkuse raamis (Daubert), mitte kohtuotsus ega standard.

**Loogika-tuletus:** Fail 100 ütles selle ausalt, aga pealkiri „vesimärk kustub 98,3 protsenti" ilma sõnata koopia on sama viga, mida atlas turundusele ette heidab, ainult kriitika poolel. Kaardi tingimuse väli peab sisaldama teostuse nime, muidu arv rändab toote peale, mida ei mõõdetud.

## 3. Tulekahjukaamerad: tingimus osaliselt täidetav, valehäire ikka puudu

**Fakt:** ALERTCalifornia süsteem töötleb DigitalPathi kirjelduse järgi 8–16 miljonit pilti päevas; AI saadab võimaliku suitsu häire koos kindlusprotsendiga CAL FIRE-i juhtimiskeskusesse ja koolitatud inimene kinnitab enne reageerimist. Kaamerad ei saada masinaid ise välja. Süsteemi tuli õpetada mitte teatama geotermaalvälja aurust ja ta ei erista alati suitsu tolmust ja pilvedest. 2024. aasta arvud (7 553 tulekahjust leidsid kaamerad 1 668, neist 636 enne 911 kõnet) tulevad CAL FIRE-i esindajalt ajakirjanduses. Valehäire määra, möödalastud tulekahjude määra, keskmist säästetud aega ega sõltumatut auditit ei leitud ka teise nurga alt otsides (käitaja, müüja, auhinnateade, juhtumiuuringud).

- **Tingimus:** osaliselt olemas — inimene ahelas, piltide maht, kindlusprotsent häire juures. Puudu on see osa, mis arvu hindab: valehäire ja möödalaskmine.
- **Omaniku olek:** omanik on ikka ainus tunnistaja tulemuse arvu kohta; töövoo kirjeldus tuleb müüjalt ja ülikoolilt, mitte auditist.
- **Tõendi liik:** käitaja ütlus ja pressiteated. Silt jääb Tõenäoline.

**Loogika-tuletus:** Faili 100 „tingimus puudub algallikas" täpsustub: tingimus on kaheosaline. Töövoo tingimus (kuidas süsteem töötab) on avalik, vea tingimus (kui tihti ta eksib) ei ole. Kaardi tingimuse väli täidetakse töövooga ja vea osa jääb sõnaselgelt puuduolevaks, mitte tühjaks — tühi väli ja „avalikustamata" on eri asjad ja lugeja peab vahet nägema.

## 4. Orkaan kinnitus, viipekeel ja ülejäänud pakk

**Fakt:** NHC 2025. aasta kontrolliaruanne (30.03.2026, 85 lehekülge) ütleb: Google DeepMindi ansambli keskmine (GDMI) oli Atlandi basseinil 12–72 tunni teekonnal veidi parem kui ametlik prognoos, 72 tunni viga 66,5 vs 81,4 meremiili 103 prognoosi peal, viie päeva peal ametlik parem (168,5 vs 173,1); mudel puudus kahe esimese tormi ajal ja need on võrdlusest väljas. Faili 100 arvud peavad. Viipekeele tõlke, kõnetuvastuse, Merlini ja embrüo nurkade arve selles käigus uuesti ei avatud; need jäävad faili 100 siltidega ja nende algallikad on kaartidel või faili 100 allikates.

**Loogika-tuletus:** Kaotaja-mõõtja (NHC) arv pidas kontrolli vastu ilma paranduseta, omaniku-ainsa-tunnistaja arv (kaamerad) jäi ilma vea osata ja konsultandi arv (ravimid) muutus reegli muutudes. See on kolme omaniku oleku käitumine ühes pakis ja sünteesi 22 küsimus (kas kaotaja-mõõtja on seitsmes väärtus) saab siit teise näite.

## Kuumad leiud sellest käigust

1. **Fakt:** Ravimite II faasi õnnestumine on rangemas 2026 loenduses 19,5 protsenti (129 varakandidaati), mitte umbes 40 (10 molekuli, 2024). Miks oluline: sama nimi, kaks reeglit, arv poolitub; reegel on tingimuse osa.
2. **Fakt:** Vesimärgi 98,3 protsenti mõõdeti MarkLLMi koopial, autorite enda piiranguna mitte Google'i tootel. Miks oluline: kriitika arv rändab toote peale samamoodi nagu turunduse arv, kui teostuse nimi maha jääb.
3. **Loogika-tuletus:** Kaamerate tingimus on kaheosaline: töövoog avalik (inimene kinnitab, 8–16 miljonit pilti päevas), vea osa avalikustamata. Miks oluline: tühi väli ja „avalikustamata" tuleb portaalis eristada.
4. **Fakt:** NHC kaotaja-mõõtja arv (66,5 vs 81,4) pidas kontrolli vastu paranduseta. Miks oluline: omaniku olek ennustab, kas arv kontrollis muutub.

## Järgmine järjekord (uuendatud 2026-12-16 22:13 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — ametlik protokoll: kas tingimuse, maksja ja eesmärgi kohta küsiti.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: tingimus, omaniku olek ja tõendi liik kohe.
3. **Süntees 22** — kas tõendi liik vajab oma välja, kas kaotaja-mõõtja on omaniku oleku seitsmes väärtus ja kas tingimuse väli vajab kahte osa (töövoog / vea osa avalikustamata).
4. **Far-out 23** — uued nurgad sünteesi 22 reeglitega kohe.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-16 browser.search abil)

- Agendikood: kogulugu.ee, Riigikogu eelinfo, kriitiline kommentaar; ametlik stenogramm leidmata: https://kogulugu.ee/en ja https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-kolmapaevaks-16-detsembriks-3/
- TI-Hüpe: umbes 9 000 õpilast, tulemused 2026 lõpuks: https://tihupe.ee/en/research-and-reviews/
- Jayatunga jt 2024, I faas 80–90 protsenti, II faas umbes 40: https://pubmed.ncbi.nlm.nih.gov/38692505/
- Haque jt 2026, 129 varakandidaati, I faas 77,8 ja II faas 19,5 protsenti, reegel ja piirangud: https://OncData.com/ai-discovered-drugs-are-reaching-the-clinic-but-are-they-reaching-patients
- Kahe loenduse võrdlus ja reeglite erinevus: https://proteiniq.io/guides/ai-drug-discovery-statistics
- Vesimärk MarkLLMi koopial, 98,3 protsenti 58/59, autorite piirangud: https://commonplace.workforcefutures.net/paper/arxiv:2607.16010
- Kaamerad: 8–16 miljonit pilti päevas, inimene ahelas: https://blogs.nvidia.com/blog/ai-podcast-wildfires/ ja https://www.businesswire.com/news/home/20240314356385/en/CENIC-Recognizes-UC-San-Diego%E2%80%99s-ALERTCalifornia-CAL-FIRE-and-DigitalPath-for-Creating-AI-Tool-for-Wildfire-Detection
- Kaamerate 2024 arvud ja valehäire avalikustamata: https://phys.org/news/2025-09-ai-cameras-wildfires-california-humans.pdf ja https://www.marluc.co.uk/case-studies/calfire-alertcalifornia-wildfire-detection
- Orkaan, NHC 2025 kontrolliaruanne kirjeldus, GDMI 66,5 vs 81,4: https://rammb2.cira.colostate.edu/weekly/new-publication/
- Failid 99 ja 100 samas kaustas: tingimus ja omaniku olekud, far-out 22. Vastuolu korral kehtib see fail far-out 22 arvude osas.

*Uuendatud: 2026-12-16 22:13 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendatakse vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
