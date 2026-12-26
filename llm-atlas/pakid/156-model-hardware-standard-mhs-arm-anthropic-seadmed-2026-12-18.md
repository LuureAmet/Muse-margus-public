# Pakk 156 — Model Hardware Standard (MHS): keelemudeli kõrval kasvab seadmeprotokoll

Kuupäev: 2026-12-18 16:57 EET. Järjekorra teema 13 (uued huvitava omadusega
mudelid/tehnoloogiad uudistest). Uudiste kontroll 18.12: uut katmata
lipulaeva ei ilmunud (Mistral 5 pakis 139, Inkling Interaction pakis 140,
Grok teekaart pakis 141, Claude Conjectures pakis 139). Katmata oli
16.12 teade: Anthropic + Arm Model Hardware Standard.

## 1. Mis see on

**Fakt:** MHS ei ole keelemudel. See on spetsifikatsioon, mille kaudu
AI-agent juhib füüsilisi seadmeid: laboriinstrumente, tööstusroboteid,
andureid, kaameraid. Anthropic avas research preview 27.08.2026 esimesele
rühmale teaduslaboreid ja tootjaid; töö algas Anthropicu ja HHMI Janelia
Research Campuse koostöös. 16.12.2026 teatasid Anthropic ja Arm, et Arm on
kaasarendaja ja tõi standardisse oma avatud Device Connect raamistiku.

| Väli | Sisu |
|---|---|
| Nimi | Model Hardware Standard (MHS) |
| Tegijad | Anthropic (USA), HHMI Janelia (USA), Arm (UK) kaasarendajana |
| Kuupäevad | Preview 27.08.2026; Arm teade 16.12.2026; järgmine uuendus H1 2027 |
| Tüüp | Protokoll / draiveristandard, mitte mudel |
| Parameetrid | Ei ole; mudel on vahetatav (model-agnostic väide) |
| Juurdepääs | Research preview, ootejärjekord; avatud lähtekood lubatud, litsentsi/repot veel ei ole |
| Äpid/kasutused | Laborid, tootmine, robotid, andurid; nimetatud partnerid allpool |
| Staatus | Elus, eelversioon |

## 2. Kuidas töötab

**Fakt:** Iga seade kirjeldab ennast ühtses vormis; viitefailis on seadme
omadused ja ohutuspiirid. Draiveri primitiivid on lihtsad, näiteks read ja
write. Agent jõuab seadmeni kolme teed: Model Context Protocol (MCP),
käsurida või koodifailid. Kontroll on kahepoolne: seadme omanik otsustab,
milline agent ühendub ja mida tohib küsida; seade ise jõustab oma
ohutuspiirid ka siis, kui agent käitub valesti. Logi on inimloetav ja
kirjutab iga sammu üles.

**Fakt:** Detsembri uuendus on ulatus, mitte uus mudel: üksikseadmest
suurte parvedeni (eri tootjate robotid ja kaamerad ühes võrgus) ja allapoole
väikese mälu/võimsusega kiipideni. Anthropicu konkreetseim näide:
MHS jookseb temperatuurianduri kiibi peal, agent võtab näidu ilma
vahendava arvutita.

**Fakt:** Piir on kirjas: MHS ei tööta veel riistvaraga, millel ei ole
programmeerimisliidest.

## 3. Loendus meetodiga

Loendusmeetod: nimetatud osalised 16.12 teadetes (Anthropic + Arm),
lugemiskuupäev 18.12.2026.

- Tuumik: 3 (Anthropic, HHMI Janelia, Arm).
- Nimetatud partnerid: 5 — Infineon (kiibid ühilduvaks), NXP (uurib
  lisamist oma eIQ AI tarkvarasse), Universal Robots (agent programmeerib
  roboteid), AWS (lisab toe Strands Agents raamistikku), Oracle (ühines
  preview'ga pilve orkestreerimise katseteks).
- Kasutajate arv: **Fakt väitena, kontrollimata arvuna:** Anthropic ütleb
  200 klienti eluteadustes ja tootmises. Nimekirja ega loendusmeetodit
  ei avaldatud; atlase registrisse läheb see tootja arvuna, mitte
  mõõdetud kasutajate arvuna.
- Integratsiooniaeg: **Fakt väitena:** mitmest nädalast mõne tunnini.
  Mõõtmist, valimit ega võrdlusbaasi teadetes ei ole.

Arvutusena: 5 nimetatud partnerist 1 (Universal Robots) on kirjeldatud
kasutajana, 4 on ehitamise/uurimise/katsetamise astmes. See on sama
mustri kordus, mida atlas on näinud mudelite juures: teade loeb partnerid
kokku, kasutus loeb ainult ühe.

## 4. Mida teade ei ütle

**Fakt:** Kumbki teade ei ütle, et keelemudel jookseks seadme peal.
Anduri näites jookseb kiibil MHS kood, mitte mudel; AWS ja Oracle viitavad
pilveagendile. Privaatsust ja võrguühenduseta tööd teated ei käsitle.
Toimivuse ega ohutuse numbreid laiendatud standardi kohta ei avaldatud.
Litsentsi, repot ega spetsifikatsiooni dokumenti veel ei ole — "avatud
lähtekood" on lubadus, mitte seis.

**Tõenäoline:** Kuna MHS on mudeliagnostiline ja käib MCP kaudu, saaks
samu seadmeid põhimõtteliselt juhtida ka kohalik avatud kaaludega mudel.
Kumbki firma ei dokumenteeri ega testi seda; see on järeldus arhitektuurist,
mitte tõendatud kasutus.

## 5. Miks see atlases on

**Teooria:** Keelemudeli kõrval kasvab teine kiht: protokoll, mis otsustab,
mida mudel maailmas teha tohib. MCP tegi sama tarkvara tööriistadele;
MHS teeb seda füüsilistele seadmetele. Registri jaoks on see oma klass
nagu otsustusmudelid (pakk 36) ja kaitsekiht (pakk 129): versioon,
litsents, pension ja ohutuspiiri omanik tuleb kirjutada protokolli, mitte
mudeli kaardile. Erinevus kaitsekihist: siin jõustab piiri seade ise,
mitte mudeli pakkuja klassifikaator — ohutus ei sõltu sellest, kas mudel
keeldub.

**Teooria:** Eesti nurk on tühi, mitte nõrk: nimetatud partnerite seas
Eesti firmat ei ole ja eesti keele kohta midagi ei väideta. Kui standard
avatakse, on testitav küsimus sama mis pakis 84 (eesti NPC ahel):
kas eesti käsk jõuab seadmesse ilma inglise vahekihita ja kas logi
kirjutatakse keeles, mida omanik loeb.

## 6. Järjekorda

545. MHS avatud lähtekoodi ilmumine H1 2027: litsents, repo, spetsifikatsioon,
versiooninumber; kas Device Connect jääb eraldi või sulandub (pakist 156).
546. MHS kohaliku avatud mudeliga katse protokoll: sama seade pilveagendi ja
kohaliku mudeli all, logi ja ohutuspiiri jõustamine, eesti käsk (pakist 156).
547. Protokollide register oma klassina: MCP, MHS ja teised agendiprotokollid
versiooni, litsentsi, pensioni ja piiri omaniku järgi ühes tabelis (pakist 156).

## Allikad

- Anthropic, "Advancing the Model Hardware Standard with Arm", 16.12.2026
  (viidatud allikate kaudu, otselinki teates ei kontrollitud).
- Arm Newsroom, 16.12.2026 (sama).
- https://curiouslm.com/blog/anthropic-arm-model-hardware-standard-ai-agents-sensors-robots-low-power-chips
- https://stockanalysis.com/news/anthropic-arm-ai-agents-devices-standard/
- https://www.pymnts.com/news/artificial-intelligence/2026/anthropic-and-arm-want-to-help-ai-agents-run-physical-devices/
- Uudiste kontroll 18.12: https://datapipesoft.com/ai-progress-2026-12-18/
  ja https://newaimodels.org/releases/2026-12
