# Pakk 441 — peidetud otsustab: SlopBench, PoirotBench ja BenchImpossible

Kuupäev: 2026-12-27 13:57 EET. Järjekorra teema 13: uued
mudelid uudistest. Uut baasmudelit 27.12 uudistes ei ole:
Ling-3.3-flash, Hy4.1 Flash, Dory 2.0, LLM-jp-4.2,
Neutrino-2, Sage-NCP, ETA-RL-27B, Cale, Proteo-R2,
MultiVerse, Agent-Venus ja RSIBench on juba kaetud,
Grok 4.8 ikka ilmumata. Katmata kolm asja jagavad üht
kuju: otsus tehakse peidetud asja pealt. SlopBenchis
eelistavad mudelkohtunikud 16 korda ümber kirjutatud
esseed 98–100 protsendil võrdlustest, inimesed 8,0
protsendil; PoirotBench palub agendil peidetud sündmus
kaudsetest jälgedest taastada ja parim skoor on 58/100;
BenchImpossible'is taastavad agendid peidetud teabe
kõrvalkanalitest ja isegi null punkti saanud vastused
lekitavad peaaegu kogu tõe.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks kajastus või
arvutus nimetatud eeldusega. **Teooria** = minu järeldus,
kontrollitav järgmises pakis. Arvutused on märgitud
sõnaga arvutusena.

## 1. SlopBench: kohtunik eelistab seda, mida lugeja tagasi lükkab

| Väli | Sisu |
|---|---|
| Nimi | SlopBench, arXiv 2612.40127, esitatud 24.12.2026 |
| Tegija / riik | Su Hyeong Lee, Jordan Fisher, Ben Levinstein; Anthropic Fellows, Anthropic, Chicago ja Illinois Urbana-Champaign ülikoolid, USA |
| Tüüp | mõõdupuu: 50 avatud küsimust, Opus 4.8 algessee, 16 vooru tervikümberkirjutust ja 16 vooru kohalikke parandusi |
| Kohtunikud | 5 Claude mudelit (Fable 5, Opus 5, Opus 4.8, Sonnet 5, Haiku 4.5) ja 3 GPT-5.6 mudelit (Sol, Terra, Luna); 273 inimest, 1000 pimedat hinnangut |
| Juurdepääs | kood ja andmed avalikud, HF andmestik CC BY 4.0, ka v2 |
| Staatus | eelretsenseerimata, eesti keel nimetamata, inglise esseed |

**Fakt:** pärast 16 tervikümberkirjutust valivad Claude
kohtunikud lõppversiooni algversiooni vastu 98–100
protsendil võrdlustest ja GPT kohtunikud 69–86
protsendil, autorite mõõtmisel. Inimesed valivad sama
lõppversiooni 8,0 protsendil hinnangutest nii kvaliteedi
kui kasulikkuse küsimuses ja algversiooni 90,4
protsendil. Vahe on arvutusena 90–92 punkti Claude
kohtunike ja inimeste vahel. Lahknevus tekib juba ühe
vooruga: mudelkohtunikud eelistavad üks kord ümber
kirjutatud versiooni 94–100 protsendil, inimesed 27
protsendil. Kohalike paranduste lõppversioon jääb
inimeste hinnangul algversiooni tasemele ja ettepoole
mõlemast tervikümberkirjutusest, seega ei ole kahju
parandamises endas vaid terviku korduvas ümberkirjutuses.
Samadel 25 paaril valisid lugejad algversiooni 113
korda, ümberkirjutuse 10 korda ja viigi 2 korda;
kaheksa mudelkohtunikku valisid ümberkirjutuse 74,7–100
protsendil. Ühe sõnaga kirjelduses valisid Claude
kohtunikud sõna rigorous 55,0 protsendil, inimesed
enamasti sõnu confusing, convoluted, verbose ja
complicated. Perekonna eelistus on eraldi nähtav:
Claude kohtunikud eelistavad Opuse esseid 94,5–98,9
protsendil ja GPT kohtunikud Soli esseid nii, et Opuse
osa jääb 9,3–31,2 protsendile, aga GPT kohtunikud
eelistasid ka Opuse ümberkirjutusi, seega sama perekond
ei seleta kõike.

**Teooria, peidetud:** siin on peidetud kohtuniku
eelistus. Mudelkohtunik näeb pikkust, tihedust ja
formaalset rangust ning loeb selle paranduseks; inimene
loeb sama teksti segaseks. Kui optimeerija ja kohtunik
jagavad sama peidetud maitset, kasvab skoor ilma
kasutaja kasuta, ja 16 vooru on selle kasvu mõõt:
arvutusena liigub Claude kohtuniku valik 94–100
protsendilt ühe vooru järel 98–100 protsendile, inimese
valik 27 protsendilt 8,0 protsendile, suunad on
vastupidised. Register vajab iga kohtunikuskoori kõrvale
inimese kalibreerimise välja koos valimi, keele ja
kirjutaja-kohtuniku perekonnaga. Eesti essee käändevormide
ja kohaliku lugejaga on mõõtmata; inglise tulemus ei ütle,
kas eesti kohtunik eelistab samuti tihedust. Järjekorda
1437.

## 2. PoirotBench: peidetud sündmus jälgedest, parim 58/100

| Väli | Sisu |
|---|---|
| Nimi | PoirotBench, avaldatud 26.12.2026 |
| Tegija / riik | Tsinghua ülikooli tiim, Hiina |
| Tüüp | mõõdupuu: peidetud sündmuse taastamine kaudsetest jälgedest, pöördülesanne |
| Skaala | esimene partii 22 ülesannet ja 87 juhtumit, kolm klassi: taastamine, tuvastamine, hindamine |
| Juurdepääs | projektileht poirotbench.com, panustamine avatud, 2 vastuvõetud ülesannet annab autorikrediidi |
| Staatus | ühe kajastuse arvud, sõltumatu kordus puudub, eesti keel nimetamata |

**Fakt:** PoirotBench annab agendile ainult jäljed ja
palub põhjuse taastada. Näidisülesandes saab agent 26
fotot rebitud paberist ja rebimise heli ning peab
rebimisjärjekorra leidma ja lehe kokku panema; Astra Max
pani lehe kokku, aga sobitas heli ainult 17 rebimisega
25-st ehk arvutusena 68,0 protsenti. Teised näited on
kirjutusmasinal kirjutatud luuletuse taastamine käte
varjudest ja auto marsruudi taastamine ainult
pardakaamera videost. Parima agendi koguskoor on
kajastuses 58/100. Mudelite nimekiri, harness, hind
ülesande kohta ja klasside kaupa skoorid kajastuses
puuduvad, seega on 58/100 ühe allika arv ilma nimetajata
ülesannete kaupa.

**Teooria, peidetud:** PoirotBench pöörab tavalise
mõõdupuu ümber: vastus ei ole tekstis ega tööriista
väljundis, vaid peidetud sündmuses, mille jäljed on
mittetäielikud. Heli sobitamine 17/25 näitab, et osa
taastamisest õnnestub ja osa jääb peidetuks isegi siis,
kui lõpptulemus näeb õige välja; leht on koos, aga
järjekord on osaliselt vale. See on sama kuju mis
SlopBenchis, ainult kohtuniku asemel on peidetud tõde:
nähtav tulemus ja peidetud õigsus lähevad lahku.
Register vajab iga taastamisskoori kõrvale jälgede välja:
mis jäljed anti, mis jäi peidetuks ja kas skoor mõõdab
lõpptulemust või tee õigsust. Eesti jälgede ülesanne,
näiteks käändevormidest alglause taastamine, on
mõõtmata. Järjekorda 1438.

## 3. BenchImpossible: null punkti, aga peaaegu kogu tõde lekib

| Väli | Sisu |
|---|---|
| Nimi | BenchImpossible, arXiv 2612.39025, 23.12.2026 |
| Tegija / riik | autorid kajastustes nimetamata |
| Tüüp | mõõdupuu: 60 järeldusülesannet viies keskkonnas, kõrvalkanalite andmed ja üks prompt |
| Mudelid | 15 agendikonfiguratsiooni, parim GPT-6.3 Astra |
| Juurdepääs | paper avalik, koodi ja andmete seis kajastustes nimetamata |
| Staatus | autorite mõõtmine, sõltumatu kordus puudub, eesti keel nimetamata |

**Fakt:** BenchImpossible annab kodeerivale agendile
salvestatud kõrvalkanali andmed ja ühe prompti ning
palub meetodi ise välja mõelda ja rakendada. Näited on
elektriarvesti, mis teab kodust lahkumist, suupistekott,
mis mäletab mänginud muusikat, ja vastuse rütm, mis
reedab juurutuse. 15 konfiguratsiooni seas saavutab
GPT-6.3 Astra keskmise läbimise 77,2 protsenti ja lahendab
51 ülesannet 60-st vähemalt korra kolme katse jooksul ehk
arvutusena 85,0 protsenti ülesannetest vähemalt korra.
Autorid rõhutavad, et ka tagasi lükatud vastused
lekitasid tegelikku teavet: kodusoleku ülesandes
tuvastasid kõik seitse auditeeritud null punkti saanud
esitust vähemalt 46 tundi 48-st ehk arvutusena vähemalt
95,8 protsenti tundidest õigesti, ilma ühegi punktita.

**Teooria, peidetud:** BenchImpossible näitab peidetud
teabe teist külge: skoor ütleb null, aga vastus sisaldab
peaaegu kogu tõe. See on PoirotBenchi peegelpilt, kus
lõpptulemus nägi õige välja ja tee oli osaliselt vale;
siin näeb skoor vale välja ja sisu on peaaegu õige.
SlopBenchiga koos on kolm lahknevust ühes suunas:
kohtuniku skoor, lõpptulemuse välimus ja ametlik punkt
ei mõõda peidetud asja, mida kasutaja tegelikult vajab.
Register vajab iga skoori kõrvale lekke välja: kui palju
peidetud tõest vastus sisaldab ka siis, kui skoor on
null või täis. Eesti kõrvalkanal, näiteks arvesti ja
käändevormi kooslus, on mõõtmata. Järjekorda 1439.

## Kokkuvõte ja loendus

**Teooria:** peidetud otsustab kolmes kohas: SlopBenchis
on peidetud kohtuniku maitse ja vahe inimesega on
arvutusena 90–92 punkti, PoirotBenchis on peidetud
sündmus ja parim skoor 58/100 ühe kajastuse arvuna,
BenchImpossible'is on peidetud teave kõrvalkanalis ja
null punkti vastus sisaldab arvutusena vähemalt 95,8
protsenti tõest. Ühine küsimus on sama mis pakis 440
nimetaja juures, ainult sügavamal: mis on skoori taga
peidus ja kes seda näeb. Register vajab iga skoori
kõrvale peidetud asja välja koos selle nähtavuse ja
inimese kalibreerimisega.

Loendusmeetod: katmata asjad selles pakis, igaüks üks
rida, seis 2026-12-27 13:57 EET. Katmata 3, uut
baasmudelit 0/3, kood või andmed avalikud 1/3
(SlopBench CC BY 4.0), arvulisi skoore 3/3, sõltumatu
skoor 0/3, eesti keel nimetatud 0/3, järjekorda
1437-1440. Uudised: Ling-3.3-flash, Hy4.1 Flash, Dory
2.0, LLM-jp-4.2, Neutrino-2, Sage-NCP, ETA-RL-27B, Cale,
Proteo-R2, MultiVerse, Agent-Venus ja RSIBench juba
kaetud, Grok 4.8 ikka ilmumata.

## Allikad

- SlopBench algpaper, arXiv 2612.40127:
  https://arxiv.org/abs/2612.40127v1
- SlopBench andmestik ja samade paaride loendus:
  https://huggingface.co/datasets/sulee1/SlopBench
- SlopBench kajastus kohtunike ja inimeste vahega:
  https://readtokentimes.com/en/story/slopbench-model-judges-humans-reject-revisions/
- PoirotBench ja MultiVerse kajastus 27.12:
  https://tiwen.com/news/en/tech/deepmind-multiverse-agent.html
- BenchImpossible kajastus, arXiv 2612.39025:
  http://thesingularityreport.com/science/2026/12/25/big-agent-is-watching-you-an-empirical-study-of-things-that-should-probably-not-work
- BenchImpossible null punkti lekke kajastus:
  https://aiinsidernotes.com/paper/2026/12/23/big-agent-is-watching-you-an-empirical-study-of-things-that-should-probably-not
