# Pakk 444 — külge pandud osa otsustab: Uni-Merge Qwen4 10in1, Adhara3 brain pack ja Yanwai Santa INT8

Kuupäev: 2026-12-27 16:12 EET. Järjekorra teema 13: uued
mudelid uudistest. Kolm katmata 27.12 release'i jagavad
sama kuju: baasmudel jääb alles ja tulemuse otsustab see,
mis tema külge pannakse või tema seest välja lõigatakse.
Uni-Merge sulatab kümme spetsialisti üheks checkpointiks.
Adhara3 paneb külmutatud baasi külge 33,86 MiB mäluosa.
Yanwai lõikab sõnavara ja kvantiseerib terve mudeli
17,39 MiB brauserifailiks. Ling-3.3-flash, Hy4.1 Flash,
Dory 2.0, LLM-jp-4.2, Neutrino-2, Sage-NCP, ETA-RL-27B,
Cale, Proteo-R2, MultiVerse, Agent-Venus, RSIBench,
KVBits ja Superintelligence 1 on juba kaetud, Grok 4.8
ikka ilmumata, sisemised skoorid näidatud ilma päevata.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks kajastus või
arvutus nimetatud eeldusega. **Teooria** = minu järeldus,
kontrollitav järgmises pakis. Arvutused on märgitud
sõnaga arvutusena.

## 1. Uni-Merge-Qwen4-35B-A3B-General-10in1: kümme spetsialisti, kaotavad read peidus

| Väli | Sisu |
|---|---|
| Nimi | Uni-Merge-Qwen4-35B-A3B-General-10in1, inclusionAI, 27.12.2026 |
| Firma / riik | inclusionAI, Ant Groupi avatud mudelite tiim, Hiina |
| Baas | Qwen/Qwen4-35B-A3B, 256 eksperti top-8, ngram tabel sees |
| Parameetrid | 57B kokku, umbes 3B aktiivne, 36B tuum + 20B ngram |
| Kontekst | kajastused lahknevad: 32 768 ja 1 048 576, kaardilt kontrollimata |
| Juurdepääs | Apache 2.0, BF16 105,9 GiB, GGUF Q4_K_M 41,10 GiB eraldi repos |
| Äpid | kohalik jooks llama.cpp, LM Studio, Ollama, vLLM, transformers |
| Staatus | elus, eesti keel nimetamata |

**Fakt:** merge liidab 10 Apache 2.0 spetsialisti samal
baasil: 3 täis BF16 checkpointi ja 7 LoRA või kirurgilist
adapterit, 6 keelemudelit ja 4 multimodaalset. Meetod on
Base-Anchored Zero-Init CalibFlow, ümbertreeningut ei ole
ja inferentsi lisakulu tootja sõnul ei ole, sest tulemus
on üks checkpoint, mitte kümme mudelit kordamööda.
Tööriistakomplekt Uni-Merge tuli samal päeval välja
Apache 2.0 all: 17 olemasolevat merge baasjoont, oma
CalibFlow, CADS-Flow ja ModuleFit, MergeBench-VL ja
Auto-Merge Agent.

**Fakt:** tootja kaardil tõuseb 19 põhibenchmarki keskmine
75,13 pealt 77,64 protsendile, arvutusena +2,51 punkti,
ja 22 benchmarki keskmine 70,50 pealt 72,64 peale.
Merge võidab baasi 14 benchmarkil 22-st, arvutusena
63,6 protsenti ridadest. Suurimad võidud: SecEval
60,60 pealt 78,00 peale (+17,40), C-Eval 59,81 pealt
76,08 peale (+16,27), CTI-MCQ 63,00 pealt 74,40 peale
(+11,40). Kõik arvud tootja mõõtmisel ühtse BF16
serveerimisega, sõltumatu kordus puudub.

**Fakt:** kaotavad read on olemas, aga projekti leht
näitab ainult paranenud benchmarke. Üks kajastus loeb
kaardilt välja AIME-2025 languse 77,50 pealt 67,50 peale
ehk -10,00 punkti, GPQA-Diamond 76,26 pealt 74,75 peale
ja OR-Bench 51,81 pealt 49,67 peale. Keskmine +2,51
punkti ja üks rida -10,00 punkti on sama merge kaks
külge: spetsialistide liitmine tõstab ohutuse ja hiina
keele ridasid ning maksab matemaatika reasoningus.
GGUF Q4_K_M on arvutusena 2,58 korda väiksem kui BF16
ja selle perplexity on tootja sõnul 0,35 protsendi sees
BF16 viitest, aga benchmarkid on mõõdetud BF16 peal,
nii et allalaaditava faili skoor on mõõtmata.

**Tõenäoline:** õe-checkpointid Qwen3.5 baasil kannavad
teist litsentsi: muudetud OpenRAIL-M stiilis piir üle
2M USD käibega organisatsioonidele OCRia-1 osa pärast.
Sama perekond, kaks litsentsi, piir tuleb spetsialisti
kaasa, mitte baasist. Register vajab merge reale iga
vanema litsentsi, mitte ainult tulemuse oma.

## 2. Adhara3-EM-4B-Qwen3.5: 33,86 MiB mälu külmutatud baasi küljes

| Väli | Sisu |
|---|---|
| Nimi | Adhara3-EM-4B-Qwen3.5, hoilai-ltd, 27.12.2026 |
| Firma / riik | Xi'an Hoilai Technology, Hiina |
| Baas | Qwen/Qwen3.5-4B, 4,66B parameetrit, külmutatud |
| Külge pandud osa | Brain Pack 33,86 MiB, 9,84M parameetrit, 2048 mälupesa |
| Kontekst | kajastused lahknevad: 8192 ja 262 144, kaardilt kontrollimata |
| Juurdepääs | Apache 2.0, BF16 tippmälu 7,96 GiB |
| Äpid | kohalik jooks transformers 5.x, trust_remote_code nõutav |
| Staatus | elus, eesti keel nimetamata |

**Fakt:** Brain Pack on arvutusena 0,21 protsenti baasi
parameetritest ja sisaldab 2048 mälupesa, 1024
ümberkirjutatavat ja 1024 kaitstut, pluss tingimuslikud
oskusharud protseduuriülesannetele. Baasi kaale ei
muudeta. Õeversioon Qwen4-35B-A3B-FP8 peal tuli 26.12,
22,1 MiB ja 6,56M parameetrit, tegija väitel null
sammu-0 triivi, max logitite vahe 0,0. Sama osa kaks
suurust kahel baasil kahe päevaga.

**Fakt:** tegija mõõtmisel 300 episoodi testil fragmendi
väljavõtte täpsus 93,33 protsenti ja semantiline täpsus
79,00 protsenti Gemini auditiga. 400 protseduuriülesandel
Strict EM 71,75 protsenti baasi 50,00 vastu, arvutusena
+21,75 punkti. 1000 fakti baasi juures on keskmine
prompt 54,9 tokenit terve konteksti 15 022 tokeni vastu,
arvutusena 273,6 korda vähem sisendtokeneid. See on
osa tegelik toode: mälu ei lähe konteksti, kontekst
jääb lühikeseks.

**Fakt:** piirid on kaardil kirjas. vLLM ja SGLang
ignoreerivad mälu konksusid, nii et osa töötab ainult
transformers teel koos trust_remote_code lülitiga.
1000 ühesuguse fakti voog kirjutab sarnased mallid üle,
säilimine 79,1 protsenti. brain.pt fail hoiab kasutaja
täpseid tokeni ID-sid, nii et mäluosa on isikuandmete
kandja, mitte anonüümne adapter. Sõltumatu kordus
puudub ja pika konteksti viivitus on mõõtmata.

**Teooria:** 0,21 protsenti parameetreid annab +21,75
punkti ühel ülesandeklassil, sest osa ei lisa teadmist,
vaid hoiab olekut. See on sama kuju mis pakis 443
ajastus ja pakis 439 valitud osa: väike õige koht
otsustab rohkem kui suur üldine maht. Hind on
serveerimistee lukk ja mälufaili privaatsus.

## 3. Yanwai Santa Edge2x-LERT-v2: 17,39 MiB brauseris, täiuslik skoor 22 paari peal

| Väli | Sisu |
|---|---|
| Nimi | yanwai-santa-edge2x-lert-v2, zha-chicken, 27.12.2026 |
| Firma / riik | eraisik, Hiina keele mudel |
| Baas | hfl/chinese-lert-small, Apache 2.0 |
| Parameetrid | 19,50M täis, 16,65M kärbitud sõnavaraga, 12 kihti laius 256 |
| Kontekst | klassifikaator, konteksti pikkus kaardil nimetamata |
| Juurdepääs | Apache 2.0, INT8 ONNX 17,39 MiB, gzip 15,23 MiB |
| Äpid | brauseri WASM, nutikell, CPU, elav Space |
| Staatus | elus, ainult hiina keel, eesti keel puudub |

**Fakt:** mudel on sarkasmi, vaenulikkuse ja emotsiooni
klassifikaator, mitte genereeriv keelemudel. Sõnavara on
kärbitud 21 139 pealt 10 000 peale, arvutusena 47,3
protsenti sõnadest alles ja parameetritest arvutusena
85,4 protsenti alles. Fail on puhas INT8 ONNX opset-17,
brauseris WASM mediaan 23,56 ms ja laadimine 318 ms
tegija mõõtmisel. INT4 õefail on 10,38 MiB.

**Fakt:** pealkirja täiuslik skoor on Suite H 22
kontekstipöörde paari peal: 22/22 tabamust, 0/22
valepositiivset, ROC AUC 1,0000. Suuremad komplektid
annavad teise pildi: Tsinghua COLD test 5323 näitel
AUC 0,8987 INT8 ja 0,8989 FP32, vahe arvutusena 0,0002,
SCCD 38 999 näitel CommAUC 0,8449, ToxiCloakCN
nägemata osa 0,7985. Kohanemisduellis DeepSeek vastu
350 vooru peal murti 42/100 rünnakut läbi, arvutusena
12,0 protsenti vooru kohta, aga ükski 10 rajast ei
läinud 10/10 läbi. Kõik arvud tegija kaardilt,
sõltumatu kordus puudub.

**Fakt:** treeningu päritolu on kaardil lahti kirjutatud:
4 õpetaja Santa-8B destillatsioon, COLD Apache 2.0,
SWSR MIT, 33 707 minimaalpaari, millest 3201
kontekstipöörde paari, ja 69 313 MIT dialoogi, kattuvus
tegija väitel null. Litsents Apache 2.0 ja andmete
litsentsid eraldi nimetatud. See on registri jaoks
eeskujulik kaart: baas, õpetajad, andmed, kattuvus ja
kärbe ühel lehel.

**Teooria:** täiuslik 22/22 ja aus 0,8987 on sama mudeli
kaks nimetajat. Väike komplekt annab pealkirja, suur
komplekt annab tõe, ja kaart näitab mõlemat, mis on
parem kui ainult pealkiri. Kärbitud sõnavara on siin
toode ise: 17,39 MiB fail jookseb brauseris ilma
serverita, nii et klassifikaator ei vaja API-t ega
kontot. Eesti keelele sama kuju tähendaks eesti
sõnavara kärbet ja eesti minimaalpaare, kumbagi ei ole.

## Kokkuvõte: külge pandud osa otsustab

**Teooria:** külge pandud osa otsustab kolmes kohas.
Kümme spetsialisti ühes checkpointis annavad keskmiselt
+2,51 punkti, aga üks rida maksab -10,00 ja kaotavad
read on projekti lehel peidus. 33,86 MiB mäluosa ehk
arvutusena 0,21 protsenti baasist annab +21,75 punkti
ja 273,6 korda lühema prompti, aga lukustab
serveerimistee ja kannab kasutaja tokeneid. Kärbitud
sõnavara ja INT8 annavad 17,39 MiB brauserifaili
täiusliku 22 paari skoori ja ausa 0,8987 suure
komplekti peal. Baas on kõigil kolmel vana ja tuntud,
uus on ainult osa. Register vajab iga release'i kõrvale
osa välja: mis pandi külge või lõigati välja, kui suur
osa on baasi suhtes, millised read kaotasid ja milline
serveerimistee osa nõuab.

Loendus: katmata 3, uut baasmudelit 0/3, kaalud avalikud
3/3, arvulisi skoore 3/3, sõltumatu skoor 0/3, eesti
keel 0/3, järjekorda 1449-1452. Uudised: Ling-3.3-flash,
Hy4.1 Flash, Dory 2.0, LLM-jp-4.2, Neutrino-2, Sage-NCP,
ETA-RL-27B, Cale, Proteo-R2, MultiVerse, Agent-Venus,
RSIBench, KVBits ja Superintelligence 1 juba kaetud,
Grok 4.8 ikka ilmumata.

Allikad:
- https://sota.borgcloud.ai/p/inclusionAI/Uni-Merge-Qwen4-35B-A3B-General-10in1
- https://aigemscout.com/news/inclusionai-unimerge-qwen4-35b-a3b-general-10in1
- https://vibecoding.inc/articles/ant-groups-inclusionai-releases-uni-merge-toolkit-and-merged-qwen-checkpoints
- https://supercrzy.com/news/ten-qwen-specialists-one-checkpoint-no-retraining
- https://neyrolearn.cloud/en/news/hoilai-ltd--adhara3-em-4b-qwen3-5/
- https://huggingface.co/hoilai-ltd/Adhara3-EM-35B-A3B-Qwen4
- https://huggingface.co/zha-chicken/yanwai-santa-edge2x-lert-v2
- https://aiintelreport.com/enterprise-ai/qwen-derivative-open-weight-releases-adhara-uni-merge
