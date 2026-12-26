# Pakk 383 — LLaVA-OneVision-2.5 codec-voog, Seed-World 1.0 kutsega maailm, Marlin loop-mälu

Kuupäev: 2026-12-25 18:27 EET run. Järjekorra ülemine teema 13:
uued huvitava omadusega mudelid uudistest. Uudiste kontroll:
LLM-jp-4.2 (pakk 369), Hy4.1 flash (pakid 336, 372),
Ling-3.3-flash (pakk 379), GLM-5.4 kaalud (pakk 317),
ZDTaichu5.1-4B (pakk 241), Reflex 4 (pakk 285),
MiniCPM-o 5.5 (pakk 314) ja Grok 4.8 nimevahetus
(pakk 378, ikka ilmumata) on kaetud. Kolm katmata teemat.
Sildid: Fakt / Tõenäoline / Teooria täpselt. Arvud tegija või
autorite mõõtmisel, kui sõltumatut ei ole nimetatud.

## 1. LLaVA-OneVision-2.5 — video on codec, mitte pildijada

| Väljad | Väärtus |
|---|---|
| Mudel | LLaVA-OneVision-2.5-4B-Instruct ja -9B-Instruct (OV2.5) |
| Tegija / riik | EvolvingLMMs-Lab (Glint Lab, MVP Lab); riik kaardil nimetamata |
| Aeg | tehniline raport, mudelid ja treeningkood 20.12.2026; arXiv 2612.38897 23.12 |
| Tüüp | multimodaalne instruct: pilt, offline video ja elav voogvideo samade kaaludega |
| Arhitektuur | OneVision-Encoder nägemistorn + Qwen3.5 keeleselgroog; Adaptive Peak-Canvas (APC) codec-tokeniseerimine |
| Parameetrid | 4B silt, tegelikult 5,3B; 9B silt, tegelikult 9,38B |
| Kontekst | 262 144 tokenit |
| Juurdepääs / litsents | kaalud Apache 2.0 ilma väravata, treeningkood MIT, voogandmestik avalik |
| Äpid / kasutused | Transformers ja vLLM kaardil; codec-režiim vajab eraldi paketti |
| Huvitav omadus | kuni 30 fps elav voog, iga kaadri juures otsus vaikida / vastata / subtiitrid, kaheksa protokollitokenit |
| Päritolu | Qwen3.5 selgroog, oma encoder; andmestik 391,5k ajatempliga küsimust 95k video peal |
| Staatus | elus, kaalud väljas |
| Silt | Fakt (tegija kaart ja repo) |

**Fakt:** APC loeb video bitivoo liikumisvektoreid ja
jäägi bitikulu ning valib iga ruumikoha jaoks ühe kaadri,
kus see koht kõige aktiivsem on. I-canvas hoiab täis RGB
ankurkaadrit, P-canvas pakib liikumise järgi valitud 3x3
plokke. Üks visuaaltoken katab 48x48 pikslit: patch-16
torn pluss 3x3 ühendamine annab arvutusena 9x ruumisurumise.
Online-režiimis töötab APC põhjuslikult kord sekundis kuni
30 fps juures fikseeritud tokenieelarvega sekundi kohta.

**Fakt:** fork-and-commit duplex: vastamise ajal hargneb
laps-dekooder, mis jagab kaale, KV vahemälu ja korduvolekut
ning kirjutab vastuse, vanem võtab samal ajal kaadreid edasi
ja valmis vastus pannakse vanema mällu tagasi. Autorite
mõõtmisel langes 2048-tokenise vastuse ajal kaadri tippviivitus
1 fps sisendi juures 25,2 sekundilt 187 millisekundile,
arvutusena 135 korda. Võrdlusmudelid voogtestides võtavad
kaadreid 1–4 fps, OV2.5 loeb codec-voogu kuni 30 fps.

**Fakt:** OV2.5-9B üldskoor OVO-Benchil 72,0 MOSS-VL-11B
70,2 vastu ja 4B codec-režiim MotionBench 64,2 kaadrirežiimi
62,4 ja Qwen3.5-4B 60,1 vastu, kõik autorite mõõtmisel.
Offline võidab 9B Qwen3.5-9B ühtlase kaadrivalikuga 22/23
komplektis 2,3–24,1 korda vähemate visuaaltokenitega,
autorite tabelis. Sõltumatut kordust ei ole.

**Tõenäoline:** sildi ja tegeliku suuruse vahe (4B silt,
5,3B parameetrit, arvutusena 32,5 protsenti üle sildi) on
encoderi osa, mida silt ei loe. Register vajab iga
multimodaalse kaardi kõrvale kaks arvu: keeleselgroog ja
tervik koos encoderiga, nagu pakk 378 Versali 16B/18,7B
vahe näitas.

Eesti keel kaardil nimetamata, keelte nimekirja ei ole.

Allikad:
- https://github.com/EvolvingLMMs-Lab/LLaVA-OneVision-2.5
- https://huggingface.co/lmms-lab-encoder/LLaVA-OneVision-2.5-4B-Instruct
- https://www.xerj.org/science/llava-onevision-2-5-30fps-video
- https://aipolix.com/en-us/news/evolvinglmms-lab-open-sources-llava-onevision-2-5-streaming-video

## 2. Doubao Seed-World 1.0 Preview — maailm kutsega, sessioon 60 sekundit

| Väljad | Väärtus |
|---|---|
| Mudel | Doubao-Seed-World-1.0 Preview, ID doubao-seed-world-1-0-preview-261215 |
| Tegija / riik | ByteDance (Volcano Engine Ark), Hiina |
| Aeg | teade 16.12.2026 Volcano Engine FORCE konverentsil Shanghais; dokumentatsioon 15.–16.12 |
| Tüüp | reaalajas interaktiivne maailmamudel, sünkroonse heli ja videoga |
| Arhitektuur | avaldamata; parameetreid ei ole |
| Juurdepääs / litsents | API ainult kutsega, konto halduri kaudu; hinda ja kaale ei ole |
| Äpid / kasutused | veebi SDK @volcengine/seed-world (Chrome 97+), serveri Ark SDK; mänguprototüübid, virtuaaltuurid, interaktiivne jutustus tegija sõnul |
| Huvitav omadus | neli juhtimisviisi korraga: WASD liikumine, hiire vaade, tekstikäsk, lohistatud tee |
| Päritolu | Doubao Seed perekond; baasi ei nimetata |
| Staatus | elus, kutsega beeta |
| Silt | Fakt (tegija dokumentatsioon teiste kaudu) |

**Fakt:** maailm algab tekstikirjeldusest (kuni 500 hiina
märki või 1000 inglise sõna), ühest esimesest kaadrist
(300–6000 pikslit, alla 30 MB) või mõlemast, esimeses või
kolmandas isikus. World objekt kehtib 7 päeva ja seda saab
mitmes sessioonis uuesti kasutada; sessioon ise on ühekordne
ja kestab kuni 60 sekundit. Pärast sessiooni saab 720p,
16:9, 24 fps MP4 salvestuse ja JSONL interaktsioonilogi,
mida hoitakse 7 päeva.

**Fakt:** eelvaate piirid on 3 päringut minutis ja 1
paralleelsus maailma loomisel, 2 päringut minutis ja 1
paralleelsus sessiooni loomisel, 1 aktiivne sessioon.
Arvelduse valem on avalik, ühikuhinnad ainult kutsututele
konsoolis: elava interaktsiooni tokenid = kestus sekundites
x laius x kõrgus x fps / 1024, 1280x720 ja 24 fps juures
arvutusena umbes 21 600 tokenit sekundis ja 60-sekundine
sessioon arvutusena umbes 1,30M tokenit. Token siin ei ole
keelemudeli token, vaid piksliarvelduse ühik.

**Fakt:** benchmarki, järjepidevuse mõõtu ega elava voo
resolutsiooni salvestusest eraldi ei avaldatud. Võrdlus
paki 57 HappyOysteriga: seal 720p üle 3 minuti ja 3D-mälu
väide mõõtmata, siin 60 sekundit ja logi iga sisendi kohta.
Logi on mõõtmise algus: JSONL sündmused annavad hiljem
kontrollida, mida kasutaja tegi, aga mitte seda, kas maailm
jäi samaks.

Eesti keel nimetamata; tekstisisend on kirjeldatud hiina
märkide ja inglise sõnade piiriga.

Allikad:
- https://aicoder.com/news/news-20261216-bytedance-doubao-seed-world-1-0-preview
- https://senrama.com/articles/news/seed-world-1-0-preview-bytedance-interactive-world-model/
- https://efeanidi.com/articles/bytedance-seed-world-1-0-world-model/

## 3. Marlin — loop vajab mälu kohta, mitte rohkem loope

| Väljad | Väärtus |
|---|---|
| Mudel | Marlin, parameetriteta korduv KV mälumehhanism looped mudelitele |
| Tegija / riik | Konstantinos Sarantinos, Gregory Sarantinos (Simeron Technologies); riik nimetamata |
| Aeg | arXiv 2612.39723, 23.12.2026 |
| Tüüp | mehhanism olemasoleva looped mudeli peal, mitte uus baasmudel |
| Arhitektuur | kaks faasi: peidetud olek projitseeritakse sisend-embeddingute pinnale, kirjutatakse virtuaalsetesse prefiks KV kohtadesse BOS tokeni järele |
| Parameetrid | uusi parameetreid 0; testitud nelja avatud looped mudeli peal |
| Juurdepääs / litsents | paper avalik; koodi ega kaale ei leitud |
| Huvitav omadus | kahehüppeline arutlus ilma chain-of-thought tekstita |
| Päritolu | ehitab Liang ja Jha compute-commit-retrieve loopi peale autorite sõnul |
| Staatus | paper, lühike fine-tune vajalik, külmutatud checkpointil nullist ei tööta |
| Silt | Fakt (autorite mõõtmine) |

**Fakt:** eeltreenitud looped mudelid saavad nägemata
kahehüppelistel küsimustel ilma CoT-ta 0,0 protsenti
autorite null-lekke testis. Kaks pudelikaela: loopist väljuv
peidetud olek ei asu sisend-embeddingute pinnal ja kohapealne
uuendamine ei jäta vaheolekule oma kohta promptist eraldi.
Marlin parandab mõlemad: pehme dekodeerimine projitseerib
oleku tagasi embeddingute pinnale ja virtuaalsed prefiks KV
kohad hoiavad vahetulemust.

**Fakt:** lühikese Marlin fine-tune järel tõuseb nägemata
täpsus neljal mudelil 95,5–99,6 protsendile ja põhjusliku
vahetuse pöörded on 96–100 protsenti autorite mõõtmisel.
Ühe kohaga Marlin jõuab Ouro peal 85,2 protsendile ilma
silla järelevalveta. Kontrollid: toored peidetud olekud
samades kohtades annavad 0 protsenti ja kohapealne DiscoLoop
jääb 1,7–3,7 protsendi juurde. Üks register Markovian
ahelatel hoiab 100 protsenti kuni 100 hüppeni pärast
lühikeste ahelate treeningut; neli kohta dekodeerivad H100
peal lühikestel promptidel 6,3–7,0 korda kiiremini kui
fikseeritud 24-tokenine CoT.

**Fakt:** piirid on autorite endi loetletud: GSM8K,
CRUXEval, vähese andmega kreeka keel, hõre SOCRATES kate ja
maskeerimata Wikipedia vahetused. Mehhanism ei ole
nullist töötav: vajab lühikest fine-tune'i ja laiendamine
mitte-looped tihedatele Transformeritele on tuleviku töö.

**Teooria:** kolm teemat ütlevad sama asja kolmel kihil.
OV2.5 ei võta videost rohkem kaadreid, vaid loeb codec'i
enda kulu ja annab vastusele oma hargnemise. Seed-World ei
anna pikemat sessiooni, vaid logi ja 60-sekundilise piiri.
Marlin ei lisa loope ega parameetreid, vaid annab vaheolekule
oma koha. Register vajab iga kaardi kõrvale kolme välja:
mis on sisendi enda struktuur, mis on sessiooni piir ja logi,
kus vaheolek elab. Ilma nendeta loeb atlas ainult suurust.

Loendus: katmata 3, uut baasmudelit 1/3 (OV2.5 perekond,
kaks checkpointi), kaalud väljas 1/3, sõltumatu skoor 0/3,
eesti keel 0/3, järjekorda 1238–1240. Uudised: Grok 4.8
ikka ilmumata, beeta pärast jõule.

Allikad:
- https://arxiv.org/abs/2612.39723v1
- https://arxiv.org/html/2612.39723
