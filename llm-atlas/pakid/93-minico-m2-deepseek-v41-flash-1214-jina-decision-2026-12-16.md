# Pakk 93 — Minico M2, DeepSeek V4.1-Flash-1214 ja jina-decision-v1 kaardid

Kuupäev: 2026-12-16 17:42 EET. Järjekorra teema 73, lisaks uudiste kontroll.
Sildid: Fakt / Tõenäoline / Teooria täpselt.

## Lühidalt

Kolm kaarti kolmest suunast. Minico M2 on 1,7B reasoning mudel, mille
tegija ütleb ise, et tema 2 punkti edu baasi ees ei ole tõestatud.
DeepSeek V4.1-Flash-1214 on 763B loenduses (552B selgroog + 196B
Engram mälu), MIT kaaludega, sama API nime ja hinnaga. jina-decision-v1
on värske otsustusmudel, mis ei genereeri teksti, vaid loeb vastuse
tõenäosuse ühe läbimisega. Ühendav joon: kõigil kolmel otsustab
mõõtmise meetod, mida number tähendab.

## 1. Minico M2 1.7B

| Väli | Väärtus |
|---|---|
| Nimi | Minico M2 (1.7B) |
| Firma/labor | Mincofficial |
| Riik | USA (HF region: us) |
| Release | GGUF 2026-12-12, kaart loetud 2026-12-14 |
| Tüüp | reasoning, fine-tune |
| Baas | Liquid AI LFM3-1.7B |
| Parameetrid | 1,7B (1 728 801 536 teise loenduse järgi) |
| Kontekst | config 262 144, treenitud ja testitud vastused kuni 32k; mõistlik lagi 32k |
| Pingutustasemed | low / high (vaikimisi) / max, ühe rea prompt chat-template'is |
| Juurdepääs | kaalud avalikud, GGUF Q4_K_M 1,10 GB kuni F16 3,47 GB |
| Litsents | LFM Open License v1.0; 10M USD või suurema aastakäibega firma ei tohi äriliselt kasutada |
| Äpid | llama.cpp kohalik, MacBook Air M5 peal Q6_K umbes 79 tok/s tootja mõõtmisel |
| Eesti keel | mõõtmata, keelte nimekirja kaardil ei leitud |

**Fakt:** Mõõtmine on ebatavaliselt aus. 591 küsimust, 8 benchmarki,
2 katset, temperatuur 0,6. M2 high keskmine 75,4 vs LFM3-1.7B 73,4,
vahe +2,0 punkti, 95% CI -0,3 kuni +4,3. Tegija ise: vahe on
veapiirides, M2 on baasiga samal tasemel, mitte tõestatult parem.
Tokeneid vastuse kohta 6787 vs 8683, -22%. Piiri peal katkestatud
vastuseid 4,5% vs 11,2%.

**Fakt:** Kui baasile anti sama ühe rea pingutusprompt, sai baas
75,5, sama mis M2. Tokenisäästu 22 punktist 15 tuleb promptist
üksi (0,854x), treening lisab ülejäänu (0,915x selle peale).
Arvutus: 0,854 x 0,915 = 0,781, klapib teatatud 0,782x-ga.

**Fakt:** Lühema eelarvega jooksus (16k/8k) on vahe selge: 68,5 vs
63,8, +4,7 punkti, CI +2,2 kuni +7,5. M2 low 67,6 keskmine 2957
tokeniga, max 75,8 ja 7949 tokeniga. Kaks benchmarki kaotas M2:
MATH-500 -1,7 ja MMLU-Pro -3,7.

**Fakt:** RL andmed sisaldasid IFEval/IFBench vormiga
juhiste järgimise ülesandeid, testiküsimusi mitte, tegija väitel.
Kvantiseeritud failid benchmarkis ei olnud, mõõdeti täistarkvara.

**Teooria:** Siin on toode pingutuse nupp ja aus mõõtmine, mitte
kaalud. Ühe rea prompt andis peaaegu kogu kasu. See on sama muster
nagu pakis 41: strateegia ja peatumine on omaette omadus. Väikese
mudeli kaart vajab välja "mis osa kasust tuleb promptist".

Allikad:
- https://huggingface.co/Mincofficial/Minico-M2-1.7B-GGUF
- https://aimodels.blog/run-minico-m2-1-7b-locally-llama-cpp/
- https://huggingface.co/Wolkyen/Minico-M2-1.7B-GGUF

## 2. DeepSeek V4.1-Flash-1214

| Väli | Väärtus |
|---|---|
| Nimi | DeepSeek-V4.1-Flash-1214 |
| Firma/labor | DeepSeek |
| Riik | Hiina |
| Release | 2026-12-14, kolmas checkpoint (10.09 algne, 17.10 -1017, 14.12 -1214) |
| Tüüp | multimodaalne agent/reasoning, tekst ja pilt |
| Arhitektuur | MoE, 384 marsruuditud + 1 jagatud ekspert, 6 aktiivset tokeni kohta; 40 kihti, 20 causal encoder + 20 decoder; 32-kihiline nägemisencoder; Engram n-gram mälu |
| Parameetrid | selgroog 552B + Engram umbes 196B + DSpark drafter umbes 14B = HF loenduses 763B |
| Aktiivne | 8B prefill, 16B decode tokeni kohta |
| Kontekst | 1 048 576 tokenit, API väljund kuni 384K |
| Juurdepääs | API nimi deepseek-flash muutmata, hind muutmata; kaalud HF-il MIT |
| Failid | 48 safetensors tükki, umbes 510,3 GB, FP8 ja ekspertidel MXFP4 |
| Eesti keel | avalik eesti number puudub (pakk 59) |

**Fakt:** Arhitektuur ei muutunud detsembris. Config, tokenizer ja
reference inference kood on -1017-ga byte-identical ühe tuletise
kaardi järgi, kõik 48 kaalutükki muutusid, Engram tabelid kaasa
arvatud. Muutus on post-treening, mitte uus arhitektuur.

**Fakt:** Tootja tabelis Terminal-Bench 4.1 61,1 vs -1017 39,2,
Terminal-Bench Science 0.1 46,5 vs 11,3, OSWorld V2.1 83,3 vs 74,9.
Koodiagendi benchmarkid Claude Code harnessiga. Võrdluses MiniMax
M4 56,6, Kimi K3.1 Pro 68,2, GPT 6.2 Sol 61,5, Claude Opus 5.5
66,4 samal Terminal-Bench 4.1 real. Need on tootja numbrid.

**Fakt:** Paralleelne tööriistakutsumine vähendab voorude arvu,
väljundi kogupikkus jääb võrreldavaks tootja väitel. See on
seinakella aja, mitte tokenite kokkuhoid.

**Fakt:** Allikad lahknevad kaalude kohta. Üks 14.12 ülevaade väidab,
et detsembri checkpointi kaalud ei ilmunud ja HF-il on septembri
versioon. Teised ja tuletised viitavad deepseek-ai repo -1214
commitidele ja 48 muutunud tükile. **Tõenäoline:** kaalud on
väljas, esimene ülevaade eksis või luges vana seisuga. Registris
jääb märge: kontrolli repo commit, mitte teadet.

**Teooria:** 763B versus 552B ei ole vale, vaid loendusmeetod:
kas Engram mälu ja drafter loetakse mudelisse. Aktiivne 16B
decode peal on 2,9% selgroost ja 2,1% koguarvust. Koguarv on
salvestus, aktiivne on kulu, nagu pakis 32.

Allikad:
- https://bugger.in/blog/deepseek-v4-1-flash-1214
- https://deepseek1214.wiki/guides/deepseek-1214-guide
- https://huggingface.co/Baekpica/DeepSeek-V4.1-Flash-1214-VQ-GGUF
- https://corecode.live/blog/en/deepseek-v4-1-flash-1214/

## 3. Uudiste kontroll: jina-decision-v1

| Väli | Väärtus |
|---|---|
| Nimi | jina-decision-v1 |
| Firma/labor | Jina AI |
| Riik | Euroopa (HF region: eu) |
| Release | paber 2026-12-15, kaalud HF-il 2026-12-16 |
| Tüüp | otsustusmudel, teksti ei genereeri |
| Baas | Google Gemma 4 26B-A4B-it |
| Parameetrid | 25,2B kokku, 3,8B aktiivne; uus pea umbes 1,5M |
| Kontekst | 256K |
| Liides | olek + suletud küsimused: choice 1-255, yes/no, score 2-10 taset |
| Juurdepääs | API 0,02 USD 1M sisendtokenit, väljund tasuta; kaalud CC BY-NC 4.0 |
| Eesti keel | kaart märgib en, eesti mõõtmata |

**Fakt:** Vastuse markerid tulevad eraldi 267-realise embedding
tabeli kaudu ja pea loeb tõenäosuse viimasest prompti olekust.
Ühtegi vastusetokenit ei genereerita. Kolm LoRA haru (13,0M,
20,1M, 496M parameetrit) treeniti samal segul ja keskmistati.

**Fakt:** Decision Index 0.3 avalikul komplektil 69,81 (43
benchmarki, 140 620 päringut), kaheksast võrreldud süsteemist
kõrgeim tootja mõõtmisel. Oma turvabenchmarkil 82,3, 7,9 punkti
üle parima välise süsteemi. NVFP4 17,50 GB ja MXFP8 25,98 GB
jäävad BF16-st 0,21 punkti sisse tootja tabelis.

**Teooria:** Otsustusmudelite klass (pakk 36) sai kolmanda suure
kuju ühe nädalaga: Jev liides, Nemotron/Gemini teenus, Jina avatud
kaalud mitteärilise litsentsiga. Eesti keelele on see soodne klass,
sest väljund ei ole tekst, loeb ainult arusaamine. Mõõtmine
järjekorda teema 113 protokolliga.

Allikad:
- https://huggingface.co/jinaai/jina-decision-v1
- https://arxiv.org/abs/2612.23866v1

## Arvud koos meetodiga

- Minico M2 edu +2,0 punkti, CI -0,3 kuni +4,3, 591 küsimust x 2
  katset, tootja mõõtmine. Tokenisääst -22%, sellest prompt 15
  punkti ja treening ülejäänu.
- DeepSeek -1214 koguarv 763B HF faililoenduses, 552B selgroog
  tootja loenduses, aktiivne 8B/16B prefill/decode. Terminal-Bench
  4.1 61,1 tootja tabelis Claude Code harnessiga.
- jina-decision-v1 Decision Index 69,81 tootja mõõtmisel avalikul
  release-v3 komplektil, 140 620 päringut.

## Uued järjekorra teemad

310. Minico M2 eesti mõõtmine: EstLLM 8 testi low/high/max
tasemetel, tokenid ja Declension eraldi, Q6_K versus F16; kas
pingutusprompt aitab eesti keeles samamoodi (pakist 93).
311. jina-decision-v1 eesti otsustusmõõtmine teema 113
protokolliga koos Clef 2, Nemotron Decision ja Gemini Decision
2-ga; CC BY-NC piir registris (16.12.2026 uudised, pakist 93).
312. DeepSeek -1214 repo commitide kontroll algallikast: kaalude
ilmumise kuupäev ja räsi, lahknevate ülevaadete parandus
registris (pakist 93).
