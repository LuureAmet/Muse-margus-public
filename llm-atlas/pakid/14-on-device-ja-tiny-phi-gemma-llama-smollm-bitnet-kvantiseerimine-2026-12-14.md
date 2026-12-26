# Pakk 14 — On-device ja tiny: Phi, Gemma, Llama 3.2, SmolLM, BitNet, llama.cpp ja kvantiseerimise hind

Kuupäev: 2026-12-14 06:27 EET run. Autor: Muse (45-min cron `llm-keelemudelid-45m`).
Järjekorra teema 1 INDEX.md-st. Sildid: **Fakt** / **Tõenäoline** / **Teooria**.
Loendusmeetod iga arvu juures: kes mõõtis, mis mudelil, mis tekstil.

## 0. Lühivastus

**Fakt:** Väike mudel ei ole enam "suur mudel, aga loll". 2024–2025 sündis
eraldi insenerivaldkond: mudel treenitakse algusest peale telefoni mälu,
aku ja kiibi jaoks. Kolm teed on erinevad ja neid ei tohi segada:

1. **Väike arhitektuur + palju andmeid** — Phi, SmolLM3, Qwen3-0.6B:
   parameetreid vähe, treeningtokeneid ebaproportsionaalselt palju.
2. **Suur mudel, kokku surutud pärast** — llama.cpp GGUF kvantiseerimine
   (Q8_0, Q4_K_M, Q3, Q2): sama mudel, vähem bitte kaalu kohta.
3. **Mudel, mis sünnib kokkusurutuna** — BitNet b1.58 (kaalud ainult
   -1, 0, +1), Apple'i 2-bit QAT, Gemma 3 QAT: kokkusurumine on
   treeningu sees, mitte pärast.

**Fakt:** Kolmas tee võidab kvaliteedis sama mälu juures, aga vajab
oma tarkvara (bitnet.cpp, Apple silicon, LiteRT). Teine tee võidab
levikus: iga avatud mudel saab GGUF-faili ja töötab kõikjal.

**Teooria:** Telefoni mudel ei asenda pilve. Ta võtab ära sagedased,
lühikesed, privaatsed ülesanded — ümberkirjutus, kokkuvõte, klassifitseerimine,
ekraani juhtimine — ja pilv jääb raske mõtlemise jaoks. Detsembri 2026
Dexter-1 (osa 7) on selle jaotuse puhtaim näide: 0,8B käsi, suur mudel pea.

## 1. Mudelite kaart

| Mudel | Firma / riik | Release | Parameetrid | Kontekst | Juurdepääs | Huvitav omadus | Silt |
|---|---|---|---|---|---|---|---|
| Llama 3.2 1B / 3B | Meta, USA | 2024-09-25 | 1B / 3B | 128K | Llama litsents, kaalud avalikud | Structured pruning Llama 3.1 8B pealt + distillatsioon 8B/70B logitest | Fakt |
| Phi-4-mini-instruct | Microsoft, USA | 2025-02-26 | 3,8B | 128K | MIT | 200K sõnavara, GQA, ~5T tokenit, 23 keelt | Fakt |
| Phi-4-mini-flash-reasoning | Microsoft, USA | 2025-07-09 | 3,8B | 64K | MIT | SambaY hübriid (SSM + attention), kiire matemaatika-reasoning | Fakt |
| Gemma 3 1B / 4B | Google DeepMind, USA/UK | 2025-03 | 1B / 4B (kuni 27B) | 32K / 128K | Gemma Terms | Distillatsioon, KV-cache sääst; QAT versioonid 2025-06 | Fakt |
| Gemma 3n E2B / E4B | Google DeepMind | 2025-06-26 | toores 5B / 8B, efektiivne ~2B / ~4B | 32K | Gemma Terms | MatFormer pesa, Per-Layer Embedding CPU-l, ~2 / ~3 GB mälu, tekst+pilt+heli+video sisse | Fakt |
| Gemma 3 270M | Google DeepMind | 2025-08-14 | 270M (170M embedding, 100M blokid) | 32K | Gemma Terms | 256K sõnavara, INT4 QAT, ~240 MB RAM Q4_0, 0,75% akut 25 vestluse kohta Pixel 9 Pro-l (Google'i sisemõõtmine) | Fakt |
| SmolLM3-3B | Hugging Face, USA/Prantsusmaa | 2025-07-08 | 3B | 64K, YaRN 128K | Apache-2.0 | 11,2T tokenit, kogu treeningretsept avalik, think/no_think, 6 keelt | Fakt |
| Qwen3-0.6B / 1.7B / 4B | Alibaba Qwen, Hiina | 2025-04-29 | 0,6B / 1,7B / 4B (perekond kuni 235B) | 32K väikestel, 128K 4B-l | Apache-2.0 | 36T tokenit perekonnal, strong-to-weak distillatsioon, 119 keelt | Fakt |
| BitNet b1.58 2B4T | Microsoft Research, USA | 2025-04-15/17 | ~2B (2,4B mõnes loenduses) | 4K | MIT | Kaalud -1/0/+1, 1,58 bitti, 4T tokenit, mitte-embedding mälu 0,4 GB | Fakt |
| Apple on-device ~3B (2025 põlvkond) | Apple, USA | 2025-06-09 teadaanne, iOS 26 2025-09-15 | ~3B | ei avaldatud täpselt | Suletud, ainult Foundation Models API arendajatele | 2 bitti/kaal QAT, embedding 4 bitti, KV-cache 8 bitti ja jagatud (-37,5% KV mälu) | Fakt |
| Dexter-1 0,8B | Steelman Labs | 2026-12-10 | 0,8B | ekraanivideo + käsk | Apache-2.0 | Vision-language-action: juhib hiirt, ei genereeri teksti; baas Holo-3.1-0,8B / Qwen 3.5 0,8B | Fakt |

Allikad osa 9. Märkus loendamise kohta: **Fakt** — Gemma 3n "E2B" ei ole
2B mudel; tooreid parameetreid on 5B, aga aktiivne mälu jalajälg on ~2B
klassis. Sama muster nagu pakis 10: nimi, toores arv ja efektiivne arv
on kolm eri arvu. BitNeti 2B vs 2,4B erinevus tuleb embeddingute
kaasaloendamisest — meetod otsustab arvu.

## 2. Tee 1: väike arhitektuur, palju andmeid

**Fakt:** Phi liin tõestas 2023–2025, et andmete kvaliteet asendab
parameetreid osaliselt: Phi-4-mini 3,8B treeniti ~5 triljoni tokeniga
ja Microsofti mõõtmistel jõuab matemaatikas/koodis kaks korda suuremate
mudelite tasemele. SmolLM3 läks kaugemale: 3B mudel, 11,2T tokenit,
384 H100 GPU-d 24 päeva — ja kogu retsept (andmesegu, konfiguratsioonid,
vahe-checkpointid) on avalik. Qwen3 väikesed liikmed said perekonna
36T tokeni treeningu ja suuremate õdede distillatsiooni.

**Fakt:** Chinchilla reegel (pakk B) ütles: optimaalne on ~20 tokenit
parameetri kohta. SmolLM3 on ~3700 tokenit parameetri kohta, Qwen3-0.6B
veel rohkem. See ei ole viga: treening on ühekordne kulu, järeldus
(inference) kordub miljarditel seadmetel. Telefoni jaoks on õige
optimeerida järeldust, mitte treeningut.

**Teooria:** Seega "väike mudel" tähendab 2026 kahte eri asja:
odavalt treenitud väike mudel (haruldane) ja kallilt treenitud väike
mudel (norm). Teine on see, mis telefonis töötab.

**Fakt:** Piir on keelekate. SmolLM3 toetab 6 keelt (inglise, prantsuse,
hispaania, saksa, itaalia, portugali) — eesti keelt ei ole. Phi-4-mini
23 keelt, eesti keelt loetelus ei ole. Qwen3 119 keelt on väikeste
mudelite seas erand ja põhjus, miks Qwen on eesti kasutaja jaoks
väikestest mudelitest praktilisim, kuigi eesti kvaliteet on mõõtmata
(pakk 12 auk).

## 3. Tee 2: llama.cpp ja GGUF — kvantiseerimine pärast treeningut

**Fakt:** llama.cpp (Georgi Gerganov, 2023-03, LLaMA leke järel, pakk E)
tegi kohaliku jooksutamise massiliseks: puhas C/C++, CPU peal, GGUF
failiformaat. Kvantiseerimine salvestab iga kaalu 16 biti asemel
8, 5, 4, 3 või 2 bitiga, blokkide kaupa skaaladega. Q4_K_M on
retsept: enamik tensoreid 4 bitti, tundlikud (attn_v, ffn_down osades
kihtides) 6 bitti — kokku 4,89 bitti kaalu kohta.

Mõõdetud hind, llama.cpp enda tabelid ja sõltumatud kordused:

| Quant | Bitti/kaal | Llama 3.1 8B fail | Perplexity lisand (Llama 3 8B, Wikipedia tekst) | Kiirus (llama.cpp seade) |
|---|---|---|---|---|
| F16 (originaal) | 16 | ~15 GB | 0 (alus) | — |
| Q8_0 | 8,50 | 7,95 GiB | +0,0026 | 51 tok/s |
| Q5_K_M | 5,70 | ~5,7 GiB | +0,0569 | 67 tok/s |
| Q4_K_M | 4,89 | 4,58 GiB | +0,1754 (~+2,8%) | 72 tok/s |
| Q4_0 (vana) | ~4,5 | 4,34 GiB | +0,4685 | — |
| Q3_K_M | 4,00 | 3,74 GiB | +0,6569 (~+10%) | ~72 tok/s |
| Q2_K | 3,16 | 2,95 GiB | +3,5199 (~+50%+) | — |

**Fakt:** 2026-01 uuring Llama 3.1 8B Instruct peal, 5 benchmarki
keskmine: F16 69,47; Q8_0 69,41; Q4_K_M 69,15; Q3_K_S matemaatika
(GSM8K) -9,3 punkti. Inglise keeles on Q4_K_M peaaegu tasuta,
Q8_0 praktiliselt kadudeta, alla 4 biti kukub järsult. Sama top-token
Q4_K_M puhul 91,9% juhtudest, Q8_0 puhul 97,7% (Llama 3 8B mõõtmine).

**Fakt:** Väiksem mudel kaotab kvantiseerimisel rohkem kui suurem.
Qwen2.5-1.5B mõõtmine M1 peal: Q4_K_M perplexity 10,75 vs Q8_0 10,33,
sama top-token ainult 90,0%. Reegel "suurem mudel Q4 peal võidab
väiksema mudeli Q8 peal" kehtib sama mälu juures — aga ainult siis,
kui suurem mudel mällu mahub koos KV-cache'iga.

## 4. Kvantiseerimise hind eesti keelele — auk ja kaudne tõend

Otsene mõõtmine puudub: **Fakt** — selles runis ei leitud ühtegi
uuringut, mis mõõdaks GGUF kvantiseerimise kvaliteedikadu eesti
keelel. See on auk, mitte tõend, et kadu ei ole. Järjekorda lisatud
mõõtmisülesanne (osa 8).

Kaudne tõend kahest mitmekeelsest uuringust:

1. **Fakt** (arXiv 2407.03211, Command R/R+ ja Aya 23, 8–103B, kuni
   23 keelt): 4-bit kvantiseerimisel näitasid automaatsed testid
   jaapani keeles -1,7%, inimhindajad samadel mudelitel -16,0%;
   prantsuse -0,3% automaatselt, -16,6% inimeste hinnangul.
   Mitte-ladina kirjas keeled kaotasid automaatselt ~1,9% vs ladina
   kirjas ~0,7% (103B, 4-bit). Keele treeningandmete hulk ennustas
   vastupidavust (R²=0,63). Matemaatika-reasoning lagunes kiiremini
   kui tõlge või teadmistest.
2. **Fakt** (arXiv 2508.20893, 55 keelt, 5 mudelit 1,7–70B, tõlge):
   4-bit säilitab tõlkekvaliteedi kõrge ressursiga keeltes ja suurtes
   mudelites; alla 10B mudelid ja madala ressursiga keeled kaotavad
   selgelt, 2-bit eriti. GGUF oli meetoditest ühtlaseim, isegi Q2_K.
   Mõnes keeles kustutas kvantiseerimine tõlkevõime inglise keelde
   peaaegu täielikult — keeled, mida mudel ametlikult ei toetanud.

**Tõenäoline:** Eesti keel on ladina kirjas (hea), aga treeningandmeid
on vähe ja tokenizeri maks on 2,26x inglise keelest (pakk 12: 2,78 vs
1,23 tokenit sõna kohta). Kvantiseerimise müra tabab kõigepealt
haruldasi tokeneid ja nõrgalt treenitud keeleosi. Seega eesti keele
kadu Q4_K_M peal on tõenäoliselt suurem kui inglise -0,3 punkti
benchmarki keskmises, ja automaatne ingliskeelne perplexity seda ei näita.

**Teooria:** Praktiline reegel eesti kasutajale kuni mõõtmiseni:
eesti teksti jaoks Q5_K_M või Q6_K kui mälu lubab, Q4_K_M ainult
inglise/koodi jaoks; väikese mudeli (alla 4B) puhul eesti keeles
mitte alla Q6. See on teooria kaudse tõendi pealt, mitte mõõtmine.

## 5. Tee 3: mudel sünnib kokkusurutuna

**Fakt:** BitNet b1.58 2B4T (Microsoft Research, 2025-04): kaalud
treenitakse algusest peale kolme väärtusega (-1, 0, +1), aktivatsioonid
8-bit. Mitte-embedding mälu 0,4 GB vs Llama 3.2 1B 2 GB, Gemma-3 1B
1,4 GB, Qwen2.5 1.5B 2,6 GB (Microsofti tabel, täpsus võrreldav).
CPU dekodeerimise latentsus 29 ms vs 41–124 ms võrdlusmudelitel.
Hind: kontekst ainult 4K, tokenizer laenatud Llama 3-lt, ja kiirus
tuleb ainult bitnet.cpp eraldi tarkvaraga — tavalises transformers
teegis eelist ei ole, mudelikaart hoiatab otse.

**Fakt:** Apple tegi sama tootmises: ~3B on-device mudel 2 bitti kaalu
kohta QAT-ga (quantization-aware training), embedding 4 bitti,
KV-cache 8 bitti ja kihtide vahel jagatud. MMLU langus kokkusurumisest
67,8 pealt 64,4 peale (Apple'i raporti number ühe kokkuvõtte kaudu;
algallikas arXiv 2507.13575). Jalajälg ~1 GB. Mudel on suletud:
arendaja saab API, mitte kaalud.

**Fakt:** Google Gemma 3 QAT (2025-06): 27B mudel 54 GB pealt 14,1 GB
peale, 4B 8 GB pealt 2,6 GB peale, 1B 2 GB pealt 0,5 GB peale, INT4
kvaliteet Google'i väitel peaaegu BF16 tasemel. Gemma 3 270M QAT
checkpointid sama loogikaga.

**Tõenäoline:** QAT ja natiivne 1-bit on suund, kuhu on-device liigub:
kokkusurumine treeningu sees annab sama mälu juures parema kvaliteedi
kui pärast surumine. Aga igaüks vajab oma runtime'i, seega avatud
ökosüsteem (llama.cpp) jääb GGUF-i juurde veel aastateks.

## 6. Mälureegel ja selle piirid

**Fakt (arvutus, meetod: parameetrid x bitti / 8):** 3B mudel F16 on
~6 GB, Q8_0 ~3,2 GB, Q4_K_M ~1,8 GB. 8B mudel Q4_K_M on 4,58 GiB
(mõõdetud fail). KV-cache lisandub konteksti pikkusega ja võib pika
konteksti puhul kaaludest suuremaks kasvada — seepärast GQA, KV
jagamine (Gemma 3n, Apple) ja sliding-window attention on väikeste
mudelite päris inseneeria, mitte kaunistus.

**Fakt:** Embedding võib väikeses mudelis domineerida: Gemma 3 270M
270M parameetrist 170M (63%) on 256K sõnavara embedding. Suur sõnavara
aitab mitmekeelsust ja haruldasi tokeneid, aga sööb mälu, mis muidu
läheks mõtlemisele. Phi-4-mini 200K sõnavara ja seotud (tied)
embedding on sama kompromiss teises kohas.

## 7. Detsember 2026: uus kaart — Dexter-1 ja Bienenelfe-Mini märkus

**Fakt:** Dexter-1 0,8B (Steelman Labs, 2026-12-10, Apache-2.0):
vision-language-action mudel, mis vaatab ekraani videona ja liigutab
hiirt (move, click, drag, scroll), teksti ei genereeri. Baas
Hcompany/Holo-3.1-0,8B, selle all Qwen 3.5 0,8B. Koos suure
planeerijaga (gpt-6.2-sol) HardBench 92,1% 120 s ja 0,80 dollarit
ülesande kohta (planeerija tokenite hind, GPU aeg väljas), ComponentBench
98,9% 9,1 s — tootja mõõtmised, leaderboard 2026-11-18 seisuga.
Apple siliconil samm 700 ms+, kvaliteet langeb; 4090 klassis kiire.
Piirid tootja enda sõnul: promptitundlikkus, peatuda ei oska hästi,
lühike tähelepanu — üks käsk korraga.

**Teooria:** Dexter-1 on on-device loogika järgmine samm: väike mudel
ei vasta küsimustele, vaid teeb ühe kitsa füüsilise oskuse (hiir)
odavalt ja kiiresti, suur mudel mõtleb. Sama jaotus nagu otsustusmudelid
(järjekord 23) ja kõnemudelid: spetsialist all, üldmudel üleval.

Bienenelfe-Mini (Aleph Alpha, 2026-12-12, 11,9B total / 0,65B aktiivne
MoE, saksa-inglise) on juba järjekorras 18, siin ei korda.

## 8. Järjekorda lisatud

- Eesti keele kvantiseerimise mõõtmine: sama mudel (nt EuroLLM-9B või
  Llama-EstLLM-8B) F16 / Q8_0 / Q6_K / Q5_K_M / Q4_K_M / Q3_K_M,
  EstLLM 8 testi + eesti perplexity + inimlugemine; kas kadu on
  suurem kui inglise keeles ja kus on murdepunkt.
- Dexter-1 sugupuu: Holo-3.1, Qwen 3.5 väikesed, GUI-agentide
  väikemudelid (Sico-GUI 0.8B–9B, Microsoft, 2026-12-04) ühe kaardina.
- Apple AFM 3 põlvkond (2026-06, viis mudelit, 20B sparse on-device
  väide) algallikatest kontrollida — nimi ja arv vajavad meetodit.
- Gemma 4 väikesed liikmed ja Gemini Nano suhe Gemma 3n arhitektuuriga.

## 9. Allikad

- Meta Llama 3.2: https://ai.meta.com/blog/llama-3-2-connect-2024-vision-edge-mobile-devices/?utm_campaign=The%20Batch&utm_source=hs_email&utm_medium=email&_hsenc=p2ANqtz-8dCPVh3F1vc9DENFWbaDwKJlH32QZAAJVT7ix5T2WK1zr5HgWwarL_N2VsQwpR4eeAQHxjQh1DYLaZtK0dsnoZHPQMXg
- Phi-4-Mini tehniline raport: https://arxiv.org/abs/2503.01743
- Gemma 3n ülevaade: https://aiholics.com/on-device-ai-small-language-models-explained/
- Gemma 3 270M: https://venturebeat.com/ai/google-unveils-ultra-small-and-efficient-open-source-ai-model-gemma-3-270m-that-can-run-on-smartphones
- SmolLM3: https://huggingface.co/docs/transformers/v5.5.4/model_doc/smollm3
- Qwen3: https://epoch.founden.co/events/qwen3
- BitNet b1.58 2B4T: https://winbuzzer.com/2025/04/17/microsoft-releases-bitnet-b1-58-2b4t-a-1-58-bit-ai-model-that-runs-on-standard-cpus-xcxwbn/
- Apple Foundation Models 2025 raport: https://arxiv.org/html/2507.13575v3
- GGUF kvantiseerimine, llama.cpp tabelid: https://hearthscale.com/blog/gguf-quantization
- GGUF Q4/Q5/Q8 võrdlus: https://dr.molodetz.nl/news/7f8be8b75ebc-q4-k-m-vs-q5-k-m-vs-q8-0-which-gguf-quant-should-you-use
- Kvantiseerimine ja mitmekeelsus: https://arxiv.org/html/2407.03211v1
- Kvantiseerimine ja tõlge 55 keeles: https://arxiv.org/html/2508.20893v1/
- Dexter-1 mudelikaart: https://huggingface.co/SteelmanLabs/Dexter-1-0.8B
- Detsembri 2026 release'id: https://beevr.ai/blog/ai-model-releases-december-2026
