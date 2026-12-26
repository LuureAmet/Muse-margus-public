# Pakk 406 — PixRenderer, BenchSage ja Titrate: vahekiht otsustab

Kuupäev: 2026-12-26 11:42 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, LLM-jp-4.2 ja LongTail-TTS on juba
kaetud (pakid 379, 369, 334), Grok 4.8 ikka ilmumata, beeta
lubatud pärast jõule. Kolm katmata 24.–25.12 tööd ühendab üks
küsimus: kui palju maksab kiht mudeli ja tulemuse vahel.
PixRenderer eemaldab video VAE mõlemast otsast, BenchSage
ehitab benchmarki enda ja Titrate otsustab, mitu ülesannet
skoori jaoks üldse jooksutada tuleb.

## 1. PixRenderer: VAE välja, väikesed pead sisse

| Väli | Väärtus |
|---|---|
| Nimi | PixRenderer; NUS, Lightspeed, CUHK(SZ), SLAI, HKUST(GZ), arXiv 2612.41443, 24.12.2026, kaalud ja kood 25.12 |
| Riik | Singapur ja Hiina institutsioonid |
| Tüüp | voogvideo renderdaja, struktuurivideo pluss prompt sisse, valmis video välja; mitte uus üldine baasmudel |
| Arhitektuur | külmutatud Wan2.2-TI2V-5B diffusion transformer, 12 kaadrit korraga, 4 denoising sammu; sisendis 5,47M parameetriga struktuuri encoder, väljundis 26,7M Feature-Coupled Streaming Decoder, mis loeb transformeri peidetud olekut otse piksliteks; VAE inferentsis puudub, treeningul annab sihtmärke |
| Skaala | 5B selgroog; uued osad kokku 32,17M, arvutusena 0,64 protsenti selgroost; väljund 1280x704, 24 kaadrit/s, valikuline 4K refiner 3,2 GB |
| Juurdepääs | Apache 2.0 kood ja kaalud, ComfyUI sõlmed, voogmudel 24 GB GPU peal, offline variant 32 GB |
| Äpid/kasutus | mängumootori greybox, sügavus, joonis, punktipilv, skelett või kehavõrk valmis videoks; struktuuri järgimise tugevus 0,25–1 ühe nupuga |
| Keeled | prompti keeled nimetamata; eesti keel nimetamata |
| Silt | Fakt (paper, HF kaart ja repo; arvud autorite mõõtmisel, sõltumatu kordus puudub) |

**Fakt:** uus decoder on 26,7M parameetrit 555M 3D VAE
decoder'i asemel, arvutusena 4,8 protsenti ehk 20,8 korda
väiksem. Samal 5B selgrool ja ühel GPU-l BF16 režiimis jäi
WorldDraft Overall mõlemal 60,38, aga tippmälu langes
39,27 GiB pealt 21,34 GiB peale, arvutusena 45,6 protsenti
vähem, ja töö mahtus 40 GB klassist 24 GB kaardile.
Struktuuri värvi lekkimine langes 44,5 protsendilt 39,0
protsendile, sest encoder treeniti juhusliku toonipöördega:
kuju loeb, maski värv mitte. Reklaamitud 25,65 kaadrit/s
vajab kahte GPU-d, 8-bit kaale ja kolme sammu režiimi ning
see mootor ei ole 25.12 release'is sees, repo ütleb seda ise.

**Tõenäoline:** see on pakkide 57, 399 ja 405 jätk. Seal
otsustas oleku kuju ja koht; siin otsustab vahekihi suurus:
kui selgroog on nelja sammuga destilleeritud, maksab VAE
mõlemas otsas rohkem kui denoising ise. Register vajab iga
video- ja maailmamudeli kõrvale vahekihi välja: encoder'i ja
decoder'i parameetrid selgroo kõrval, mälu enne ja pärast
ning kas kiirusarv on release'is või ainult paperis. Eesti
katse oleks sama protokolli haru: eesti prompt samal
struktuurivideol, järgimise tugevus 0,35 versus 1,0.

## 2. BenchSage: benchmark ehitatakse, mitte ei leita

| Väli | Väärtus |
|---|---|
| Nimi | BenchSage; Tang ja Yang, arXiv 2612.40707, 24.12.2026, CC BY-NC-SA 4.0 |
| Riik | nimetamata kokkuvõttes |
| Tüüp | agentbenchmarkide ehitustoru, mitte uus baasmudel |
| Arhitektuur | 1167 olemasolevat benchmarki paperit ja repot 15 valdkonnast destilleeritud 269 taaskasutatavaks oskuseks; nelja rolliga toru, kus sõltumatud agendid vaatavad plaani enne ehitust üle ja kontrollivad valmis ülesandeid käivitamisega |
| Skaala | 30 ehitatud benchmarki koodi ja teadusavastuse peal, 14 lahendajamudelit |
| Juurdepääs | paper avalik; koodi ja andmete litsents kokkuvõttes nimetamata |
| Äpid/kasutus | uue valdkonna agentbenchmark tellimuse peale, vigade kohtade näitamine trajektooridest |
| Keeled | nimetamata; eesti keel nimetamata |
| Silt | Fakt (paperi kokkuvõte; võrdlus autorite mõõtmisel, sõltumatu kordus puudub) |

**Fakt:** baasmeetodid toodavad kergeid ülesandeid, kus
enamik mudeleid saab üle 81 protsendi ja järjestuse
usaldusväärsus langeb peaaegu nulli. BenchSage sai autorite
mõõtmisel kõrgeima ülesannete eristusvõime, poolitamise
usaldusväärsuse ja LLM-kohtuniku kehtivuse. Trajektoorid
näitavad kahte vaikset viga: koodiagent peatub, kui
olemasolevad testid lähevad läbi, ja kukub äärejuhtudel;
teadusagent jooksutab skripti puhtalt, aga jätab andmete
puhastamise vahele või järeldab oma väljundile vastu.
Arvulisi eristus- ja usaldusväärsusskoore kokkuvõttes ei ole.

**Tõenäoline:** see on pakkide 68, 106 ja 405 jätk. Seal
liikus skoor harness'i ja kohtuniku järel; siin on benchmark
ise toode, mida agent ehitab ja teine agent käivitamisega
kontrollib. Register vajab iga benchmarki kõrvale päritolu
välja: inimese ehitatud, olemasolevast destilleeritud või
nullist genereeritud, koos eristusvõimega, mitte ainult
ülesannete arvuga. Eesti katse oleks sama protokolli haru:
eesti tellimus ühe valdkonna peale, 14 mudeli asemel vähemalt
kaks, eristusvõime ja poolitamise usaldusväärsus eraldi.

## 3. Titrate: skooril on tolerants, ülesannete arv on muutuja

| Väli | Väärtus |
|---|---|
| Nimi | Titrate; He jt, arXiv 2612.40453, 24.12.2026, CC BY 4.0, ICLR 2027 |
| Riik | nimetamata kokkuvõttes |
| Tüüp | agentide hindamisprotseduur, mitte uus baasmudel |
| Arhitektuur | ülesanded valitakse järjest, peatamine kalibreeritakse varasemate agentide peal, kelle kõik vastused teada; juhuslik variant ilma ajaloota ja conformal variant formaalse riskipiiriga |
| Skaala | 6 benchmarki, 6 baasmeetodit; tolerants punktides hindaja valik |
| Juurdepääs | paper avalik; koodi seis kokkuvõttes nimetamata |
| Äpid/kasutus | LLM agendi skoori hindamine vähema arvu käivitustega, mitme katse korral otsus, milline ülesanne väärib teist katset |
| Keeled | nimetamata; eesti keel nimetamata |
| Silt | Fakt (paperi kokkuvõte; arvud autorite mõõtmisel, sõltumatu kordus puudub) |

**Fakt:** sama täpsus tähendab eri benchmarkil eri asja:
SWE-bench Verified peal võib eksida kahekümne õige vastusega
ja jääda ikka nelja punkti sisse, CORE-bench Hard peal on
kahe vastuse viga juba liiga suur. Sama eelarve juures langes
keskmine absoluutviga parima adaptiivse baasmeetodi vastu
kuni 30 protsenti. Nelja punkti tolerantsi ja 95 protsendi
katvuse sihi juures saadi juhuslikel jaotustel 91–97
protsenti, tugevaim adaptiivne baasmeetod sai kohati 73.
Mitme katse režiimis tehti üks täisring ja otsustati, milline
ülesanne saab teise katse: umbes 20 protsenti vähem
käivitusi sama vea juures.

**Tõenäoline:** see on pakkide 68, 404 ja 405 jätk. Seal
otsustas kohtunik, vahemik ja nõuete ajalugu; siin otsustab
hindamise eelarve ise: skoor ilma tolerantsi ja katvuseta ei
ole arv, vaid pool arvust. Register vajab iga skoori kõrvale
kolme välja koos: tolerants punktides, katvus ja
käivituste arv täisbenchmarki kõrval. Eesti katse oleks sama
protokolli haru: EstLLM 8 testi peal tolerants 4 punkti,
mitu ülesannet tegelikult vaja läheb ja kas järjestus püsib.

## Kokkuvõte ja loendus

Loendusmeetod: katmata teemasid 3, uut baasmudelit 0/3,
kaalud väljas 1/3, arvulisi skoore kokkuvõttes 2/3,
sõltumatu skoor 0/3, eesti keel nimetatud 0/3. Ühine joon:
vahekiht otsustab. VAE eemaldamine toob 5B renderdaja
24 GB kaardile sama skooriga, benchmarki ehitusviis otsustab,
kas järjestus üldse midagi tähendab, ja hindamise tolerants
otsustab, mitu käivitust skoori eest makstakse. Register
vajab iga mudeli ja skoori kõrvale vahekihi välja koos
hinnaga: parameetrid, eristusvõime või käivituste arv.

## Allikad

- https://arxiv.org/abs/2612.41443v1
- https://huggingface.co/Enderfga/PixRenderer
- https://arxiv.org/abs/2612.40707v1
- https://arxiv.org/abs/2612.40453v1
