# Pakk 139 — Mistral 5 NemoChonk ametlik preview ja Claude Conjectures kontrollimajandusena

Kuupäev: 2026-12-18 04:12 EET. Järjekorra teema 13 (uued mudelid uudistest)
ja teema 481 (Claude Conjectures). Pakk 128 nägi Mistral 5 veel torrentina
pooliku TBD kaardiga; nüüd on ametlikud kaardid väljas.

## 1. Mistral 5 Nano ja Flash — kaart täis

**Fakt:** Mistral AI avaldas 2026-12-17 kaks preview mudelit, perekonnanimi
NemoChonk. Kaalud on Hugging Face'is ungated, API Mistrali enda platvormil ja
OpenRouteris. Eeltreening tehti koos NVIDIAga Nemotron Coalitioni raames
DSX AI Factory platvormil Megatroniga, post-training Mistrali poolt.
Allikad: Flash ja Nano mudelikaardid (vt allikad all).

| Väli | Mistral 5 Nano Preview | Mistral 5 Flash Preview |
|---|---|---|
| Firma / riik | Mistral AI, Prantsusmaa (+ NVIDIA eeltreening) | sama |
| Release | 2026-12-17, preview, GA kuupäev puudub | sama |
| Parameetrid | 95,2B kokku / 6,7B aktiivne | 422,1B kokku / 24,1B aktiivne |
| Arhitektuur | MoE, 512 routed eksperti top-10 + 1 shared, shortcut MoE, GDP lineaarne tähelepanu hübriid, MTP sügavus 3 | sama perekond, 92 sublayerit (Nano 72) |
| Kontekst | 1M tokenit, väljund kuni 256K | 1M tokenit, väljund kuni 256K |
| Sisend | tekst + pilt, väljund tekst | tekst + pilt, väljund tekst |
| Tokenizer | n4-v6, umbes 262k sõnavara | n4-v6, umbes 262k sõnavara |
| Riistvara | 1x H100 või H200 (MXFP4, 63,4 GB) | 8xH100, 4xH200, 2xB200 või 2xB300 (MXFP4, 258,3 GB) |
| Reasoning | low / high (vaikimisi) / max | low / high (vaikimisi) / max |
| Keeled | 49 kaardil, tekstis "umbes 50" | 49 kaardil |
| Litsents | Mistral 5 Ecosystem Open-Weight License | sama |
| API hind 1M tokenit | sisend 0,105 / vahemälu 0,0125 / väljund 0,30 USD | sisend 0,21 / vahemälu 0,025 / väljund 0,60 USD |
| Staatus | elus, preview | elus, preview |

Hinnad ja AA skoorid on teisejärgulistest kokkuvõtetest ametliku teate ja
kaartide pealt; kaardil endal hinda ei ole. Arvutus: Nano hind on täpselt
pool Flash hinnast kõigil kolmel real.

### Litsentsi kuju

**Fakt (kaardilt):** Mistral 5 Ecosystem Open-Weight License on muudetud MIT.
Äriline ja mitteäriline kasutus vaba, aga Model-as-a-Service äri või üle
1 mld USD aastakäibega organisatsioon vajab eraldi lepingut Mistraliga.
See on sama piiride perekond nagu Ergo 20M USD piir (pakk 120) ja Fish Audio
500k piir (pakk 133), aga piir on käibe peal, mitte kasutusvaldkonna peal:
hostija suurus, mitte mudeli töö, otsustab.

**Teooria:** Euroopa avatud lipulaev ei ole Apache 2.0 (Qwen4, SmolSwarm)
ega gated mitteäriline (Nibbling), vaid kolmas vorm: kaalud vabalt all,
suur hostija maksab. Register vajab litsentsi piirivälja liiki:
käive / MaaS / valdkond / destilleerimiskeeld eraldi.

### Benchmarkid ja nende tõendusaste

**Fakt (Flash kaardilt, tootja esitus):** AA Intelligence Index v5.0.2 Max
pingutusel Flash 40,4, DeepSeek V4.1 Flash 1214 40,6, Ergo 38,0, GLM-5.3 31,3.
Coding Agent Index v2.1: Flash 43,1 (Mistral Vibe harness), DeepSeek 49,0.
Cyber Index v1 eelvaade: Flash 65,0, DeepSeek 1017 checkpoint 56,8.
Nano AA umbes 35,6–35,7 eri kokkuvõtetes, kaardi arv.

**Fakt:** sõltumatut AA rida Flash/Nano kohta 2026-12-18 seisuga ei ole;
40,4 on tootja kaardi number. Võrdlus DeepSeekiga on kaardil ausalt kaotatud
(40,4 vs 40,6), mis on tugevam märk kui võidutabel: kaotusrida jäeti sisse.

**Fakt:** keeldumismäärad kahjulike küberpäringute benchmarkidel 97,7–100%
(StrongREJECT, JailbreakBench, AgentHarm cyber alamhulgad), välis red-teaming
käib, tulemused lubatud hiljem. Kaart ütleb ise: ründe-küber ei ole best in
class, hallutsineerib, toetamata keeltes nõrgem, prompti vormi tundlik.

### Eesti nurk

**Fakt:** kaardid nimetavad 49 keelt, aga keelte nimekirja kaardi tekstis ei
ole; kas eesti keel on 49 sees, on selle lugemisega kinnitamata. EuroEvali
hindamistaotlus Nano kohta loetleb hindamiskeelte seas eesti ja soome
(Finnic), läti ja leedu (Baltic) — see on taotleja valik, mitte Mistrali
kinnitus, aga tähendab, et sõltumatu eesti number on tekkimas EuroEvali
kaudu, mitte tootja kaardilt.

**Tõenäoline:** Mistral Large 4 eesti number oli nõrk (pakk 54: EKI Eesti
mäng 45,3%). NemoChonk tokenizer n4-v6 on uus; eesti tokenihind ja EstLLM
8 testi number puuduvad. Mõõtmine järjekorda teemana 486.

### Mis muutus pakist 128

Torrent-release sai ametliku kuju: kaardid, litsentsitekst, API hinnad,
benchmarkitabelid kaotusreadega. TBD rida kadus. Release'i järjekord oli:
torrent X-is, HF repo, API, teade — mitte teade esimesena. See on sama
mustri teine näide detsembri avatud release'idel (Step 5 vaikne, pakk 125).

## 2. Claude Conjectures — mudeli väljund, mille kontroll maksab

**Fakt:** Anthropic avaldas 2026-12-17 Claude Conjectures kataloogi: mitusada
bioloogia kandidaatväidet (ühes lugemises 270), mille Claude agendid leidsid
avalikest genoomi- ja valgustruktuuri andmetest, inimteadlased sorteerisid.
Ükski ei ole eksperimentaalselt kinnitatud; eelnevad laboritulemused on
nelja kohta, neist üks FRIDGE, uus RNA-juhitud DNA lõikavate ensüümide
perekond. Allikad: Nature, Reuters, Scientific American (all).

**Fakt:** Anthropic pakub kuni 100M USD grante väidete testimiseks.
Üks projekt: 120 000 USD raha (kuni 20 000 kaudsed kulud) + 100 000 USD
Claude krediiti, üks grant väite kohta, akadeemiline või mittetulundus
taotleja institutsiooni heakskiiduga ja Claude Enterprise/Team ligipääsuga.
Taotlused ilma tähtajata, ülevaatus alates 2027-01 esimesest nädalast.
Tulemused kuuluvad laborile, aga tuleb avaldada kuue kuu jooksul, ka
nulltulemused. VIA-align tööriist avati, valgu/DNA andmebaas Claude
konnektorina.

**Fakt:** milline Claude mudel agendid jooksutas, teates ei öelda. Kataloogi
väidete arv on "mitusada" tootja keeles, 270 ühe kokkuvõtte loendusena;
kandidaate genereeriti kümneid tuhandeid, sorteerimise kriteerium inimeste
otsus. Loendusmeetod: avaldatud väited, mitte genereeritud kandidaadid.

### Miks see atlases on

**Teooria:** see on kontrollija klassi (pakk 106) uus vorm: mudel genereerib
väiteid kiiremini, kui maailm neid kontrollida jõuab, ja labor maksab
kontrolli eest eraldi. Hind õige vastuse kohta ei ole siin tokenihind,
vaid 220 000 USD projekti kohta pluss labori aeg; 100M lagi jagatud
270 väitega on arvutusena umbes 370 000 USD väite kohta, kui kõik
rahastataks. Nulltulemuste avaldamiskohustus on sama mehhanism nagu
Nibblingu deklareeritud treeningbenchmarkid (pakk 134): saastumise ja
valikukallutuse vastane deklareerimine, mitte keeld.

**Teooria:** mudeli kaardile lisandub väljundi kontrollitavuse väli:
kas väljund on odavalt kontrollitav (kood testiga, SmolSwarm), kallilt
kontrollitav (bioloogia laboriga) või kontrollimatu (vestlus). Detsembri
release'id sorteeruvad selle järgi paremini kui parameetrite järgi.

## 3. Uudiste kontroll 2026-12-18

**Fakt:** 17.12 release'idest on katmata veel ElevenLabs Lipsync ja Tencent
Hy Image 3.5 (pildi/video kiht), järjekorda teemadena 487–488. Uut
keelemudeli lipulaeva 18.12 hommikul ei ilmunud; kokkuvõtted kordavad 17.12.

## Allikad

- Mistral 5 Flash Preview mudelikaart: https://huggingface.co/mistralai/NemoChonk-Flash-422B-A24B-Preview
- Mistral 5 Nano Preview mudelikaart: https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview
- EuroEval hindamistaotlus Nano kohta: https://github.com/EuroEval/EuroEval/issues/2498
- Mistral 5 kokkuvõte hindade ja litsentsiga: https://byagents.yup.fyi/blog/mistral-5-flash-nano-explained
- NemoChonk Flash vs Step 5, kaalude suurus ja AA rea puudumine: https://www.orcarouter.ai/blog/nemochonk-flash-422b-a24b-preview-vs-step-5
- Nature, Claude Conjectures: https://www.nature.com/articles/d41586-026-04156-y
- Reuters, grandid: https://www.reuters.com/science/anthropic-offers-scientists-up-100-million-grants-test-biology-conjectures-2026-12-17/
- Scientific American: https://www.scientificamerican.com/article/claude-mined-genetic-data-for-possible-discoveries-anthropic-is-asking-scientists-to-help-test-them/
- Release'ide jälgija loendus: https://spacesheep.dev/@osomishka/ai-model-releases-tracker
