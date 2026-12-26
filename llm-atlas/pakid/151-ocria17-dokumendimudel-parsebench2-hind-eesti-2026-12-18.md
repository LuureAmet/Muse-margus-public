# Pakk 151 — OCRia-1.7: dokumendimudel, mis loeb graafiku andmed tagasi

Kuupäev: 2026-12-18 13:12 EET run. Allikad loetud 2026-12-18.
Uudiste kontroll: 18.12 uut katmata lipulaeva ei ilmunud; Mistral 5,
Grok teekaart ja teised on pakkides 139–150. Katmata oli 17.12
LlamaIndexi OCRia-1.7, dokumendi parsimise mudeliperekond. See on
sarnaste tehnoloogiate klass (pakk G jätk): mudel ei vasta küsimusele,
vaid muudab lehekülje struktuuriks, mida teine mudel või programm
saab kasutada.

## Mudeli kaart

| Väli | OCRia-1.7-4B | OCRia-1.7-2B |
|---|---|---|
| Firma / riik | LlamaIndex, USA | LlamaIndex, USA |
| Release | 2026-12-17, LlamaParse Agentic tase | 2026-12-17, LlamaParse Cost Effective tase |
| Tüüp | dokumendi parsimine, nägemis-keelemudel | sama, väiksem |
| Parameetrid | 4B | 2B |
| Juurdepääs | ainult LlamaParse API, kaalud avaldamata | ainult LlamaParse API, kaalud avaldamata |
| Hind | 10 krediiti lehekülg | 3 krediiti lehekülg |
| Äpid | LlamaParse Agentic | LlamaParse Cost Effective |
| Staatus | elus, asendas OCRia-1.5 samadel tasemetel | elus, asendas OCRia-1.5-2B |

**Fakt:** perekonna ajalugu on kiire. OCRia-1 ilmus 22.10.2026,
OCRia-1.5 18.11.2026 ainult LlamaParse sees, OCRia-1.7 17.12.2026.
Kolm põlvkonda alla kahe kuu, hind tasemel ei muutunud: uuendus
tuleb sama krediidihinna sisse. OCRia-1 kohalik versioon liigub
Ollama kaudu, aga 1.5 ja 1.7 kaale alla laadida ei saa; kohalik
versioon on ühe põlvkonna võrra maas. See on vaikse asenduse
mustri teine kuju (pakk 33): nimi tasemel ei muutu, mudel taseme
sees vahetub, ja klient saab uue mudeli ilma lepingut muutmata —
aga ka ilma võimaluseta vana juurde jääda, kui versiooni ei kinnita.

## Mida mudel teeb teisiti

**Fakt** (tootja teade, 17.12):

1. **Graafiku andmete taastamine.** Mudel loeb väärtused telgedelt,
   seob need õigesse andmereasse ja kalibreerib PDF-i enda
   võrgujoonte ja teljesiltide järgi, kui sildid on võrgujoonte
   suhtes nihkes. Väike nihe teeb vea igasse andmepunkti korraga;
   kalibreerimine parandab kõiki korraga.
2. **Tabeli teine lugemine.** Kui kõrvuti arvveerud on eraldatud
   ainult tühikuga ja parser liidab need üheks lahtriks, tuvastab
   Agentic vea ja saadab tabeli OCRiale uuesti lugeda. See on
   kontrollija mudeli sees (pakk 106 jätk): esimene lugemine
   toodab, teine kontrollib kuju, mitte sisu.
3. **Visuaalne ankurdamine.** 4B paneb täpsemad piirdekastid teksti,
   tabelite ja jooniste ümber, nii et vastuse allikat saab lehel
   näidata. See on viitamise taristu, mitte lugemine.
4. **Käsikirjalised märkused.** Näites luges 1.5 käsikirjalise lause
   valesti, 1.7 õigesti. Käsikiri on dokumendis sageli see osa, mis
   tähendust muudab (lepingu parandus, arsti korraldus).

**Tõenäoline:** teise lugemise käivitumise sagedus, viivitus ja
krediidikulu on avaldamata. Kui teine lugemine käivitub sageli,
on tegelik hind lehekülje kohta kõrgem kui 10 krediiti või
viivitus pikem; teade kumbagi ei ütle. Register vajab välja:
sisemine korduslugemine, käivitumise tingimus ja kas see maksab.

## Arvud ja nende lugemine

ParseBench-2 on LlamaIndexi enda mõõdupuu: 4 317 lehekülge,
2 645 dokumenti, 13 andmekomplekti, kuus mõõdet (tekst,
vorming, tabelid, graafikud, ankurdamine, vormid), üldskoor on
kuue mõõtme lihtne keskmine, raskusastmega piiratud: üks kriitiline
viga, näiteks muutunud number, piirab lehe skoori pikkusest
sõltumata. Edetabelis 67 konfiguratsiooni. Andmed ja hindamiskood
on avalikud Apache 2.0 all, seega skoor on kontrollitav, aga
ülesanded valis tootja ise.

| Rida | Üldskoor | Tekst | Tabelid | Graafikud | Hind lehekülg |
|---|---:|---:|---:|---:|---:|
| LlamaParse Agentic Plus | 92,22 | 90,92 | 94,88 | 94,00 | 25 krediiti |
| LlamaParse Agentic (OCRia-1.7-4B) | 90,09 | 90,60 | 92,36 | 83,60 | 10 krediiti |
| Reducto r-1 | 88,30 | 88,88 | 91,08 | 78,65 | — |
| LlamaParse Cost Effective (OCRia-1.7-2B) | 88,22 | 88,10 | 90,06 | 80,28 | 3 krediiti |
| Claude Opus 5.5 (üldmudel) | 87,50 | 92,95 | 94,23 | 74,24 | 6,49 senti edetabelis |

**Fakt:** Agentic tõusis 87,49 pealt 90,09 peale (+2,60 punkti),
graafikud 77,33 pealt 83,60 peale (+6,27). Cost Effective tõusis
86,02 pealt 88,22 peale (+2,20), graafikud +7,3 punkti.
Arvutusena: üldvea osa langes 12,51 pealt 9,91 peale, see on
20,8% vähem viga; graafikute viga 22,67 pealt 16,40 peale,
27,7% vähem. Punktitõus alahindab muutust, vea langus näitab
seda õigesti.

**Fakt:** Cost Effective 88,22 on 0,73 punkti üle eelmise
põlvkonna Agenticu 87,49, 70% vähema krediidiga (3 versus 10).
Arvutusena maksab sama tase nüüd 4,50 USD 1000 lehekülje kohta
15,00 USD asemel pay-as-you-go hinnaga 1,50 USD 1000 krediidi
kohta; Pro hinnaga 1,25 USD 1000 krediidi kohta on arvud
3,75 ja 12,50 USD. Tasuta 10 000 krediiti kuus katab arvutusena
1000 Agentic või umbes 3333 Cost Effective lehekülge.

**Fakt:** üldmudel Claude Opus 5.5 võidab Agenticut tekstis
(92,95 versus 90,60) ja tabelites (94,23 versus 92,36), kaotab
graafikutes (74,24 versus 83,60) ja üldskooris. Spetsialisti
eelis ei ole lugemine, vaid graafiku andmete taastamine ja hind:
edetabeli sentides 1,00 versus 6,49 senti lehekülg, arvutusena
6,5x. Märkus: edetabeli 1,00 senti ei klapi pay-as-you-go
hinnaga (10 krediiti x 1,50 USD/1000 = 1,50 senti) ega Pro
hinnaga (1,25 senti); millise hinnaga edetabel arvutab, on
avalikustamata. Hinna väli vajab hinnakirja kuupäeva ja plaani.

**Teooria:** dokumendimudel on oma klass nagu otsustus- ja
mustandmudel: oma mõõdupuu (lehekülg, mitte token), oma hind
(krediit lehekülje kohta, mitte tokeni kohta), oma viga
(muudetud number, liidetud veerg). Tokenihind seda klassi ei
kirjelda. Agentic Plus 92,22 on edetabeli tipus, aga selle
mudelit teade ei nimeta: tase on toode, mudel taseme sees on
nimetu, sama muster nagu Bürokrati mudelikiht pakis 112.

## Eesti nurk

**Fakt:** LlamaParse väidab üle 80 keele toe, keelte nimekiri
on avaldamata ja eesti keele skoori ParseBench-2 ridades ei ole.
OCRia-1 treeningulehed sisaldavad mitte-ladina kirju ja 22
mitte-inglise keele väljaannet, HF silt on inglise keel.
Eesti keel on seega mõõtmata, mitte puuduv.

**Teooria:** eesti dokumendi risk ei ole tähed õ ä ö ü, need on
ladina kirjas, vaid käändelõpud tabelis, kuupäevad ja summad
komaga ning käsikirjalised märkused. Protokoll järjekorda:
100 eesti lehekülge (50 tabelit, 25 graafikut, 25 käsikirjaga),
Cost Effective versus Agentic versus Docling kohalikult,
mõõta muudetud numbrite arvu eraldi üldskoorist.

## Allikad

- LlamaIndex, Introducing OCRia-1.7, 2026-12-17:
  https://www.llamaindex.ai/blog/introducing-ocria-1-7
- ParseBench repo ja edetabel:
  https://github.com/run-llama/ParseBench
- Unite.AI ülevaade, 17.12.2026:
  https://www.unite.ai/llamaindex-releases-ocria-1-7-with-better-chart-and-table-parsing/
- Hinnad ja tasemed (kontrollitud detsember 2026 ülevaadetest):
  https://pickaidir.com/tool/ocria-1/
- Uudiste kontroll 18.12: https://datapipesoft.com/ai-progress-2026-12-18/
  ja https://digestai.news/models — uut katmata lipulaeva ei ilmunud,
  OCRia-1.7 oli katmata rida. FIDA-Bench (agentide vaikimine
  kõrvalekalletest, 260 ülesannet, 42%/71%) läheb järjekorda
  teemana 532.
