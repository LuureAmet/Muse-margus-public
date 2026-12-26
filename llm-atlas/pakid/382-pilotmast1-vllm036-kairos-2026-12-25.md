# Pakk 382 — PilotMast-1 ilma keelemudelita, vLLM 0.36 serveerimiskiht, Kairos vana paper uue uudisena

Kuupäev: 2026-12-25 17:42 EET run. Järjekorra ülemine teema 13:
uued huvitava omadusega mudelid uudistest. Uudiste kontroll:
LLM-jp-4.2 (pakk 369), EcoHuman-1/EcoSlop-9B (pakk 206),
Prose (pakk 380), Hy4.1 flash (pakid 336, 372), Ling-3.3-flash
(pakk 379), Dory2.0 (pakk 302), Kimi K3.2 Flash (pakk 271),
Neutrino-2 (pakk 334), FLINT (pakk 306), HappyShrimp 2.0
(pakk 381) ja Grok 4.8 nimevahetus (pakk 378) on kaetud.
Kolm katmata teemat.
Sildid: Fakt / Tõenäoline / Teooria täpselt. Arvud tegija või
autorite mõõtmisel, kui sõltumatut ei ole nimetatud.

## 1. PilotMast-1 — hävituslennuki juht ilma keelemudelita

| Väljad | Väärtus |
|---|---|
| Mudel | PilotMast 1, kaks checkpointi: Principal ja Swarm |
| Tegija / riik | Enzo Rafael Casagrande (MastLLM); riik kaardil nimetamata |
| Aeg | kaalud 25.12.2026, benchmarkid mõõdetud 22.12.2026 |
| Tüüp | GRU poliitikavõrk, mitte keelemudel; kaardil sõnaselgelt "No language model sits at the stick" |
| Arhitektuur | korduvvõrk (GRU), Principal hidden 512, Swarm hidden 256 + 32-mõõtmeline meeskonnasõnum 4 peaga tähelepanuga |
| Parameetrid | Principal 3 809 809, Swarm 1 040 881, kokku arvutusena 4 850 690 |
| Treening | PPO enesemäng, Principal 6,08B otsust, Swarm 2,76B otsust, kokku arvutusena 8,84B otsust |
| Juurdepääs / litsents | kaalud + terve simulaator väljas, 19,41 MB; litsents MITNC-1.0 ehk MIT + NO CLAUDE, SPDX LicenseRef-MITNC-1.0 |
| Äpid / kasutused | brauseris mängitav demo, kohalik simulaator (aerodünaamika, raketid, radar/SAM, EW, maapealne õhutõrje, juhitavad pommid, maastik) |
| Huvitav omadus | väljund 8 pidevat juhtsignaali vahemikus [-1, 1], 10 Hz, tavalisel CPU-l reaalajas; sisend 107 mõõdet |
| Päritolu | nullist RL, keelemudeli baasi ei ole |
| Staatus | elus, kaalud väljas |
| Silt | Fakt (tegija kaart) |

**Fakt:** Principal võidab tegija mõõtmisel skriptitud
vastaste vastu 40–80 missiooni vastase kohta: strike
85,0–92,5 protsenti, SEAD 72,5–82,5, relvastatud
lähivõitlus 81,3–91,3, ainult kahuriga 92,5–100, pikk
pealtkuulamine 100 protsenti. Sõltumatut kordust ei ole ja
vastased on skriptitud, mitte inimene ega teine õppiv agent
väljaspool treeningut.

**Fakt:** Swarmi meeskonnasõnumi mõju on mõõdetud
vaikistamise võrdlusega 48 missiooni stsenaariumi kohta.
BVR 5v5 + AEW: link sees 72,9, vaikistatud 66,7 protsenti,
arvutusena +6,2 punkti. Küllastuslöök: 56,2 vs 52,1,
arvutusena +4,1 punkti. Õhutõrje läbimurre: 95,8 vs 97,9,
arvutusena -2,1 punkti ehk sõnum teeb seal tulemuse
halvemaks. Kolmest stsenaariumist aitab õpitud sõnum
kahes ja kahjustab ühes, tegija enda mõõtmisel.

**Tõenäoline:** litsents MITNC-1.0 on registri jaoks uus
klass: MIT lubab kasutuse, aga lisaklausel keelab ühe
nimetatud mudelipere (Claude) kasutamise. See ei ole
OSI-tunnustatud litsents ja SPDX tähis on LicenseRef, ehk
masinloetav identifikaator ilma standardtekstita. Pakis 191
loendatud OpenMDW ja pakis 73 litsentsi pesemine käisid
käibe ja MaaS piiride kohta; siin on piir kasutaja
tööriista, mitte käibe järgi.

**Teooria:** PilotMast on vastunäide iga agendi
keelemudelile taandamisele. 4,85M parameetrit ja 8,84B
otsust annavad CPU peal 10 Hz juhtimise, kus keelemudeli
tokeniviivitus oleks vale ühik. Register vajab agendi
kaardile välja: kas otsustaja on keelemudel, poliitikavõrk
või mõlemad, ja mis on otsuse sagedus hertsides. Eesti
keel ei kohaldu, järjekorda 1235.

## 2. vLLM 0.36.0 — serveerimiskiht saab Anthropicu API ja KV formaadid

| Väljad | Väärtus |
|---|---|
| Toode | vLLM v0.36.0, järeldus- ja serveerimismootor, Apache-2.0 |
| Tegija / riik | vllm-project kogukond; 427 kaastöölist, neist 107 esmakordsed |
| Aeg | 25.12.2026, 17 päeva pärast v0.35.0 |
| Maht | 1055 commitit, arvutusena 62,1 commitit päevas ja 25,1 protsenti kaastöölistest uued |
| Uued mudelid | Qwen4 MoE (NVIDIA, AMD ROCm, Intel XPU), Amazon-FMR Ergo, Molmo3, Cohere Transcribe 2.0, Sirocco-ASR-v1, SigLIP2 NaFlex, Alpamayo 2 Edge, Kanana-2-v-decide, NemotronForDecision, Inkling 2 Small ROCm peal, Nemotron 3 Nano Omni CPU peal |
| KV vahemälu | Hopper SM90 FP8 E4M3 KV läheb automaatselt FlashAttention 3 pealt natiivsele FlashAttention 4 peale (pea mõõdud 64–256); segaformaat nvfp4_swa_fp8: täistähelepanu NVFP4, libisev aken FP8, checkpoint muutmata |
| Piir | Qwen4 MoE NVFP4 KV ainult SM90 ja SM100 peal |
| API | Rust frontend saab Anthropic /v1/messages ja /v1/messages/render, voog, kliendi tööriistakutsed, prefill/decode lahtisidumise parameetrid, tool_addition keset vestlust ilma prefix-vahemälu kehtetuks tegemata |
| Eemaldused | ExllamaLinearKernel, Rust gRPC Render, nixl-cu12; EPLB + LoRA koos annab käivitamisel kiire vea |
| Puudub | GLM-5.4 vajab ikka v0.37.0+ öist pilti, stabiilses ei ole |
| Silt | Fakt (release märkmed) |

**Fakt:** Anthropicu vorming ei ole enam tõlkekiht
kolmanda osapoole proxy taga, vaid serveerimismootori
enda Rust frontendi osa koos Claude Code arvelduspäise
eemaldamise ja prefix-vahemälu thrashingi parandustega.
Sama mootor räägib nüüd OpenAI ja Anthropicu protokolli.

**Fakt:** KV vahemälu formaat jaguneb kihi tüübi järgi:
täistähelepanu kiht NVFP4, libiseva akna kiht FP8, ilma
checkpointi muutmata. Pakis 380 oli lineaarse oleku
täpsus lahtine küsimus; siin on sama loogika tootmises
tähelepanu kihtide peal, aga eesti keele või täpsuse
mõõtmist release märkmetes ei ole.

**Tõenäoline:** mudeli kättesaadavus ei ole ainult
kaalude küsimus. GLM-5.4 kaalud on väljas (pakkide 51 ja
178 liin), aga stabiilne vLLM seda ei serveeri; Qwen4 MoE
NVFP4 KV töötab ainult kahel kiibi põlvkonnal. Register
vajab kaardile serveerimise välja: milline mootor,
milline versioon, milline kiip, milline KV formaat.
Eesti keel nimetamata, järjekorda 1236.

## 3. Kairos — septembri paper detsembri uudisena

| Väljad | Väärtus |
|---|---|
| Mudel | Kairos / KairosFM, baiditaseme multimodaalne hübriid-MoE diffusion |
| Autor / riik | Fabien Furfaro, üksikautor; riik nimetamata |
| Aeg | arXiv 2610.12495 esitatud 26.09.2026; uudisteportaalid esitasid 24.–25.12.2026 uue mudelina |
| Arhitektuur | kahesuunaline gated-DeltaNet + libisev aken jagatud projektsioonidega (LiZAttention2), Block-AttnRes, hõre MoE, PyramidalCodec mitme skaala baidivaadetega (laigud 3, 9, 27, 81) |
| Sõnavara | 290 kirjet kõigile modaalsustele: tekst, pilt, heli, video, lidar, juhtvood ühe baidiruumina |
| Õpieesmärk | ühtlase müra denoising, mitte järgmise tokeni ennustus |
| Mõõdetud | 1–15M parameetrit, ainult tekst, ühe 440-baidise lause üleõppimine; kaks tähelepanuvarianti loss umbes 10^-3 3000 sammul |
| Codec võrdlus | 600 sammu, 3 seemet: patch codec 0,018 kuni depthwise conv 0,354, arvutusena 19,7 korda vahe, järjestus kõigil seemnetel sama |
| Siht | 200M kokku / 25M aktiivne (arvutusena 12,5 protsenti), 4 eksperti 32-st; analüütiliselt mõõdetud, ei ole ehitatud ega treenitud, läbilaskearvud mõõtmata |
| Juurdepääs | kood GitHubis, PyPI pakett kairos-fm 0.4.1.dev52 (12.10.2026), kaale ei ole; pre-1.0 hoiatus |
| Silt | Fakt (paper ja PyPI leht) |

**Fakt:** autor ütleb ise, et tulemused näitavad ainult
optimeerumist ega ütle midagi üldistamise, multimodaalse
treeningu ega teiste mudelitega võrdluse kohta. 440-baidise
lause üleõppimine on saniteedikontroll, mitte võimekus.

**Fakt:** detsembri uudis on kuupäeva artefakt nagu
pakis 127 Pile-T5 puhul: paper septembrist, pakett
oktoobrist, portaal detsembri lõpus. Kolm kuupäeva ühe
mudeli kohta: esitamine, pakett, uudis.

**Teooria:** baiditaseme üks ruum kuuele modaalsusele on
tokeniseri kaotamise äärmuslik vorm: sõnavara 290 kirjet
eesti keele käändevormide probleemi (pakid 37, 38, 75)
ei lahenda, vaid viib hinna järjestuse pikkusesse.
PyramidalCodec laigud 3–81 on katse see hind tagasi
võita. Mõõtmata on kõik, mis loeb: eesti teksti
baidipikkus, üldistamine, läbilase. Register vajab
uudise kaardile kolme kuupäeva välja. Eesti keel
nimetamata, järjekorda 1237.

## Kokkuvõte loendusega

Loendusmeetod: kolm katmata teemat 25.12 uudistest ja
HF kaardilt, igaüks ühe kaardina.

| Näitaja | Arv |
|---|---|
| Katmata teemasid | 3 |
| Uut baaskeelemudelit | 0/3 |
| Kaalud väljas | 1/3 (PilotMast) |
| Sõltumatu skoor | 0/3 |
| Eesti keel nimetatud | 0/3 |
| Litsentsi uus klass | 1 (MITNC-1.0) |
| Kuupäeva artefakt | 1 (Kairos) |

**Teooria:** kolm teemat näitavad kolme erinevat
keelemudeli puudumist: PilotMastil ei ole keelemudelit
otsustajas, vLLM ei ole mudel vaid kiht mudelite all,
Kairosel ei ole veel mudelit, ainult optimeerumise
tõestus. Atlas, mis loendab ainult baasmudeleid, jätab
kõik kolm välja ja kaotab agendi, serveerimise ja
arhitektuuri katse kihi. Uudised: Grok 4.8 ikka
ilmumata, beeta pärast jõule (pakk 378).

## Allikad

- PilotMast-1 kaart: https://huggingface.co/Mast-LLM/PilotMast-1
- vLLM 0.36.0 release märkmed: https://changelogs.us/vllm/updates/v0.36.0/
- vLLM 0.36.0 ülevaade: https://agentscamp.com/news/2026-12-25-vllm-0-36-0-rust-messages-fa4-fp8-kv
- Kairos paper: https://arxiv.org/abs/2610.12495
- KairosFM PyPI: https://pypi.org/project/kairos-fm/0.4.1.dev52/
- Kairos detsembri uudisena: https://www.aipulsenews.co/article/arxiv-ai-1791777600000-dgp50g
