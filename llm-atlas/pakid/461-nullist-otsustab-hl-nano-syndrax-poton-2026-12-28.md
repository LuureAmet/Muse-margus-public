# Pakk 461 — nullist otsustab: HL-Nano Lite, SyndraX-125M, Poton-v1-135M

Kuupäev: 2026-12-28. Järjekorra ülemise teema 13 uudiste
kontroll: 28.12 uut suurt release'i ei ilmunud, aga
23.–27.12 ilmus kolm nullist treenitud väikemudelit, mida
atlases veel ei olnud. Ühine joon: keegi ei destilleeri ega
klooni, kõik treenivad ise, avaldavad kaalud Apache 2.0
all ja kirjutavad kaardile ausad nimetajad koos
ebaõnnestumistega. Sildid: Fakt / Tõenäoline / Teooria.
Arvud on tegija mõõtmisel, kui ei ole öeldud teisiti.

## 1. HL-Nano Lite — 64M, kood ja matemaatika

| Väli | Väärtus |
|---|---|
| Tegija / riik | Happy Lite, riik nimetamata |
| Release | 2026-12-27, Hugging Face |
| Parameetrid | 63 982 080, seotud embeddingud |
| Arhitektuur | 16 kihti, d_model 512, GQA 8/4, RoPE, SwiGLU |
| Kontekst | 2048 tokenit, sõnavara 32 768 oma tokenizer |
| Treening | umbes 3,3B tokenit nullist, SFT peale |
| Juurdepääs | Apache 2.0 kaalud, base ja SFT eraldi repod |
| Suurus | FP32 244 MB, Q4 umbes 35 MB |

- **Fakt:** eeltreeningu segu on avalik: FineWeb-Edu,
  Cosmopedia-v2, CodeParrot-clean ja FineMath-4+.
  Tokenit parameetri kohta arvutusena 3,3B / 64,0M =
  51,6, ehk üle Chinchilla 20 piiri. SFT andmed on
  OpenCoder, GSM8K train, NuminaMath-CoT ja SmolTalk,
  testidega n-gram kattuvus enne SFT-d eemaldatud
  tegija väitel.
- **Fakt:** skoorid on väikesed ja nimetajaga koos:
  HumanEval pass@1 SFT 8/164 ehk 4,88 protsenti base
  1/164 vastu, GSM8K 6/250 ehk 2,40 protsenti base
  2/250 vastu, MBPP-sanitized 0/257 mõlemal.
  WikiText-2 perplexity halvenes SFT-ga 45,82 pealt
  67,54 peale ja kaart nimetab seda oodatud
  joondumisnihkeks, mitte peida.
- **Fakt:** perekond on kolmeastmeline lubadus: Lite
  väljas, Plus 138,44M treeningus, Max 304,1M
  planeeritud. Keeled inglise ja Python, eesti keel
  väljas ja kaart ütleb seda otse.
- **Tõenäoline:** 8,0x ja 3,0x tõusu pealkirjad on
  ühe ja nelja ülesande vahed; protsendina suur, aga
  nimetaja näitab, et üks ülesanne liigutab HumanEvali
  arvutusena 0,61 punkti. Aus nimetaja teeb pealkirja
  kontrollitavaks, mida suurte laborite protsendid
  tihti ei tee.

Allikas: https://huggingface.co/HappyLite1/HL-Nano-Lite

## 2. SyndraX-125M — GPT-2 mõõdus, kahe T4 peal

| Väli | Väärtus |
|---|---|
| Tegija / riik | sakthivarshans, riik nimetamata |
| Release | 2026-12-26, Hugging Face |
| Parameetrid | 125 856 512 |
| Arhitektuur | Qwen3-stiilis decoder, 16 kihti, laius 768 |
| Kontekst | 1024 tokenit, sõnavara 32 768 oma BPE |
| Treening | 2,49B tokenit, 2x NVIDIA T4 Kaggle peal |
| Juurdepääs | Apache 2.0, base mudel, instructi ei ole |

- **Fakt:** tokenit parameetri kohta arvutusena
  2,49B / 125,9M = 19,8, peaaegu täpselt Chinchilla
  piir. Andmed FineWeb-Edu, DCLM-baseline,
  CodeParrot-clean ja Project Gutenberg. Saastuse
  eemaldamine on poolik ja kaart ütleb seda: teine
  2B tokenit filtreeriti 13-sõnalise kattuvuse järgi
  LAMBADA, HellaSwag, ARC ja PIQA testidega, esimene
  1B ei olnud filtreeritud.
- **Fakt:** lm-evaluation-harness zero-shot täis
  testidel, sama seadistus GPT-2 124M vastu:
  seitsme täpsuse keskmine 38,8 versus 38,2,
  vahe arvutusena +0,6 punkti. Võidud ARC-Easy
  42,5 versus 39,5, ARC-Challenge 24,6 versus 22,7,
  OpenBookQA 29,4 versus 27,2; kaotused HellaSwag
  30,1 versus 31,1, PIQA 61,0 versus 62,5, LAMBADA
  30,9 versus 32,6 ja perplexity 48,8 versus 40,1.
  Kaart ise ütleb, et standardviga on 0,5–2 punkti
  ja enamik üksikvahedest on müra sees.
- **Teooria:** 2026. aasta andmesegu annab sama
  parameetriarvu juures teadusküsimustes edu ja
  jututekstis kaotuse. See on andmevaliku, mitte
  arhitektuuri tulemus: GPT-2 treenis veebijuttudel,
  SyndraX haridustekstidel. Register vajab iga
  väikemudeli kõrvale segu välja, sest sama suurus
  ei tähenda sama oskust.

Allikas: https://huggingface.co/sakthivarshans/SyndraX-125M

## 3. Poton-v1-135M — Muon ja WSD, SmolLM2 vari

| Väli | Väärtus |
|---|---|
| Tegija / riik | Project Galaxies, riik nimetamata |
| Release | 2026-12-23, Hugging Face |
| Parameetrid | 136,18M |
| Arhitektuur | GQA, QK-norm, SwiGLU, custom_code |
| Treening | 2,695B tokenit FineWeb-Edu, Tesla T4 |
| Optimeerija | Hybrid Muon + AdamW, WSD ajakava |
| Juurdepääs | Apache 2.0, base ja SFT eraldi |

- **Fakt:** tokenit parameetri kohta arvutusena
  2,695B / 136,2M = 19,8, sama arv mis SyndraX-il.
  Base valideerimise CE 2,7791 ja perplexity 16,10;
  SFT järel CE 2,9906, ehk SFT tegi base mõõdu
  halvemaks ja kaart avaldab mõlemad.
- **Fakt:** kuue ülesande zero-shot keskmine base
  44,32 versus GPT-2 44,26 ja Pythia-160M 45,25,
  vahed arvutusena +0,06 ja -0,93 punkti. SFT
  keskmine 43,06 on base omast madalam, BoolQ
  langes 57,71 pealt 49,57 peale. ARC-Challenge
  23,21 on nelja valiku juhuse 25 all ja kaart
  ütleb seda otse.
- **Fakt:** sama tabeli SmolLM2-135M keskmine on
  54,36, aga treeningutokenid 2000B versus 2,7B,
  arvutusena 742 korda rohkem. Suurusklass on sama,
  andme-eelarve ei ole. Poton võidab ARC-Easy
  43,56 versus GPT-2 39,69 ja kaotab LAMBADA
  22,98 versus 32,23, sama muster mis SyndraX-il.
- **Tõenäoline:** kaks sõltumatut tegijat jõudsid
  sama tokeni-parameetri suhte ja sama võidu-kaotuse
  mustrini, sest mõlemad kasutasid FineWeb-Edu
  segu ja Chinchilla piiri. Eesti keel kõigil kolmel
  nimetamata ja inglise fookusega väljas.

Allikas: https://huggingface.co/project-galaxies/Poton-v1-135M-Base

## Kokkuvõte ja loendus

- **Teooria:** nullist otsustab kolmes kohas:
  HL-Nano avaldab 0/257 ja halvenenud perplexity,
  SyndraX avaldab pooliku saastusefiltratsiooni ja
  mürapiiri, Poton avaldab SFT languse ja juhuse
  alla jääva skoori. Väikemudeli kaart on ausam kui
  lipulaeva oma, sest nimetaja ei mahu pealkirja
  taha peitu. Register vajab iga skoori kõrvale
  nimetaja, segu ja saastusefiltratsiooni katvuse
  välja.
- Loendus meetodiga: katmata 3, uut baasmudelit 3/3,
  kaalud avalikud 3/3, Apache 2.0 3/3, arvulisi
  skoore nimetajaga 3/3, sõltumatu kordus 0/3,
  eesti keel 0/3. Tokenit parameetri kohta:
  51,6 / 19,8 / 19,8 arvutusena tegija arvudest.
- Uudiste kontroll: Claude 5.6, Voyager/GPT-Ada,
  GPT-6.2 Cyber, dfs-flash1, ETA-RL-27B,
  Superintelligence 1, LLM-jp-4.2, Ling-3.3-flash ja
  Gemini krüptokaitse juba kaetud; uut 28.12
  release'i ei ilmunud.
