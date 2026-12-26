# Pakk 25 — Sarnased tehnoloogiad süvitsi: embedding ja reranker eesti keelel, diffusion sõltumatute mõõtmistega, Mamba/RWKV hübriidid, JEPA, valgu/DNA/aegrea register

Kirjutatud: 2026-12-14 14:42 EET run, Margus Meigo LLM/keelemudelite atlasele.
Järjekorra teema 3. Pakk G (07) kaardistas tüübid; see pakk mõõdab neid.
Sildid: **Fakt** = avalikult dokumenteeritud või mõõdetud; **Tõenäoline** =
tugev järeldus mitmest allikast; **Teooria** = tõlgendus või väide ilma
sõltumatu tõendita. Iga arvu juures on loendusmeetod ja see, kes mõõtis:
tootja ise või sõltumatu osapool. Need kaks ei ole sama asi.

## 1. Embedding ja reranker: otsingu vaiksed otsustajad, eesti auk

**Fakt:** embedding mudel ei kirjuta teksti. Ta surub teksti üheks vektoriks
nii, et sarnased tekstid satuvad ruumis lähestikku. Reranker loeb päringu ja
iga kandidaadi koos ja järjestab uuesti. RAG-süsteemis otsustavad need kaks,
mida suur LLM üldse näeb. Vale embedding tähendab: LLM vastab valede
dokumentide põhjal, kuigi LLM ise on hea.

### Edetabel ja selle loendusmeetod

**Fakt:** MMTEB alustas 550 ülesandest, filtreeriti 343 peale üle 250 keele
ja siis 131 ülesande peale (MTEB Multilingual v2). Pealkirja skoor on
**Mean (Task)**: lihtne keskmine üle ülesannete, iga ülesanne oma mõõdikuga
(otsing tavaliselt nDCG@10, klassifitseerimine täpsus jne), skaala 0–100.
Erinevate versioonide ja tabelite skoorid ei ole omavahel võrreldavad.
Allikas: https://arxiv.org/html/2502.13595v3

Seis loetud 2026-11-05, MTEB(Multilingual, v2), Mean (Task), 131 ülesannet:

| Mudel | Firma | Riik | Skoor | Otsinguosa | Parameetrid | Juurdepääs |
|---|---|---|---:|---:|---:|---|
| harrier-oss-v1-27b | Microsoft | USA | 74,27 | 78,27 | 27B | MIT avatud |
| KaLM-Embedding-Gemma3-12B | Tencent | Hiina | 72,32 | 75,66 | 11,8B | kogukonna litsents, ühes auditis "mitte EL-ile" |
| Qwen3-Embedding-8B | Alibaba | Hiina | 70,58 | 70,88 | 7,6B | Apache 2.0 |
| llama-embed-nemotron-8b | NVIDIA | USA | 69,46 | 68,69 | 7,5B | NVIDIA litsents |
| Qwen3-Embedding-4B | Alibaba | Hiina | 69,45 | 69,60 | 4,0B | Apache 2.0 |
| harrier-oss-v1-0.6b | Microsoft | USA | 69,01 | — | 0,6B | MIT |
| gemini-embedding-001 | Google | USA | 68,37 | 67,71 | avaldamata | API, 0,15 USD / 1M tokenit |
| Qwen3-Embedding-0.6B | Alibaba | Hiina | 64,34 | 64,65 | 0,6B | Apache 2.0 |
| embeddinggemma-300m | Google | USA | 61,14 | — | 300M | Gemma tingimused |
| bge-m3 | BAAI | Hiina | 59,56 | 54,60 | 568M | MIT |

**Fakt:** sõltumatu audit arvutas keskmised uuesti toorestest ülesandepõhistest
JSON-idest ja sai samad arvud kahe komakoha täpsusega (Qwen3-8B 70,58,
KaLM 72,32, BGE-M3 59,56). See on sõltumatu ümberarvutus, mitte sõltumatu
mudelite uuesti jooksutamine. Allikad: https://getaight.ai/blog/best-embedding-models/
ja https://gpuwerk.com/blog/best-open-embedding-models/

**Fakt:** kommertsliidrid on avalikust tabelist peaaegu kadunud. Voyage-4 ja
Cohere Embed v4/v5 kohta on tulemused ainult 2 ülesandel 131-st, Gemini
Embedding 2 kohta ühtegi täielikku rida ei ole. Nende kohta mujal tsiteeritud
"MTEB skoor" ei ole täielik mõõtmine. Avaliku mitmekeelse tabeli tipus on
avatud kaalud; firmad kolisid privaatsetele tabelitele.
Allikas: https://andrew.ooo/answers/best-embedding-models-2026-ranked/

**Fakt:** RTEB on ainult otsingu tabel. 17 avalikul ülesandel, seis
2026-12-02: Octen-Embedding-8B 75,36, NVIDIA Nemotron-3-Embed-8B 74,57,
voyage-4-large 72,52 (1024 dimensiooni juures), Qwen3-Embedding-8B 69,37,
Cohere embed-v5.0-pro 65,87. Meetod: Mean (Task) üle 17 avaliku ülesande.
Allikas: https://theairankings.com/best-embedding-models/

**Tõenäoline:** tabeli tipus loeb treeningu ülekatte oht. Harrieri
metaandmed loetlevad 27 ülesande nime 131-st treeningandmete seas ja üks
edetabel annab tema zero-shot osaks 78 protsenti, top-6 madalaima. Osa
edumaast võib olla tabeli tundmine, mitte üldine oskus.

### Eesti keele auk — selle osa kuum leid

**Fakt:** 131 ülesande seas on täpselt üks eesti nimega ülesanne:
**EstonianValenceClassification**, klassifitseerimine Postimehe ja Õhtulehe
uudiste peal. Eesti otsingu, sarnasuse, klasterdamise ega rerankimise
ülesannet tabelis ei ole. Eesti klassifitseerimine on 1/131 ehk 0,76
protsenti pealkirja skoori kaalust. Pealkirja skoor ei ütle eesti otsingu
kvaliteedi kohta peaaegu midagi.
Allikas: https://huggingface.co/datasets/mteb/MMTEB-Multilingual-v2

**Fakt:** eesti keele otsingu benchmarki ei leitud: ei MIRACL-eesti, ei eesti
BEIR-i, ei avalikku nDCG tabelit E5 vs BGE-M3 vs Qwen3 eesti keelel.
Belebele-et on olemas, aga see on LLM-i lugemisoskuse valikvastus, mitte
embedding otsing. Vaikimine ei ole tõestus, et keegi pole mõõtnud — aga
avalikku tabelit otsing ei andnud.

**Fakt:** TartuNLP eesti encoder liin on BERT perekond klassifitseerimiseks
ja märgendamiseks, mitte kaasaegne kontrastne embedding mudel:

| Mudel | Tegija | Aasta | Parameetrid | Milleks treenitud |
|---|---|---:|---:|---|
| EstBERT | Tartu Ülikool | 2021 | 110M (124M koos sõnavaraga) | POS, morfoloogia, NER, rubriik, sentiment |
| TartuNLP EstRoBERTa | TartuNLP | — | 278M | XLM-RoBERTa eesti peenhäälestus |
| EMBEDDIA EstRoBERTa | EMBEDDIA | — | 116M | nullist, 40K sõnavara, 1,69 tokenit sõna kohta |

EstBERT treeniti Eesti Rahvuskorpuse 2017 peal: pärast puhastust 3,3 miljonit
dokumenti, 75,7 miljonit lauset, 1154 miljonit sõna. Ta võitis mBERT-i
5 ülesandel 7-st, suhteline veavähenemine 16–18 protsenti. Aga teda ei
treenitud semantilise otsingu jaoks. Tema [CLS] vektori kasutamine lause
vektorina ilma kontrastse peenhäälestuseta on **Teooria**, tõenäoliselt nõrk.
Allikad: https://aclanthology.org/2021.nodalida-main.2.pdf ja
https://huggingface.co/tartuNLP/EstBERT

2024 sõnavara uuringus NER F1 (meetod: NER F1, mitte otsing): EMBEDDIA
EstRoBERTa 83,77, TartuNLP EstRoBERTa 81,37, XLM-R base 80,66, EstBERT 75,72.
Allikas: https://aclanthology.org/2024.iwclul-1.13.pdf

**Teooria:** eesti arhiiviotsingus on tõenäoline järjekord kvaliteedi järgi:
Qwen3-Embedding-4B/8B või Harrier-0.6B või Jina v5-small esimesena,
BGE-M3 ja multilingual-e5-large-instruct väiksemate tõestatud
mitmekeelsetena, EstBERT ainult pärast kontrastset peenhäälestust eesti
päring-passaaž paaridel. Põhjus: kaasaegsed mudelid treenivad 100+ keele
otsinguandmetel 8K–32K kontekstiga; EstBERT-il on eesti morfoloogia, aga
otsingutreeningut ei ole. See tuleb oma eesti päringutega ära mõõta, sest
avalikke eesti otsingu numbreid ei ole. BM25 koos eesti lemmatiseerimisega
aitab tõenäoliselt täpsete nimede, kuupäevade ja liitsõnade juures; tihe
vektor aitab ümbersõnastuse ja keeltevahelise otsingu (et-en/ru/fi) juures.

### Rerankerid

**Fakt, Qweni enda jooks** (meetod: samad top-100 kandidaadid, nDCG skaala
0–100): Qwen3-Reranker-8B mitmekeelne otsinguosa 72,94, 4B 72,74, 0,6B 66,36,
bge-reranker-v2-m3 58,36. 8B ei ole 4B-st selgelt parem: ees ainult hiina
keeles, inglise keeles taga. Allikas: https://reranker.uk/guides/compare-rerankers

**Fakt, Jina 2026 jooks, tootja tehtud** (top-100 jina-embeddings-v5-small
pealt, nDCG@10): jina-reranker-v3.5 (0,6B) BEIR 63,20, MIRACL 74,11;
Qwen3-Reranker-4B BEIR 62,28, MIRACL 76,56, RTEB 77,68. Erinevate
protokollide BEIR numbreid ei tohi omavahel võrrelda.

**Fakt, sõltumatu väike test 2026-09:** 3 inglise andmestikku, 923
sildistatud päringut, keskmine nDCG@10: Voyage rerank-3 0,504, Jina v3.5
0,492, Cohere rerank-v3.5 0,486, Qwen3-Reranker-0.6B kohalik 0,478,
bge-reranker-v2-m3 kohalik 0,471. Kohalikud avatud mudelid olid sekundite
järku päringu kohta, hostitud 185–303 ms mediaan. Eesti keelt testis ei olnud.
Allikas: https://hevmind.com/writing/jev-as-a-reranker/

**Fakt:** Cohere Rerank 3.5 (2024-12-02, 100+ keelt, 4096 konteksti), Rerank 4
(2025-12-11, 32 768 konteksti), Rerank 5 kataloogis 2026-10-21, avalikku
benchmark tabelit ei leitud. Eesti keel on "100+ keele" väite sees
**Tõenäoline**, eesti skoori ei leitud.

### ColBERT, hiline interaktsioon

**Fakt:** üks vektor iga tokeni kohta, skoor on iga päringutokeni parima
dokumenditokeni sarnasuste summa. See matkib cross-encoderit, säilitab
indeksi, aga maksab salvestuses: 128 dimensiooni tokeni kohta tähendab
500-tokenine dokument 500x128 arvu ühe 1024 dimensiooni vektori asemel.

**Fakt:** GTE-ModernColBERT-v1 (LightOn, Prantsusmaa, 2025-05-07, Apache 2.0)
loeb kuni 32 000 tokeni dokumente. mLateOn 2026 HAKARI-Benchil: 115,1M
aktiivset parameetrit, üldine Macro 65,52 (meetod: 550 ülesanderida, Macro =
iga benchmark võrdse kaaluga, nDCG@10 x 100), ainus ColBERT mudel üldise
top-13 seas. See on Nano-komplekti taasehitatud benchmark, mitte täis MTEB.
Allikas: https://huggingface.co/blog/hotchpotch/mlateon-multilingual-colbert-hakari-bench

**Teooria:** hiline interaktsioon võib eesti liitsõnade ja käändevormide
juures aidata, sest tokenitaseme sobitus säilitab haruldased sõnaosad. Aga
indeksi suurus ja tokenizeri kvaliteet otsustavad. Eesti ColBERT skoori ei
leitud.

### Kokkusurumine: Matryoshka ja binaarne

**Fakt:** salvestuse aritmeetika. Float32 vektor: dimensioon x 4 baiti.
1024 dimensiooni = 4096 baiti; 50 miljonit tükki on umbes 205 GB. Binaarne
kvantiseerimine: 1 bitt dimensiooni kohta, 1024 dimensiooni = 128 baiti,
**32 korda väiksem**. Int8: 4 korda väiksem.

**Fakt, tootja mõõtmine:** Gemini Embedding 001 Matryoshka: 68,32 täie 3072
dimensiooni juures, 68,17 poole (1536) juures, 67,99 veerandi (768) juures,
63,31 128 dimensiooni juures. Pool dimensioone maksab 0,15 punkti, 1/24
maksab 5,01 punkti. Meetod: sama MMTEB Mean (Task), ainult väljundi kärpimine.

**Fakt, sõltumatu mõõtmine:** 17 984 tükki, nomic-embed-text-v1.5, 30 päris
küsimust. Täisvektor leidis õige vastuse top-10 sisse 25/30; kärpimine 256 ja
128 dimensioonini hoidis 25/30; 64 dimensiooni langes 21/30 peale. Binaarne
üksi: 32 korda väiksem, ikka 25/30. Binaarne esimene aste + täisvektoriga
ümberjärjestamine tõstis Recall@10 0,49 pealt 0,85 peale. Loendusmeetod loeb:
kattuvus täisvektori top-10-ga on karmim kui "vastus ikka top-10 sees".
Allikas: https://www.bigiron.cc/guides/shrinking-embedding-vectors-matryoshka-pca-and-binary-quantization-measured

### Detsembri 2026 uued embedding kaardid

**Fakt:** Ai2 SPECTER3, 2026-12-08, USA. Neli Apache 2.0 embedding mudelit
teadusartiklitele ja patentidele, 270M kuni 4B, kuni 32 000 tokeni täistekst,
ülesande juhised adapterite asemel. Alused: Microsoft Harrier 270M/0,6B,
Octen-Embedding-4B ja Perplexity pplx-embed-v2-late-0.6b hilise
interaktsiooniga. Ai2 enda SPECTER-Bench, keskmine nDCG@10 üle 54 testi:
SPECTER3-large 0,845, base 0,828, Harrier-0.6B 0,792, SPECTER2 0,721.
Rerankerid on ikka ees: zerank-2 + pplx-decider 0,873. Recall@100: large
83,8 protsenti, SPECTER2 67,1 protsenti. Benchmark on tegija enda ehitatud,
sildid filtreeritud GPT-6.1 / Claude võrdlusega. Kogu perekond treeniti umbes
390 GPU-tunniga; SPECTER3-base 128-baidised binaarkoodid võitsid Semantic
Scholari 4 KB float tootmismudelit tegija mõõtmisel.
Allikad: https://icreat.ai/ai-news/items/s76k54kizoe0mfkd51v8w3a8o ja
https://thakur-nandan.github.io/learning-stack/ir/embeddings/specter3/

**Fakt / Tõenäoline:** NVIDIA Nemotron 3.5 Embed ja Rerank, umbes
2026-12-06/07. Avatud kaaludega 8B ja 1B, mitmekeelne tekstiotsing +
visuaalne dokumendiotsing + rerankimine, OpenMDW-1.1 litsentsi väide.
Tootja väited: parim RTEB ja ViDoRe tulemus; agentse otsingu testis andis
8B rerankeri lisamine +2,1 täpsuspunkti ja 14 protsenti vähem agendi
tokeneid päringu kohta; 1B embedder + 1B reranker võitis 8B embedderit üksi.
Täpsed skooritabelid jäid teisesed kokkuvõtted, sõltumatut mõõtmist ei ole.

**Fakt:** Türgi TÜBİTAK BİLGEM Bilge perekond 2026-12-11 sisaldab
Bilge-embedding-1B, türgi-esimene 1B embedding mudel, allalaaditav Bilge
litsentsiga. Suveräänse embedding mudeli näide: keel omaette tootena, mitte
suure mudeli kõrvalsaadusena. Allikas: https://www.startrise.io/models/

## 2. Diffusion tekst: tootja number vs sõltumatu mõõtmine

**Fakt:** diffusion keelemudeli kiirusväide sõltub peaaegu täielikult stopperi
algus- ja lõpp-punktist. Sama mudel võib ausalt olla korraga 1241 tok/s,
770 tok/s ja 106 tok/s. Kõik kolm mõõdeti Mercury 2.5 peal, erineva aknaga.
Allikas: https://baeseokjae.github.io/posts/mercury-2-5-770-tokens-per-second-2026/

Kolm kiirust tuleb alati eraldi kirjutada:
1. **Decode rate** — tokenid pärast esimest tükki, ainult genereerimisaken.
2. **Output speed API kaudu** — pärast esimest streamitud tükki.
3. **Efektiivne kiirus** — kogu vastus jagatud kogu päringuga, koos esimese
   tokeni ootamisega (TTFT). Tootjad avaldavad peaaegu alati esimest,
   kasutaja tunneb kolmandat.

**Fakt:** diffusion mudelil on struktuurselt halb TTFT: kogu plokk peab mitu
denoising sammu läbima enne, kui midagi näidata saab. Mercury 2.5 oli Puteri
testis kõigis tingimustes neljast mudelist kõige aeglasem esimese tähe
andmises, kuigi genereerimisaknas kõige kiirem.
Allikas: https://developer.puter.com/blog/mercury-2-5-review/

**Tõenäoline:** kiiruseelis on reaalne, aga kitsas: üks kasutaja, lühike kuni
keskmine väljund, latentsustundlik töö. Suure paralleelsuse juures eelis
kahaneb või pöördub, sest diffusion on arvutuspiiratud, autoregressiivne
mudel aga mälupiiratud ja batchimine amortiseerib tema kaalu lugemise.
Allikas: https://lacuna.tiptreesystems.com/work/how-efficient-are-diffusion-language-models-a-critical

### Mercury perekond (Inception Labs, USA) — ainus kommertstoodang

| Mudel | Tootja pealkiri | Sõltumatu number | Kvaliteedi auk | Tootes |
|---|---|---|---|---|
| Mercury Coder Mini 2025 | 1109 tok/s H100 | Artificial Analysis 1109, tootja tsiteerib | mõõdukas | jah, API |
| Mercury 2, 2026-02-24 | 1009 tok/s Blackwell, 1,7 s | AA 711,6; hiljem 329–345 koos TTFT 7,2–7,3 s | SWE-bench Verified 24,8 protsenti | jah |
| Mercury 2.5, 2026-09-08 | 1107 tok/s | AA umbes 770 pärast esimest tükki; Puter 1241 aknas, **106 kogu päring** | AA Intelligence Index 12 | jah |
| Mercury 3, 2026-10-19 | üle 1000 tok/s | stream 850–900; Cerebras AR 2400–2500; agentne töö 65 vs Opus 87 protsenti | agentne töö nõrk | jah |

**Fakt:** Mercury 2 tootis AA evali käigus 69 miljonit väljundtokenit
mediaani umbes 20 miljoni vastu. Mudel on väga sõnaohter. See paisutab
tok/s muljet, aga pikendab tegelikku vastuseaega ja hinda ülesande kohta.
Hind ülesande kohta, mitte tokeni kohta — sama reegel nagu reasoning
pakis 13.

**Fakt:** Mercury 3 sõltumatu test (avatud kood, 637 koodiülesannet, 5 katset):
parim seadistus 86,0 protsenti läbivus, mediaan vastuseaeg 0,83 s. Aga
gpt-oss-120b Cerebrasel: 84,9 protsenti ja 0,34 s. Diffusion ei ole kiireim
viis teksti saada, kui autoregressiivne mudel jookseb spetsiaalsel
riistvaral. Allikas: https://hackernoon.com/the-ai-model-that-promised-to-crush-gpt-6-has-a-surprising-weakness

**Fakt:** nimetatud tootmiskliendid on kõik alamagendi tööd, mitte peamudeli
töö: Augment Code kontekstikompressioon (latentsus 150 s pealt 27 s peale,
kulu miinus 90 protsenti, kliendi enda lugu), OpenCall hääleagendid mediaan
umbes 170 ms, Kilo koodiredaktor Mercury Edit 2 vaikimisi next-edit mudelina.
Kõik ülejäänud diffusion mudelid on demo, avatud kaalud või uurimus.
Ühtegi nimetatud kommertstoodet LLaDA, Dream või DiffusionGemma peal ei
leitud.

**Teooria:** diffusion tegelik toode ei ole kiirem chatbot, vaid madala
latentsusega alamagent teiste mudelite vahel: kontekstikompressioon,
marsruutimine, otsingu ümberkirjutamine, hääleagent, koodi next-edit.

### DiffusionGemma (Google, 2026-06-10, Apache 2.0) — ausaim juhtum

**Fakt, tootja:** Gemma 4 26B A4B MoE peenhäälestus, 25,2B kokku / 3,8B
aktiivset, 256-tokenine canvas, umbes 12 denoising sammu, 15–20 tokenit
forward passi kohta, kontekst 256K. Kiirusväited: üle 1000 tok/s ühel
H100-l, mudelikaardil üle 1100 tok/s madala batchi juures, tehnilises
raportis umbes 1479–1500 tok/s ilma prefillita.

**Fakt, tootja ise avaldab kvaliteedikaotuse** sama aluse AR Gemma 4 vastu:
AIME 2026 69,1 vs 88,3; GPQA Diamond 73,2 vs 82,3; LiveCodeBench v6 69,1 vs
77,1; 128K pika konteksti meenutus 44,1 pealt 32,0 peale. Google ütleb ise:
maksimumkvaliteediks kasuta Gemma 4.

**Fakt, sõltumatu:** vLLM recipe, üks H100, üks kasutaja, SPEED-Bench:
DiffusionGemma 375 väljund-tok/s vs AR Gemma 4 199 (1,9 korda), kogu aeg
0,88 s vs 2,87 s (3,3 korda), aga TTFT 489 ms vs 53 ms (umbes 9 korda
aeglasem). Sama test, neli erinevat "kiirust". Üks kasutaja mõõtis M2 Max
96 GB peal 4-bit MLX pordiga 8–23 tok/s: eelis kaob Apple Siliconil.

### LLaDA, Dream, Seed, ZAYA, Sigma, FLUNG

**Fakt:** LLaDA 2.0-flash (Ant Group, Hiina, 100B/6,1B aktiivset, avatud
kaalud) tootja numbrid: GSM8K 96,06, MATH 95,44, HumanEval 94,51. Sõltumatut
mõõtmist ei leitud. Oma AR õe Ling-flash vastu jääb diffusion mudel alla
(keskmine 66,89 vs 74,60 mini-preview võrdluses). LLaDA 2.1 Speedy Mode:
892 tok/s HumanEval+ peal FP8 kvantiseerituna, aga 248 tok/s
instruction-following ülesandel sama seadistusega. Kood on diffusionile
kõige soodsam domeen, sest ta on struktureeritud ja ennustatav.

**Fakt:** Dream 7B (HKU + Huawei) kogukonna mõõtmine: kvaliteediseadistuses
GSM8K 81,80 protsenti, aga kiirus ainult 2,30 tok/s. Avatud diffusion
mudelite tegelik kiirus ilma spetsiaalse serving stackita on ühekohaline
tok/s, mitte 1000. Algne 256 denoising sammu ongi põhjus.

**Fakt:** Seed Diffusion Preview (ByteDance) tootja väide 2146 tok/s H20
GPU-del, kaalusid ei avaldatud, sõltumatut mõõtmist ei ole võimalik. Kõige
suurem pealkirjanumber ja kõige vähem kontrollitav.

**Fakt:** ZAYA1.5-8B-Diffusion (Zyphra, USA, 2026-12-10, Apache 2.0) ei ole
puhas diffusion, vaid self-speculative hübriid: samad kaalud draftivad
7 tokenit ühe sammu masked diffusioniga ja verifitseerivad
autoregressiivselt samas forward passis. Väljundjaotus on väidetavalt
identne AR dekodeerimisega, kvaliteedikaotust ei peaks olema. Tootja: 8,8B
kokku / 1,3B aktiivset, kuni 2,1 korda kiirem ühe päringu juures, umbes
1215 tok/s ühel B200-l, SWE-bench Verified 61,1 protsenti. Sõltumatut testi
2026-12-14 seisuga ei ole; kiirus töötab ainult spetsiaalses vLLM image'is.
Allikas: https://huggingface.co/Zyphra/ZAYA1.5-8B-Diffusion

**Fakt:** NVIDIA Nemotron-Labs-Diffusion 3B/8B/14B (2026-05-23) on tri-mode:
AR + block diffusion + self-speculation samade kaaludega, tootja väitel
865 tok/s B200 peal self-speculation režiimis. Nemotron-Labs-Sigma 3B/8B
(kaalud 2026-11-12) on continuous diffusion 16-mõõtmelises embedding ruumis,
14 checkpointi, tootja 6-ülesande keskmine Sigma-8B 71,16 vs Dream-7B 58,74
vs LLaDA-8B 41,78, kõik NVIDIA enda mõõtmised. Distilleeritud variandid
annavad tootja järgi 8 tokenit forward passi kohta matemaatikas ja 4
koodis; NeurIPSi blogi väide üle 16 tokeni passi kohta on teine mõõtmine,
mitte sama arv. Allikad: https://huggingface.co/nvidia/Nemotron-Labs-Diffusion-3B
ja https://www.brocker.org/nvidia-releases-nemotron-labs-sigma-diffusion-language-models

**Fakt:** FLUNG 8B (Black Forest Labs, Saksamaa, 2026-12-04) on flow-matching
keelemudel, 128-tokenine plokk, CC BY-NC 4.0 mittekommertslik. Ta ei ole
esimene nullist treenitud diffusion LLM, nagu mõni kajastus väidab: LLaDA
tegi seda 2025. FLUNG on esimene flow-matching keelemudel selles mastaabis.

**Fakt:** reversal curse testis (496 hiina luulerida paari, zero-shot) sai
LLaDA 8B Instruct edasi 51,8 / tagasi 45,6; GPT-4o edasi 82,7 / tagasi 34,3.
Diffusion võidab sümmeetriaga, mitte absoluutse tasemega. Infilling on
diffusiooni treeningeesmärk ise; Mercury FIM 84,8 vs Codestral 82,5 on üks
tugevamaid struktuurse eelise tõendeid.

**Teooria:** 2026 võitja ei ole puhas diffusion, vaid hübriid, kus diffusion
draftib ja AR verifitseerib: ZAYA, Nemotron tri-mode, DiffusionGemma.
Puhas diffusion jääb uurimuseks, kuni keegi näitab sõltumatult mõõdetud
kvaliteedivõrdsust suure batchi juures. Seda tõendit 2026-12-14 seisuga
ei ole.

## 3. Mamba, RWKV ja SSM hübriidid: hübriid võitis, puhas SSM mitte

**Fakt:** 2024–2025 ei võitnud puhas SSM Transformerit. Võitis hübriid: enamik
kihte on Mamba, lineaarne tähelepanu või muu fikseeritud olekuga kiht, osa
kihte jääb tähelepanuks. Tüüpiline suhe 7:1, 9:1 või 3:1. Sama muster
kordub AI21 Jambas, NVIDIA Nemotron-H-s, IBM Granite 4.0-s, Tencent
Hunyuan-TurboS-is, MiniMax-01-s, Qwen3-Nextis ja Kimi Linearis.

**Teooria:** põhjus ei ole ainult kiirus. Tähelepanukihid on täpse otsingu ja
kopeerimise ankrud, SSM osa surub pika konteksti kokku.

**Fakt, vastunäide:** MiniMax tegi 2025-10 M2 täistähelepanuga ja selgitas
ise: hübriid oli tavalistel testidel võrdne, aga suuremal skaalal nõrgem
keerulises mitmeastmelises arutluses; prefix-cache, spekulatiivne
dekodeerimine ja madala täpsusega olek olid tootmises küpsemata. Tootja enda
tunnistus. Allikas: https://huggingface.co/blog/MiniMax-AI/why-did-m2-end-up-as-a-full-attention-model

### Register ja loendusmeetod

Loendus kolmes kihis, sest üks arv valetab:
- **Perekonnad:** 15 (Jamba, Falcon Mamba/H1, Zamba, RecurrentGemma,
  Codestral Mamba, Nemotron-H/Nano, Bamba, Granite-H, Hunyuan-TurboS/T1,
  MiniMax-01, RWKV-7, xLSTM, Qwen3-Next, Kimi Linear, Samba).
- **Suuruse-checkpointid:** umbes 37–40 avalikku (iga suurus üks kord, base ja
  instruct ei ole eraldi, kvantiseeritud variant ei ole eraldi).
- **Selged tooteteenistused:** 5 + 1 arendajaplatvorm. Õige pealkiri ei ole
  "40 hübriidmudelit on tootmises".

| Mudel | Firma | Riik | Aasta | Arhitektuur | Parameetrid | Juurdepääs / kasutus |
|---|---|---|---:|---|---:|---|
| Jamba 1.5 Mini / Large | AI21 Labs | Iisrael | 2024 | Transformer + Mamba + MoE 1:7 | 52B/12B; 398B/94B aktiivne | avatud kaalud, AI21 teenus |
| Jamba2 3B / Mini | AI21 Labs | Iisrael | 2026 | SSM-Transformer, Mini MoE | 3B; 52B/12B | Apache 2.0, 256K kontekst |
| Falcon Mamba 7B | TII | AÜE | 2024 | puhas Mamba | 7B, 5,5T tokenit | avatud kaalud |
| Falcon-H1 | TII | AÜE | 2025 | tähelepanu ja Mamba-2 paralleelselt igas blokis | 0,5B–34B | avatud kaalud |
| Zamba2 | Zyphra | USA | 2024 | Mamba2 + jagatud Transformer kihid | 1,2B / 2,7B / 7,4B | Apache 2.0 |
| RecurrentGemma | Google DeepMind | USA | 2024 | RG-LRU + kohalik tähelepanu 2048 | 2,68B / 8,58B | avatud uurimiskaalud |
| Codestral Mamba | Mistral AI | Prantsusmaa | 2024 | puhas Mamba-2, kood | 7,285B | Apache 2.0; API suleti 2025-06-06 |
| Nemotron-H / Nano 2 | NVIDIA | USA | 2025 | Mamba-2 + vähe tähelepanu | 8B / 47B / 56B; Nano 9B | HF, NGC, NeMo |
| Granite 4.0-H | IBM | USA | 2025 | Mamba-2/Transformer 9:1, osalt MoE | 3B; 7B/1B; 32B/9B | watsonx.ai, HF, NIM, Ollama |
| Hunyuan-TurboS | Tencent | Hiina | 2025 | Transformer-Mamba-MoE, 57 Mamba2 + 7 tähelepanu kihti | 560B/56B aktiivne, 16T tokenit | tooteteenus, Yuanbao |
| MiniMax-Text-01 | MiniMax | Hiina | 2025 | Lightning Attention + softmax 7:1 + MoE | 456B/45,9B aktiivne | avatud väljalase |
| RWKV-7 Goose | RWKV kogukond | — | 2025 | generalized delta RNN | 0,19B–2,9B | Apache 2.0 |
| xLSTM 7B | NXAI | Austria | 2025 | mLSTM | 7B, 2,3T tokenit | avatud kaalud |
| Qwen3-Next-80B-A3B | Alibaba | Hiina | 2025 | Gated DeltaNet + Gated Attention 3:1 + MoE | 80B/3B aktiivne, 262K kontekst | Apache 2.0, API |
| Kimi Linear 48B-A3B | Moonshot AI | Hiina | 2025 | KDA + MLA umbes 3:1 + MoE | 48B/3B aktiivne | avatud kaalud, kernel, vLLM |
| Samba | Microsoft Research | USA | 2024 | Mamba + sliding-window attention | kuni 3,8B | paber ja kood |

**Fakt:** suurim tootetõend ei ole avatud 7B mudel, vaid Tencent
Hunyuan-TurboS: 560B/56B aktiivne, 128 kihist 57 Mamba2, 7 tähelepanu ja
64 FFN/MoE kihti, 256K kontekst. Tencent nimetab seda esimeseks
tööstuslikult kasutusele võetud suureks Mamba mudeliks; "esimene" on
turundusväide, kasutuselevõtt on fakt. Allikas: https://arxiv.org/abs/2505.15431v2

**Fakt:** delta-reegel on 2025 oluline edasiminek. RWKV-7, Gated DeltaNet,
Qwen3-Next ja Kimi KDA kasutavad kõik täpse ülekirjutamise ideed: värav
kustutab vana mälu kiiresti, delta-reegel kirjutab ühe võtme väärtuse
täpselt üle. Aeglane unustamine üksi ei piisa.

**Fakt:** detsembrist kaks uut hübriidi. KT Mi:dm K 3.0 Pro (Korea,
2026-11-30 teatatud) on 120B kokku / 12B aktiivne Mamba/MoE/tähelepanu
reasoning mudel, eelvaade KT Token Factory ja OpenRouter peal. NVIDIA
Nemotron 3.5 Lightning on 30B kokku / 3B aktiivne Mamba-2/MoE/tähelepanu
hübriid kuni 1M kontekstiga, BF16 ja NVFP4 kaalud avalikud, tootja järgi
umbes 670 tok/s oma klassis. Allikas: https://tpsreport.news/changelog

**Fakt:** vLLM 0.35.0 (2026-12-08) eemaldas Mamba1 mudelid ja kernelid ning
DBRX ja TeleChat toe. Arhitektuuri surm käib mootori kaudu: mudel, mida
ükski mootor ei toeta, on praktiliselt surnud. Allikas:
https://ainews.easydayai.eu/articles/vllm-0-35-0-kimi-k3-1-hy4-deepseek-v4-1

### Täpse meenutuse nõrkus, mõõdetuna

**Fakt, sõltumatu akadeemiline:** Zoology treenis 17 mudelit 70M kuni 1,4B
skaalal. Gated-convolution mudelid jäid Transformerist kuni 2,1 perplexity
punkti maha ja **82 protsenti lõhest selgitas associative recall** — paljude
võti-väärtus paaride meelespidamine ja hilisem väljakutsumine (MQAR).
70M tähelepanumudel oli associative recallis parem kui 1,4B
gated-convolution mudel, 20 korda suurem. Hübriidid, kus alla 10 protsendi
kihtidest oli sparse attention, sulgesid 97,4 protsenti perplexity lõhest.
Allikas: https://arxiv.org/abs/2312.04927

**Fakt:** Based (Stanford) ühendab lineaarse tähelepanu ja 64–128 tokeni
sliding-window tähelepanu: kuni 1,3B mudelid võrdusid Mambaga perplexitys
ja olid recall-ülesannetes 10,36 protsendipunkti paremad. Recall langes
oleku vähenedes: umbes 100 protsenti 1 MB olekuga, 50 protsenti 65 KB
olekuga. Otsene mälu ja meenutuse kompromiss.

**Fakt, tootja:** xLSTM 7B pika konteksti variandi RULER keskmine 131K
konteksti juures oli ainult 20 protsenti. "Kontekst mahtus mällu" ja "mudel
leidis õige info" on erinevad väited. Ühe peidetud lause needle-test on
liiga kerge; registris tuleb eristada üks needle, mitu needle-it, MQAR,
muutujate jälgimine, täpne kopeerimine ja mitmeastmeline arutlus pika
konteksti peal.

**Fakt:** kiirus- ja mäluarvud tuleb lugeda tingimustega. Jamba 1:7 suhe
annab umbes 8 korda väiksema tähelepanu-cache kui sama kujuga
täis-Transformer; tootja 256K võrdlus andis 9 GB vs Llama-3.1 70B 80 GB.
Kimi Lineari 20 KDA + 7 MLA kihti andsid KV-cache vähenemise umbes 75
protsenti, mitte 90, sest MLA kihtide cache jääb. Hübriid ei ole null
KV-cachega, vaid väiksema KV-cachega. Kiiruseelis kasvab pika sisendi, pika
väljundi ja suure batchiga; lühikese vestluse juures võivad kernelite
küpsus ja prefix-cache täis-Transformeri uuesti ette viia.

## 4. JEPA ja maailmamudelid: latentne ennustus vs pikslite ennustus

**Fakt:** JEPA ennustab varjatud või tulevase osa esitust (embeddingut),
mitte piksleid ega tokeneid. LeCun pakkus selle välja 2022. **Teooria
(LeCun/AMI):** see on tee füüsilist maailma mõistva planeeriva AI-ni ja
LLM-ide skaleerimine üksi sinna ei vii. See on firma panus, mitte tõestatud
fakt.

| Mudel | Firma | Riik | Aasta | Parameetrid | Treening | Juurdepääs |
|---|---|---|---:|---:|---|---|
| V-JEPA 2 | Meta FAIR | USA | 2025-06-11 | encoder 300M–1B | üle 1M tunni videot + 1M pilti | MIT |
| V-JEPA 2.1 | Meta FAIR | USA | 2026-03-16 | 80M / 300M / 1B / 2B | 163M pilti+videot | MIT |
| VL-JEPA | Meta FAIR | USA | 2025-12 | umbes 1,6B kokku | V-JEPA 2 encoder + EmbeddingGemma | paber |
| LeWM | akadeemiline | — | 2026-03 | 15M artikli järgi, 18,03M checkpointist loetud | toorpikslid, üks GPU | kood |
| H-JEPA | AMI Labs | Prantsusmaa | 2026-10-05 | hierarhilised JEPA-d | simulatsioon | MIT, 93 checkpointi |
| Genie 3 | Google DeepMind | USA | 2025-08-05 | avaldamata | video | AI Ultra tellijatele |
| Cosmos 3 | NVIDIA | USA | 2026-06-01 | Edge 4B / Nano 16B / Super 64B | video + füüsika | OpenMDW-1.1 |
| Dreamer 4 | Google DeepMind | USA | 2025-09 | 2B | 2541 tundi Minecrafti salvestusi | paber |

**Fakt, tootja mõõtmine:** V-JEPA 2 Something-Something v2 top-1 77,3
protsenti, Epic-Kitchens-100 action anticipation recall@5 39,7. V-JEPA 2-AC
on külmutatud encoder + umbes 300M action-conditioned predictor, treenitud
alla 62 tunni sildistamata DROID robotivideo peal (23 000 trajektoori, ka
ebaõnnestumised, ilma tasu ja sildita). Zero-shot Franka kätele kahes
nägemata laboris: pick-and-place tass 80 protsenti, kast 65 protsenti;
meetod 10 katset ülesande kohta labori kohta, kahe labori keskmine.
Planeerimine umbes 16 s tegevuse kohta ühel GPU-l. Litsents MIT; vanemad
I-JEPA/V-JEPA olid CC BY-NC 4.0. Allikas: https://ar5iv.labs.arxiv.org/html/2506.09985

**Fakt:** VL-JEPA (2025-12) on esimene JEPA visioon-keele ülesannetele:
ennustab sihtteksti pidevat embeddingut, tekstidekooder käivitatakse ainult
vajadusel. Sama encoderi ja andmete juures 50 protsenti vähem treenitavaid
parameetreid kui token-ennustav VLM, selective decoding vähendab
dekodeerimisi umbes 2,85 korda. Autorite väide CLIP/SigLIP2 ületamisest on
sõltumatult kordamata.

**Fakt:** LLM-JEPA (2025-09-11) ei ole mudel, vaid treeningeesmärk: tavaline
next-token loss + JEPA liige, mis joondab sama asja kahe vaate embeddingud
(tekst ja kood, regex, SQL). Näide NL-RX-SYNTH Llama-3.2-1B peal: 57,29
protsenti pealt 71,46 protsendi peale, autorite mõõtmine. Hind: treening
umbes 1,5–3 korda kallim sammu kohta. **Tõenäoline:** puhtalt keele peal
JEPA-d veel ei ole; toimivad variandid kas lisavad JEPA liikme LLM-ile või
ühendavad visiooni keelega.

**Fakt:** LeWorldModel (2026-03) treenib stabiilselt otsast lõpuni
toorpikslitest ainult kahe loss-liikmega, 15M parameetrit artikli järgi,
ühel GPU-l mõne tunniga, planeerib kuni 48 korda kiiremini kui
foundation-model põhised maailmamudelid. **Fakt, sõltumatu kontroll:** üks
kordaja luges checkpointist kokku 18,03M parameetrit (artikkel ei liida
projektoreid kokku) ja sai PushT-l 150 episoodi peal 89 protsenti artikli
96 protsendi asemel. Loendusmeetod tuleb alati kirja panna.

**Fakt:** H-JEPA (2026-10-05) on AMI Labs esimene avalik uurimistulemus:
hierarhilised JEPA-d, iga tase ennustab kaugemale oma latentses ruumis.
Visual AntMaze kolme tasemega 73,3 protsenti vs lame LeWM 18,0 protsenti
(3 seemne keskmine); aga PushT-l kolme tasemega ainult 17,3 protsenti.
Sügavam hierarhia näeb vähem klippe.

**Fakt:** AMI Labs, Pariis. LeCun lahkus Metast 2025 lõpus, firma
registreeritud 2025-12-15. Seed ring 1,03 miljardit dollarit 3,5 miljardi
pre-money väärtusel, teatatud 2026-03-10, väidetavalt suurim Euroopa
idufirma seed. Ringi ajal umbes 12 töötajat, 2026-10 umbes 60. Toodet ega
tulu ei ole; firma ise ütleb, et müüdava tooteni võib minna umbes 5 aastat.
**Tõenäoline:** AMI raha on panus ideele, mitte tõend mudeli töötamisest;
ainus avalik tehniline väljund 2026 lõpuks on H-JEPA eeltrükk.
Allikas: https://en.wikipedia.org/wiki/Advanced_Machine_Intelligence_Labs

**Fakt:** vastaspool on generatiivne video. Genie 3 (DeepMind, 2025-08-05):
tekstipromptist reaalajas navigeeritav maailm 720p, 24 fps, järjepidevus
mõni minut, autoregressiivne kaader haaval — ennustab piksleid, JEPA
vastand. NVIDIA Cosmos 3 (2026-06-01) on üks Mixture-of-Transformers
omnimudel: autoregressiivne Reasoner + diffusion Generator, Edge 4B / Nano
16B / Super 64B, OpenMDW-1.1. Dreamer 4 (DeepMind, 2025-09) 2B, treenitud
ainult 2541 tunni salvestatud Minecrafti peal, mängu ennast treeningus ei
puudutatud; 1000 ühe tunni episoodi peal raud-kirka 29 protsenti, teemant
0,7 protsenti — esimene agent, kes sai teemandi ainult offline andmetest.

**Fakt, detsember 2026:** 2026-12-13 postitas Zhejiangi ülikooli doktorant
X-is, et on JEPA "täielikult lahendanud", umbes 800 000 vaatamist, LeCun
vastas emotikoniga. 2026-12-14 seisuga paberit, koodi ega demot ei ole
ilmunud. Silt: **Teooria/väide, tõend puudub.** Denoising Predictive Coding
(2026-12-04) muudab video generatiivse mudeli JEPA-ks; DPC-WAM 1,5B,
treenitud nullist 4500 tunni robotiandmete peal, päris robotil 82 protsenti
(50 rollouti, 5 ülesannet) vs 3,3–14B baasjooned, autorite mõõtmine,
sõltumatu kordus puudub.

## 5. Valgu, DNA ja üksikraku keelemudelid: tähestik ei pea olema inimkeel

Token siin on aminohape (valk), nukleotiid või 6-meer (DNA), geen
(üksikrakk). Treeningtokenid loendatakse sageli korduvate epohhidena:
unikaalsed tokenid ja nähtud tokenid on eri arvud.

| Mudel | Firma | Riik | Parameetrid | Treening | Juurdepääs |
|---|---|---|---:|---|---|
| ESM-2 | Meta FAIR | USA | 8M–15B | UniRef50, umbes 65M järjestust | MIT avatud |
| ESM C | EvolutionaryScale / Biohub | USA | 300M / 600M / 6B | 6,2T tokenit iga suurus | MIT, kõik kolm avatud 2026 |
| ESM3 | EvolutionaryScale / Biohub | USA | 1,4B / 7B / 98B | 98B: 2,78B valku, 771B unikaalset tokenit | 1,4B MIT alates 2026-05; 7B/98B API |
| ProGen2 | Salesforce | USA | 151M–6,4B | üle 1B valgu kokku | BSD-3, kaalud otse |
| ProteinMPNN | Baker lab, U. Washington | USA | 1,66M | PDB assambleed | MIT |
| Evo 2 | Arc Institute + NVIDIA | USA | 7B / 40B | 40B: 9,3T nukleotiidi nähtud, kontekst 1 048 576 bp | Apache 2.0 kaalud+kood+andmed |
| DNABERT-2 | Northwestern U. | USA | 117M | 262B BPE tokenit, 135 liiki | MIT |
| Nucleotide Transformer v2 | InstaDeep + NVIDIA + TUM | UK/USA/Saksamaa | 50M–500M | 250M/500M: 1T tokenit, 850 genoomi | CC BY-NC-SA mitteäriline |
| HyenaDNA | HazyResearch, Stanford | USA | artikli järgi 6,6M, checkpointist 54,6M | ainult inimese hg38, kontekst 1M | BSD-3 kaalud |
| Geneformer V2 | Theodoris lab | USA | 104M / 316M | umbes 104M üksikraku transkriptoomi | Apache 2.0 |
| scGPT | Bo Wang lab, Toronto | Kanada | umbes 51M | üle 33M inimraku, 51 kude | MIT |

**Fakt:** ESM-2 on masked language model: ennustab maskeeritud aminohappeid,
struktuuri kunagi ei näinud, kuid kontaktid ja aatomitäpsus tekivad
skaalaga. Perplexity 10,45 (8M) pealt 6,37 (15B) peale. ESM Metagenomic
Atlas: üle 617M ennustatud struktuuri, üle 225M kõrge kindlusega.

**Fakt:** ESM3 (2024-06-25) arutleb korraga järjestuse, 3D struktuuri ja
funktsiooni tokenite üle. 98B on suurim treenitud valgu keelemudel ja tema
kaalud on suletud, juurdepääs API kaudu. Avatud 1,4B mudel on
ohutusfiltritega treenitud: antikehade, viiruste ja select-agent/toxin
järjestused eemaldatud. Avatuse piir jookseb siin suuruse järgi.

**Fakt, laboris kinnitatud:** esmGFP (ESM3 98B) on 229 jäägiga helendav valk,
ainult 58 protsenti identne lähima loodusliku fluorestseeruva valguga,
autorite hinnangul üle 500 miljoni aasta evolutsiooniline kaugus.
Sünteesitud ja mõõdetud laboris, plasmiid Addgene-is, korratav. ProGen
lüsosüümid: 100 kunstlikku sünteesitud, 73 protsenti funktsionaalsed vs
looduslikud 59 protsenti; aktiivsus säilis kuni 31,4 protsendi identsuseni
lähima loodusliku valguga. ProteinMPNN disainidest väljendus lahustuvalt
73/96.

**Fakt:** Evo 2 (eeltrükk 2025-02-19, Nature 2026-03-04) StripedHyena 2
arhitektuur, üks nukleotiid on üks token, kontekst kuni 1 048 576 bp.
"9,3T tokenit" on nähtud tokenid astmelise õppekavaga; andmestik ise on
8,8T, üle 128 000 genoomi. Inimest nakatavad patogeenid treeningust
eemaldatud. Zero-shot BRCA1 variantide patogeensuse klassifitseerimine
ilma selle ülesande treeninguta.

**Fakt, detsember 2026:** NVIDIA CodonFM-Encodon-5B-v1 (2026-12-11) on
4,85B avatud RNA alusmudel, tokeniseerib kodeerivad järjestused koodoni
kaupa, kontekst 2048 tokenit. Tokeni valik on jälle esimene disainivalik:
koodon, mitte nukleotiid. Allikas: https://tpsreport.news/changelog

**Fakt:** üksikraku mudelite parameetrid (10M–316M) on valgu ja DNA omadest
suurusjärke väiksemad, sest token on geen ja sõnavara umbes 20–60K;
andmestiku ühik on rakk, mitte token, ja tokenite koguarvu enamasti ei
avaldata. Geneformeri "104M" on korraga nii korpuse rakkude arv kui ühe
mudeli parameetrite arv — nimekonflikt, mis loenduses segab.

## 6. Aegrea alusmudelid: keelemudel, mille keel on arvud

**Fakt, mõõtmismeetod kõigepealt:** GIFT-Eval (Salesforce, NeurIPS 2024) on
97 konfiguratsiooni (andmestik x sagedus x horisont) 28 andmestikust.
Normaliseeritud MASE ja CRPS on mudeli viga jagatud seasonal-naive veaga
samal aknal, geomeetriline keskmine üle konfiguratsioonide; väiksem on
parem, 1,0 on seasonal-naive tase. Edetabel on liikuv ja osaliselt
saastunud: alates 2025-08 on test-lekke veerg ja mitu mudelit on
eeltreenitud GIFT-Eval Pretrain osa peal, seega "zero-shot" tähendab seal
sageli "testiosa ei näinud", mitte "andmestikku ei näinud". Sõltumatu
analüüs: 28 andmestikku lahutavad usaldusväärselt ainult umbes 6,8
edetabelikohta; top-10 naabrid ei ole enamasti statistiliselt eristatavad.

| Mudel | Firma | Riik | Parameetrid | Kontekst | Litsents | GIFT-Eval |
|---|---|---|---:|---:|---|---|
| Chronos-2 | Amazon | USA | 120M (small 28M) | 8192 sammu | Apache 2.0 | CRPS 0,4854; sõltumatu kordus 0,4828 |
| TimesFM 2.5 | Google | USA | 200M | 16 384 sammu | Apache 2.0 | sõltumatu kordus CRPS 0,4923 |
| Moirai 2.0 small | Salesforce | USA | 11,4M | patch 16, 512 tokenit | CC BY-NC mitteäriline | MASE 0,728, CRPS 0,516 |
| Lag-Llama | ServiceNow | USA | 2,45M | 32–1024 sammu | Apache 2.0 | tulemust ei leitud, mudel enne benchmarki |
| Toto 2.0 | Datadog | USA | 4M–2,5B | — | Apache 2.0 | 1B: MASE 0,699, CRPS 0,478 mudelikaardil |
| Sundial base | THUML, Tsinghua | Hiina | 128M | 2880 sammu | Apache 2.0 | 2025-05 esimene MASE tolleaegses tabelis |
| Chronos-3 | Amazon | USA | 25M / 46M / 156M / 473M / 1,5B | 32 768 sammu | Apache 2.0 | Amazoni skill-skoor 56,9 vs Chronos-2 51,5 |
| TimesFM 3.0 | Google | USA | avaldamata | — | mitteäriline, mitte tootmisse | Google väitel esimene kolmel tabelil |

**Fakt:** Moirai 2.0 puhul skaleerimine ei aidanud: small 11,4M (0,728 /
0,516) võitis base 87,1M (0,732 / 0,525) ja large 305M (0,743 / 0,530).
Toto 2.0 näitab vastupidist: üks retsept skaleerub 4M pealt 2,5B peale ja
iga suurus parandab tulemust, tootja väitel ainult Datadogi observability
ja sünteetilisel andmestikul, avalikku prognoosiandmestikku nägemata.
Skaleerimisseadus ei ole siin universaalne; andmestik otsustab.

**Fakt:** Chronos-3 (Amazon, 2026-12-04) viis Apache 2.0 suurust, kontekst
32 768, 103 quantile taset, prognoosi saab juhtida ingliskeelse märkega
(püha, poe avamine). Aus avalikustus: GIFT-Evali train-osad on treeningus
sees, test-osad väljas — GIFT-Evalil on see "pretrained", mitte puhas
zero-shot. Sõltumatut kordust 2026-12-14 seisuga ei ole.
Allikas: https://tsfm.ai/blog/chronos-3-event-notes-and-peak-demand

**Fakt:** TimesFM 3.0 (Google, 2026-08) on Google väitel esimene fev-benchil,
TIME-il ja GIFT-Evalil, aga kaalud on mitteärilise, mitte-tootmislitsentsiga;
2.5 jäi Apache 2.0. Edetabeli tipus on mudel, mida saab rentida BigQuery
kaudu, mitte vabalt kasutada. Sõltumatu seitsme mudeli ensemble sai
2026-11 GIFT-Evalil CRPS 0,4459 ja MASE 0,6580, võites parima üksikmudeli
ja TimesFM-3 edetabeliskoori — ensemble autorite oma jooks, mitte
edetabeli esitus.

## Kokkuvõte: üks tuum, palju kehasid, mõõtmine otsustab

**Fakt:** kõigis kuues valdkonnas on "keelemudel" laienenud tokeni
tähendust: teksti vektor, maskeeritud tekstiplokk, fikseeritud olek,
piksli esitus, aminohape, nukleotiid, geen, ajapunkti patch. Suurimad:
ESM3 98B suletud, Cosmos 3 64B avatud, Evo 2 40B avatud, Harrier embedding
27B avatud, Toto 2.0 2,5B, V-JEPA 2.1 2B.

**Tõenäoline:** avatuse suund on kahene. Bioloogias ja aegreas liiguvad
kaalud MIT/Apache poole (ESM C, ESM3-open, Evo 2, Chronos-3), aga iga firma
jätab tipu kas API taha (ESM3 98B, Genie 3, Voyage, Cohere) või
mitteärilise litsentsi alla (TimesFM 3.0, Moirai 2.0, Nucleotide
Transformer, FLUNG, Jina v5). Sama muster nagu vestlusmudelitel pakis 17:
avatuse nihe järgib raha, mitte ideoloogiat.

**Teooria:** järgmine suur nihe ei pruugi olla suurem LLM, vaid osade uus
kombinatsioon: embedding ja reranker mälus, diffusion alamagent, SSM
hübriid pika konteksti kokkusurujana, tähelepanu ankruna, maailmamudel
planeerijana. Atlas peab iga uue mudeli puhul küsima: milline keha, milline
token, milline koht ahelas, kes mõõtis ja millise aknaga.

## Kuumad leiud

1. **Fakt:** eesti keele embedding auk on mõõdetav: MMTEB 131 ülesande seas
   üks eesti ülesanne, klassifitseerimine, 0,76 protsenti skoori kaalust;
   eesti otsingu benchmarki ja TartuNLP kontrastset embedding mudelit
   avalikult ei leitud. **Miks oluline:** iga eesti RAG süsteem valib täna
   embedding mudeli ilma eesti numbriteta. Esimene eesti otsingu tabel
   (100–300 päris päringut, Recall@10 ja nDCG@10 eraldi et, en-et, ru-et)
   oleks atlase enda mõõtmine, mitte kellegi teise tabel.
2. **Fakt:** sama diffusion mudel on ausalt 1241, 770 ja 106 tok/s korraga,
   sõltuvalt stopperi aknast (Mercury 2.5). Pealkirjanumber ülehindab
   kasutaja kogetud kiirust 3–10 korda TTFT ja sõnaohtruse tõttu.
   **Miks oluline:** kiirus ilma aknata ei ole mõõtmine, nagu skoor ilma
   eelarveta reasoning pakis.
3. **Fakt:** hübriid võitis puhta SSM-i igas riigis: Jamba 1:7, Granite 9:1,
   Qwen/Kimi 3:1, Hunyuan 57 Mamba + 7 tähelepanu kihti 560B skaalal.
   Zoology järgi selgitab associative recall 82 protsenti fikseeritud oleku
   lõhest. **Miks oluline:** täpne meenutus ja kokkusurumine on kaks eri
   elundit; MiniMaxi tagasipöördumine täistähelepanu juurde näitab piiri.
4. **Fakt:** JEPA leeril on raha ja kitsad võidud, mitte toode: AMI seed
   1,03 miljardit dollarit, V-JEPA 2-AC zero-shot robot 65–80 protsenti
   62 tunni sildistamata videoga, aga firma ise ütleb tooteni umbes
   5 aastat. Detsembri "JEPA lahendatud" väitel paberit ega koodi ei ole.
   **Miks oluline:** latentne ennustus on tõsine uurimissuund ja samas
   kõige kergemini ülehinnatav.
5. **Fakt:** bioloogia keelemudelid on laboris kinnitatud, mitte ainult
   benchmarkis: esmGFP 58 protsendi identsusega, ProGen lüsosüümid
   73 protsenti funktsionaalsed, Evo 2 40B Apache 2.0 koos andmetega.
   Tipp jääb suletuks: ESM3 98B ainult API. **Miks oluline:** tähestik ei
   pea olema inimkeel ja avatuse piir jookseb suuruse järgi.
6. **Fakt:** aegreas skaleerimine nii töötab kui ei tööta: Moirai 11,4M
   võitis 305M, Toto skaleerus 4M pealt 2,5B peale iga sammuga paremaks.
   Chronos-3 tuli 2026-12-04 Apache 2.0 viie suurusega, TimesFM 3.0 tipus
   mitteärilise litsentsiga. **Miks oluline:** andmestik ja litsents
   otsustavad rohkem kui parameetrite arv.

## Järjekorra soovitused

1. Eesti otsingu mõõtmine üks protokoll: BM25-lemma, BGE-M3, Qwen3-0.6B/4B,
   Jina v5-small, Harrier-0.6B, reranker top-50; et, en-et, ru-et eraldi.
2. Nemotron 3.5 Embed/Rerank ja SPECTER3 sõltumatu kontroll; Bilge-embedding
   suveräänse embedding näitena.
3. Diffusion hübriidide sõltumatu kiirusprotokoll: TTFT, decode, kogu aeg,
   hind õige vastuse kohta; ZAYA ja Sigma kordusmõõtmine.
4. Mi:dm K 3.0 Pro ja Nemotron 3.5 Lightning kaardid algallikatest;
   vLLM Mamba1 eemalduse järelmõju vanadele checkpointidele.
5. AMI H-JEPA järgmine väljund ja DPC kordus; "JEPA lahendatud" väite
   paberi ilmumise kontroll.
6. CodonFM RNA kaart ja ESM3 98B API juurdepääsu tingimused; aegrea
   Chronos-3 sõltumatu GIFT-Eval kordus.
