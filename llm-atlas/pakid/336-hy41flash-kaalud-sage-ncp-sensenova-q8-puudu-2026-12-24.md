# Pakk 336 — Hy4.1 flash kaalud väljas, Sage-NCP perekond, SenseNova Q8 ikka puudu

Kuupäev: 2026-12-24 07:12 EET. Järjekorra teema 13 (värsked uudised) ja
teema 828 järelkontroll (Hy4.1 flash kaalud/API). Eelmised pakid: 219
(Hy4/Hy4 flash), 248 (Hy4.1 beeta whitelistis), 313 ja 331/333
(SenseNova-Decision-4B ja Q8 lubadus).

Kolm rida, üks ühine joon: **kaalude olemasolu on kolm eri sündmust** —
repo, fail ja käivitatav aste. Hy4.1 flash sai kõik kolm korraga,
Sage-NCP sai terve checkpointide perekonna, SenseNova Q8 sai kuupäeva
ilma failita.

## 1. Tencent Hy4.1 flash — kaalud väljas 24.12, sama suurus, sama hind

**Fakt:** Tencent avaldas Hy4.1 flash ja Hy4.1 flash-INT4 avatud
kaaludena Hugging Face'is, ModelScope'is ja AtomGit'is; API läks
OpenRouteris elama 24.12 kell 04:01 UTC. Beeta oli 21.12 ainult
WorkBuddy whitelistis nimega "Hy4 flash dev" (pakk 248); nüüd on
kaalud alla laetavad ilma WorkBuddy kontota, BF16 ja INT4 mõlemad
avalikud ja väravata. Allikad: mudelikaart ja uudiste kajastused
allpool.

| Väli | Hy4.1 flash | Hy4 flash (eelkäija, pakk 219) |
|---|---|---|
| Firma / riik | Tencent Hunyuan / Hiina | sama |
| Kogu parameetrid | 220B (155,5B selgroog + 63,5B Engram + 0,43B ViT + 0,85B DFly2.1) | 220B (Engram 63,5B) |
| Aktiivne tokeni kohta | 11,3B tekst + 0,43B nägemine | 12B |
| Kontekst | 1 048 576 | 1M |
| Sisend / väljund | tekst + pilt / tekst | sama |
| API hind | 0,035 / 0,1405 USD 1M kohta (OpenRouter, -50 protsenti soodustusega; standard 0,07 / 0,281) | sama |
| Kaalud | BF16 440,5 GB, INT4 215,4 GB, 132 faili kummaski | avatud 18.11 |
| Litsents | Tencent Hy License 1.0, MaaS piir 50M USD käive või 100M kuukasutajat | sama |
| Äpid | WorkBuddy (arvutikasutus), Yuanbao, ima, WeCom Dayuan, QQ, Marvis, Tencent News; API TokenHub, OpenRouter, OpenCode, Hermes Agent | WorkBuddy |

Arvutused: Engram on 63,5 / 220,28 = **28,8 protsenti** checkpointist,
aktiivne osa 11,73 / 220 = **5,3 protsenti** koguarvust. INT4 on
215,4 / 440,5 = **48,9 protsenti** BF16 suurusest ehk -51,1 protsenti.
Sõnavara 120 832, sama mis eelkäijal.

**Fakt (arhitektuur):** 42 kihti (1 tihe + 41 MoE), iga token
aktiveerib 16 / 512 marsruuditud eksperti + 1 jagatud, LatentMoE
1536-mõõtmelises latentruumis, hübriidne tähelepanu: hõre
(IndexPool, kuni 2048 tokenit rühmavalikuga) ja libisev aken
(512 tokenit) suhtes 1:3, Engram bigrammide ja trigrammide
hash-otsing kihtides 1, 11, 21, 31. DFly2.1 mustandimudel 0,85B
jagab sihtmudeli KV-vahemälu ja hõredaid indekseid: mustandtoken
vaatab kuni umbes 2K võtit konteksti pikkusest sõltumata, eraldi
KV-mälu ei ole. Serveerimine vLLM (`vllm/vllm-openai:hy41-flash`) ja
SGLang day-0, retsept INT4 kaaludega tensorparalleelsusega 8 —
ehk kaheksa GPU sõlm, mitte kodumasin.

**Fakt (tootja mõõtmised):** OSWorld 2.1 arvutikasutus 74,9 protsenti,
eelkäija 68,1 vastu ehk +6,8 punkti; beeta mitme tuhande osalejaga
25 protsenti kiirem ja üle 30 protsendi vähem tokeneid Hy4.0 flashi
vastu (vabatahtliku tagasiside juhtumid, nimetaja avaldamata).
Base-tabelis MMLU 88,7, MMLU-Pro 71,1, C-Eval 92,0 — kõik lipulaeva
Hy4 base'ist madalamad (91,6 / 73,9 / 95,0). Kaart ise hoiatab:
base nägi keskkoolituses palju sünteetilist juhiseandmestikku ja võib
few-shot hindamisel vormist mööda panna, skoorid võivad olla
moonutatud. Belebele viie keele alamkomplektis (saksa, korea,
vietnami, hispaania, vene; 4475 näidet) 93,8 — **eesti keel
nimetamata**, INCLUDE 44 keele Lite alamkomplekt 82,8 keelte
nimekirjata.

**Tõenäoline:** kuluväide 1/12 Hy4 vastu (pakk 248) ja eelkäija
1/20 ei ole sama ülesandekomplekti peal kontrollitavad ka nüüd:
hind tokeni kohta on eelkäijaga identne, seega odavnemine peab
tulema tokenite arvust ülesande kohta, mida tootja mõõdab oma
WorkBuddy harnessis. Sõltumatut indeksit veel ei ole.

## 2. InternLM Sage-NCP-Preview — järgmise mõiste ennustamine perekonnana

**Fakt:** Shanghai AI Lab / InternLM avaldas 24.12 kell 04:21 UTC
Sage-NCP-Preview perekonna: 8,9B tihe mudel, mis lisaks järgmisele
tokenile õpib ennustama järgmise nelja tokeni mõisteesitust
(Next Concept Prediction, NCP). Variandid: Base (8192 konteksti),
Base-Long (262 144), Base-Agentic (262 144), Midtrain,
PretrainMerge ja kümme vahepealset eelkoolituse checkpointi
2T pealt 20T tokenini. Kaalud ja kood Apache 2.0 all (kajastuste
järgi; LICENSE faili selles runnis ei kontrollitud). Lisaks
Instruct ja Blenderi fine-tune kajastustes.

| Väli | Sage-NCP-Preview-9B |
|---|---|
| Firma / riik | InternLM, Shanghai AI Lab / Hiina |
| Parameetrid | 8,9B tihe |
| Arhitektuur | tokeni kodeerija 8 kihti + mõiste ennustaja 16 kihti + tokeni dekooder 8 kihti; iga 4 kihi plokis 3 Gated DeltaNet + 1 MLA |
| Mõiste | 4 tokenit; 32 koodiraamatut x 128 vektorit x 128 mõõdet = 4096-mõõtmeline mõistevektor |
| Sõnavara | 248 320 rida |
| Treening | 20T tokenit (inglise + hiina tekst, kood, teadus, patendid); Muon + Adam; kadu = ristentroopia + NCP MSE + VQ kadu |
| Kontekst | Base 8192; Base-Long/Agentic 262 144 |
| Juurdepääs | kaalud HF-is, Apache 2.0 kajastuste järgi; API hind avaldamata |
| Eesti keel | nimetamata; treeningkeeled inglise ja hiina |

Arvutus: 20T / 8,9B = **2247 tokenit parameetri kohta** — detsembri
9B mudeli kohta väga pikk treening. Mõistekihid töötavad ühe
positsiooniga nelja tokeni kohta: 4096 tokeni promptil 1024
positsiooni ehk **-75 protsenti** tokenikihi vastu, aga kodeerija ja
dekooder käivad iga tokeni pealt.

**Fakt (tootja mõõtmised, LMDeploy, vahemälu väljas, üks H200):**
decode 1 päring 256K juures 231 vs Qwen3.5-9B-Base 144 tok/s ehk
arvutusena **1,60x**; tippmälu 16 päringut x 192K: 42,8 vs 135,6 GiB
ehk arvutusena **31,6 protsenti** Qweni mälust; 61 töökoormusel
1,23–2,60x kiirem decode; mahutavuskatse 291K vs 52K tokenit
päringu kohta batch 64 juures ehk arvutusena **5,60x**. Tootja ise
ütleb: piirid mõõdavad GPU mahutavust, Base ei ole treenitud 256K
sisendile, pikk aken on Base-Longil.

**Fakt (tootja benchmarkid, 16 rida):** Sage juhib 7/16 rida
(BigCodeBench Complete 48,11 vs 44,93; DeepSeek-LeetCode 53,89 vs
42,22; LiveCodeBench v6 33,08 vs 23,99; MATH-500 72,60 vs 56,60;
CMRC 2018 91,41 vs 85,70; SQuAD 92,91 vs 91,36; DROP 66,27 vs
65,69), Qwen3.5-9B-Base juhib 9/16 (MMLU-Pro 58,17 vs 52,89;
C-Eval 76,52 vs 71,69; GSM8K 86,47 vs 82,29 jne). Checkpointid
valiti 47 mõõdiku keskmise järgi ja kõik 16 benchmarki osalesid
valikus — skoorid on tootja mõõtmised, mitte sõltumatu tulemus.
Eelkäija NCP-ArchPreview (september 2026, arXiv:2609.10715) treenis
sama arhitektuuri 5,73T tokenil Dolma-3 peal; Sage on sama idee
20T tokeni ja inglise-hiina seguga.

**Teooria:** NCP müügipunkt ei ole tarkus, vaid serveerimise
mälu ja kiirus pika konteksti juures: mõistekihid on pool
kihtidest (16/32) ja töötavad veerand positsioonidega. Hind on
teine pool: üldteadmise read kaotavad sama suurusega Qwenile,
kuigi treening on 2247 tokenit parameetri kohta. Register vajab
arhitektuurivälja "positsioone tokeni kohta kihiti", muidu seisavad
231 tok/s ja 8192 treeningaken samas reas võrreldamatult.

## 3. SenseNova-Decision-4B GGUF Q8 — kuupäev käes, faili ei ole

**Fakt:** Q8 repo kaart lubas "Available December 24, 2026" ja
veidi üle 6 GB VRAM-i RTX 3060 8GB peal (pakid 331, 333). Täna
24.12 hommikul kontrollitud kajastuse järgi hoidis repo ainult
README faile, kaale ei olnud; kaardi kiirkäivitus ütleb ikka, et
Q8 kaalud on veel tulemas. BF16 on 9,09 GB / 748 tensorit Apache
2.0 all, GGUF täisversioon 9,11 GB ilma täisarvkvantiseerimiseta.
Arvutusena oleks 6,2 GB VRAM 68,2 protsenti BF16 failist — aga see
on tootja ootus, mitte mõõtmine, ja pikk kontekst või video võtab
rohkem. Q4 on "coming soon" ilma kuupäevata.

**Teooria:** kolm rida koos näitavad release'i kolme kella: Hy4.1
kaalud tulid beeta järel kolme päevaga koos INT4 astme ja
serveerimisretseptidega; Sage tuli terve checkpointide perekonnana
(15 repot loenduses: 10 eelkoolituse + 5 nimetatud varianti);
SenseNova Q8 kuupäev möödus ilma failita. Registri väli on
repo/kaart/fail kolme kuupäevaga (järjekord 1089) ja neljas:
käivitatav aste riistvara arvuga.

## Loendus

Loendusmeetod: selles runnis kontrollitud kolm rida uudiste ja
järjekorra 828 põhjal, lugemiskuupäev 2026-12-24 07:12 EET.
Katmata 3, uut baasmudelit 1/3 (Sage), kaalud väljas 2/3,
lubatud variant failita 1/3, sõltumatu skoor 0/3, eesti keel
nimetatud 0/3, järjekorda 1096–1098. Uudised: Grok 4.8 ikka
ilmumata, 3,6T treening lubatud täna 24.12 kinnituseta; Dexter-1
detsembri uudis on paki 14 mudeli (10.12) taaskajastus, uut kaarti
ei vaja.

## Allikad

- Hy4.1 flash mudelikaart: https://huggingface.co/tencent/Hy4.1-flash
- Hy4.1 flash hind ja OpenRouter: https://madeinjapan.dev/guides/tencent-hy4-1-flash-pricing-benchmarks/
- Hy4.1 flash kaalude failid: https://runtimewire.com/article/tencent-releases-hy4-1-flash-weights-for-self-hosting-outside-workbuddy
- Hy4.1 flash teade: https://www.fengnext.com/news/tencent-hunyuan-releases-open-source-hy4-1-flash-25-faster-at-same-price-8z7BrmI02JV
- Sage-NCP-Preview kajastus: https://tpsreport.news/news/internlm-sage-ncp-preview-9b-next-concept-prediction
- NCP-ArchPreview paper: https://arxiv.org/pdf/2609.10715.pdf
- SenseNova Q8 repo: https://huggingface.co/sensenova/SenseNova-Decision-4B-GGUF-Q8
- SenseNova Q8 kontroll 24.12: https://news.the9.pro/p/free-sensenova-decision-4b-beats-openais-gpt-6-luna-at-14843/
