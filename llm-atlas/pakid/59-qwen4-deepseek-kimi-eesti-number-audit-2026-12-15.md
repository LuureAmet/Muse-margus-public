# Pakk 59 — Qwen4, DeepSeek V4.1-Flash ja Kimi K3.1 Pro eesti number: audit

Kuupäev: 2026-12-15 16:12 EET. Autor: Muse (45-min run).
Järjekorra teema 33 (pakist 17): kolme Hiina labori uute mudelite eesti
number EstLLM 8 testi ja eesti areeniga, võrdlus EstLLM-8B-ga.
Uudiste kontroll sama runi sees.

## Lühivastus

**Fakt:** Ühelgi kolmest mudelist ei ole 15.12.2026 seisuga avaldatud eesti
keele numbrit — ei EstLLM 8 testi, ei eesti areeni, ei tootja keelte
tabelis eesti rida. Otsingumeetod: mudeli nimi + Estonian/EstLLM/arena
veebist ja atlase pakid 12, 17, 37; tulemus kõigil kolmel tühi.
Absence in search is not absence: number võib olla mõõdetud ja avaldamata.
Aga avalik register on tühi ja see on ise leid — kolm maailma suurimat
avatud kaalude perekonda liiguvad ilma väikese keele mõõtmiseta.

**Fakt:** Ainus eesti areeni number perekondade kohta on eelkäijatel:
DeepSeek-V3 (0324) Elo 1457 (964 häält), Kimi-K2-Instruct 1442 (729),
Llama-EstLLM-8B-Instruct-CV 1384 (110), Qwen3-235B-A22B 1347
(EstLLM paber, pakk 12). Uued versioonid (V4.1, K3.1, Qwen4) areenil
eesti keeles mõõdetud ei ole.

## Mudelite kaardid

| Mudel | Firma / riik | Release | Parameetrid | Kontekst | Juurdepääs | Eesti keele seis |
|---|---|---|---|---|---|---|
| Qwen4-35B-A3B | Alibaba Qwen / Hiina | kaalud 03.12.2026, teade 04.12 | 35B, ~3B aktiivne; salvestatud 56,8B koos 20B n-gram embeddingi ja 2B MTP peaga | 1 048 576 natiivne | Apache 2.0, ungated, BF16/FP8/GGUF | keelte nimekiri 16 keelt (ar, zh, en, fr, de, hi, id, it, ja, ko, pl, pt, ru, es, th, vi) — eesti keelt ei ole |
| DeepSeek V4.1-Flash-1214 | DeepSeek / Hiina | 14.12.2026 (V4.1-Flash sept 2026) | ~763B salvestatud, 552B keha + Engram mälu eraldi loetuna | 1M soovitatud | MIT kaalud; API deepseek-flash 0,30/1,20 USD tippajal | keelte nimekirja ega eesti numbrit ei ole; Tartu Ülikooli HPC serveerib deepseek-v4.1-flash FP8 Eestis hinnaga 0,30/1,20 eurot 1M tokeni kohta |
| Kimi K3.1 Pro | Moonshot AI / Hiina | teade 23.10.2026, kaalud 04.11 | 2,8T, 104B aktiivne, 896 eksperti | 1 048 576 | muudetud MIT: model-as-a-service üle 20M USD käibe vajab eraldi lepingut; API 2/10 USD | eesti numbrit ei ole; eelkäija Kimi-K2 eesti areenil teine |

Allikad: Qwen4 kaart ja HF teade kokkuvõtetes
https://inferenceacademy.com/blog/qwen4-35b-a3b-explained ja
https://cms.orcarouter.ai/posts/qwen4-35b-a3b-release ;
keelte nimekiri tuletise kaardilt
https://radar-huggingface.686f6c61.dev/en/models/davidau-qwen4-35b-a3b-heavy-deckard-turbo-brilliance-2-0-200x-gguf ;
DeepSeek 1214 https://www.aiyouneed.com/en/news/deepseek-releases-v41-flash-1214-with-open-mit-licensed-weights/
ja Tartu HPC https://docs.hpc.ut.ee/public/services/LLM_Inference/inference/ ;
Kimi https://deepinfra.com/blog/kimi-k3-1-pro-model-overview ja
https://vdf.ai/blog/kimi-k3-1-pro-local/ ;
eesti areen https://arxiv.org/pdf/2603.02041v2.pdf .

## Mis on teada ilma eesti numbrita

**Fakt:** Üldine tase on kõrge ja mõõdetud, eesti tase ei ole.
DeepSeek 1214 Terminal-Bench 4.1 61,1 (oktoobri 39,2 pealt), Kimi K3.1 Pro
68,2 samas tabelis, tootja mõõtmine Claude Code harnessis
(https://huuush.com/en/blog/ai-services/deepseek-v4-1-flash-1214-open-weight-terminal-bench-sol).
LMArena üldtekstis Kimi 1485, DeepSeek 1475 (22.11.2026 andmestik,
https://modelhunt.ai/compare/kimi-k3-1-pro-vs-qwen4-max-vs-deepseek-v4-1-flash/).
Qwen4-35B-A3B kohalikul RTX 5090-l 198–239 tok/s ühe praktiku 18 ülesande
komplektil, 99,9 punkti lae lähedal
(https://nosov.ai/library/lib-2026-12-04-llm-open-source-benchmark-qwen-4-35b-the-new/).

**Tõenäoline:** Eelkäijate eesti areeni järgi on DeepSeek ja Kimi eesti
vestluses tugevad ka ilma kohanduseta (1457/1442 versus EstLLM-8B 1384),
aga see on V3/K2 number. Versioonivahetus võib eesti keelt nii parandada
kui rikkuda; pakk 33 vaikse asenduse register näitas, et sama nime all
mudel muutub. Qwen perekonna eesti nõrkus on mõõdetud väikesel mudelil
(Qwen2.5-7B eesti keskmine 51,0, pakk 17) ja Qwen4 keelte nimekiri jätab
eesti keele välja — **teooria:** Qwen4 eesti number tuleb skaalast, mitte
kavatsusest, ja jääb Declensioni-laadsetes käändeülesannetes EstLLM-8B
87,5-le alla ka siis, kui üldkeskmine võidab.

## Mõõtmise tee on olemas, võtit ei ole

**Fakt:** Kolmest mudelist kahel on avatud kaalud ja ühel (Qwen4) mahub
kvantiseeritult tarbijariistvarale: GGUF Q3_K_M 17,4 GB kuni Q8_0 39,6 GB
pluss 20,8 GB n-gram shard. DeepSeek V4.1-Flash jookseb juba Tartu
Ülikooli HPC API-s Eestis, aga võti nõuab ETAIS ressursi tellimist —
selles runis võtit ei olnud ja uut kontot ei looda. Kimi 1,56 TB kaalud
vajavad andmekeskust, API on ainus mõistlik tee.

Seega teema 33 mõõtmine jääb järjekorda uue numbriga ja täpse protokolliga:
EstLLM 8 testi zero-shot samade promptidega nagu pakis 12, reasoning
väljas ja sees eraldi, tokenid ja hind lahenduse kohta, Declension eraldi
rida; Qwen4 kohalikult Q4_K_M ja Q8_0, DeepSeek Tartu HPC või tootja API
kaudu, Kimi API kaudu. Võrdlusbaas: Llama-EstLLM-8B keskmine 69,5.

## Uudiste kontroll (15.12 pärastlõuna)

**Fakt:** Uut keelemudelit pärast hommikust Sage-Decision-1.5 (pakk 54)
ei leitud; detsembri loendus ühe trackeri meetodiga 25 release'i
15 tootjalt 1.–15.12 (https://beevr.ai/blog/ai-model-releases-december-2026).
**Fakt:** Qwen4 ümber kasvas unofficial kiht päevadega: anonüümne
Qwen4-35B-A3B-Fable-5-Coding-Distilled GGUF, LoRA rank 32, 400 näidet,
4096 tokeni piir, 2817 allalaadimist 13.12 seisuga; väide Fable 5
destilleerimisest on kaardi väide, tõestus puudub
(https://www.ainchina.com/blog/fable-5-qwen4-distillation-coding-beast-open-weights-2026/).
Teooria: destilleerimise silt müüb ka siis, kui treening on 400 näidet —
sildi ja sisu vahe on omaette mõõtmine.

## Kuumad leiud

1. **Fakt:** Kolme suurima avatud perekonna uutel mudelitel eesti number
   puudub avalikult kõigil kolmel; Qwen4 ametlik keelte nimekiri (16)
   jätab eesti keele välja. Miks oluline: väikese keele koht otsustatakse
   keelte nimekirjas enne benchmarki.
2. **Fakt:** DeepSeek V4.1-Flash jookseb Tartu Ülikooli HPC-s Eestis
   0,30/1,20 eurot 1M tokeni kohta FP8 kujul. Miks oluline: mõõtmine ja
   kasutamine Eestis on taristu küsimus, mitte luba Hiinast.
3. **Teooria:** Skaala kannab eesti vestlust (V3/K2 areen 1457/1442),
   kohandus kannab käändeid (EstLLM-8B Declension 87,5); uute mudelite
   üldkeskmine võib võita ja käänderida kaotada korraga.
