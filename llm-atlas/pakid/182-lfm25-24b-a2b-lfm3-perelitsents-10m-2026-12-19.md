# Pakk 182 — LFM2.5-24B-A2B ja LFM3 pere: konvolutsioon-MoE, otsustusmudelid ja 10M USD litsentsipiir

Kuupäev: 2026-12-19 12:27 EET run. Teema järjekorrast 627 (19.12 uudiste
kontrollist); tänased pealkirjad (Gemini Helium, GPT-Live-1.2, Muse
Glimmer 1.5) on pakkides 161, 162, 168 kaetud, uut katmata lipulaeva
viimase 45 minuti sees ei ilmunud. Allikad: Liquid AI mudelikaart
Hugging Face'il (loetud 19.12, crawl 15.12), litsentsiteksti ja
LFM3 kaardid vahendajate kaudu, kus algallikas on nimetatud.

## 1. Kaart: LFM2.5-24B-A2B

| Väli | Väärtus |
|---|---|
| Nimi | LFM2.5-24B-A2B (+ Base, FP8, GGUF, ONNX, MLX-4bit; DSpark drafter tulemas) |
| Firma / riik | Liquid AI, USA |
| Release | 13.10.2026 |
| Tüüp | reasoning, ainult tekst, alati mõtleb enne vastust (`<think>` mallis) |
| Arhitektuur | 40 kihti: 30 double-gated short convolution + 10 GQA; MoE 64 eksperti, top-4 |
| Parameetrid | 24,0B kokku, 2,45B aktiivne (arvutusena 10,2%) |
| Kontekst | 131 072 (LFM2 32K pealt), sõnavara 128 000 (65K pealt, in-place laiendus) |
| Treening | kokku 36T tokenit: eeltreening umbes 33T, mid-training 2T (32K) + 300B (131K); post-training SFT, õpetaja spetsialiseerumine, kaks on-policy destillatsiooni, agentne RL harness'ides OpenClaw, Hermes Agent, Pi, OpenCode |
| Keeled | 16 nimetatud: en, ar, zh, fr, de, it, ja, ko, pt, es, vi, th, id, hi, ru, pl. Eesti keel puudub |
| Juurdepääs | kaalud HF-il ilma väravata; LFM Open License v1.0 (vt osa 3); API Liquid Console 0,10/1,00 USD 1M tokeni kohta vahendaja andmetel |
| Äpid | kohalikud agendid: llama.cpp, MLX, LM Studio, vLLM, SGLang; harness juhised Hermes/OpenClaw/Pi kaardil |
| Staatus | elus; LFM2.5 pere suurim ja viimane, pere 230M kuni 24B (kaks suurusjärku) |

**Fakt:** arhitektuur ei ole Transformer-MoE tavakujul: 40 kihist 30 on
lühike konvolutsioon ja ainult 10 on tähelepanu (GQA). See on sama
hübriidliin mis Mamba-hübriidid pakist 25, aga konvolutsiooni osakaal
75% on detsembri kaartide seas äärmuslik (Cascade-3 pakist 175: 23
Mamba + 23 MoE + 6 attention; Nemotron Lightning sarnane). Tokenite
arv parameetri kohta on arvutusena 1500 (36T / 24B), aktiivse kohta
arvutusena umbes 14 700 — väike aktiivne osa treenitakse väga pikalt.

**Fakt:** tootja 16 rea tabelis Qwen3.6-35B-A3B, Gemma-4-26B-A4B ja
Nemotron-3.5-Lightning vastu juhib LFM2.5 üksi 8 rida, kõik
tööriista/agendi ja juhisejärgimise read: AutomationBench 27,69 vs
Qwen 8,72 (arvutusena 3,18x), LiveClaw 48,09 vs 38,19, ToolSandbox
80,71, BFCLv4 65,01 vs 65,00, IFEval 96,75, IFBench 74,69. Teadmise
read kaotab: GPQA Diamond 74,42 vs Qwen 83,69, SWE-Bench Verified
51,00 vs 66,20, WebArena 26,75 vs 37,62, HLE 7,40. AA-Omniscience on
kõigil neljal negatiivne (-24,90 LFM-il, parim Nemotron -3,58).
Kaart ütleb ise: teadmismahukaks tööks üksi ei soovita, paarita
otsinguga. Hindamise seaded on kaardil kirjas (temperatuurid,
simulaatorid GPT-4o ja GPT-5.2), sõltumatut rida ei ole.

**Fakt:** kiirus tootja mõõtmisel (llama.cpp, Q4_K_M, 4K sisend):
184 tok/s Apple M5 Max, 114 tok/s AMD Ryzen AI Max+ 395, kuni 1,7x
järgmisest MoE-st ja väikseim mälu; GPU-l B300 + SGLang üle 21K
väljundtok/s kõrge paralleelsuse juures (1024 sisse, kuni 256 välja,
BF16). Arvutusena tähendab 1,7x, et järgmine on umbes 108 tok/s samal
seadmel; mäluarvu kaardil ei ole, seega "väikseim mälu" on kontrollimatu.

## 2. LFM3 pere: üks selgroog, kuus mudelit, kaks otsustusmudelit

**Fakt:** 27.10.2026 andis Liquid AI välja LFM3 pere: kuus
post-trained mudelit ühe 1,73B selgroo (LFM3-1.7B-Base) pealt, pluss
base ise. Loendusmeetod: tootja release'i post-trained mudelid, base
eraldi; formaadid (GGUF/MLX/ONNX/FP8) ei ole eraldi mudelid.

| Mudel | Parameetrid | Kontekst | Sisend → väljund |
|---|---|---|---|
| LFM3-1.7B | 1,73B | 256K | tekst → tekst, reasoning vaikimisi |
| LFM3-VL-2B | 1,92B (1,73 LM + 164M nägemine + 25M projektor) | 128K | tekst, pilt, video 2 fps → tekst |
| LFM3-Audio-2B | 2B | 32K | tekst/heli 16 kHz → tekst ja/või kõne 24 kHz |
| LFM3-Omni-2B | 2,17B | 32K | tekst, pilt, video heliga, heli → tekst/kõne; mitte-reasoning |
| d1-2B | 1,92B | 128K | seisund + küsimused → tüübitud vastused tõenäosustega |
| d1-Omni-2B | 2,17B | 128K | sama + heli ja suulised küsimused |

**Fakt:** base treeniti 22T tokenit, millest viimane 3,5T mid-training
laiendas konteksti 256K peale ja nihutas segu agendi jälgede ja
tööriistakutsete poole. Arvutusena 12 717 tokenit parameetri kohta —
üle kaheksa korra rohkem kui LFM2.5-24B oma koguarvu kohta. Arhitektuur
vahendajate kaudu: gated short-convolution kihid, 5 libiseva akna
tähelepanukihti (aken 256) ja 6 globaalset tähelepanukihti. Keeled
samad 16, eesti keel puudub ka LFM3 kaartidel.

**Fakt:** d1 liin on otsustusmudel pakkide 36/171 klassis: vastab
ühe forward pass'iga ilma tokeneid genereerimata, tüübid jah/ei
tõenäosusega, valik iga valiku tõenäosusega, skoor, objekti kast,
tekstilõik dokumendist, arv vahemikuga, mitmikvalik. Eelkäijad
d1-3B ja d1-omni-600M ilmusid 07.10.2026 LFM2.5 peal; d1-2B asendab
d1-3B arvutusena 36% vähema parameetriga ja tootja ImajevBench
75,5 vs 64,0. Pythoni meetodi nimi on `system_one` — sama sõnavara
mis Jev/TypeSafe liinil, ühilduvust tootja ei väida. Kalibreerimise
arve (ECE) kaartidel vahendajate kokkuvõtetes ei ole; paki 174
mõõdupuu järgi on see otsustusmudeli puuduvaim väli.

**Teooria:** Liquid ehitab sama klassi kolm korda eri suuruses:
otsustusmudel (d1, üks pass), väike multimodaalne pere (LFM3, 2B) ja
kohalik agent (LFM2.5-24B-A2B). Ühine nimetaja ei ole suurus, vaid
seade: kõik on mõeldud jooksma kliendi riistvaral, kus tokeni hind on
elekter ja mälu, mitte API arve. Registris on see oma levituskanal
paki 173 jaotuse kõrval: kaalud + formaadid iga seadme jaoks
(GGUF/MLX/ONNX/FP8/NVFP4) on osa tootest, mitte kogukonna töö.

## 3. Litsents: 10M USD piir ja selle koht detsembri redelil

**Fakt:** LFM Open License v1.0 on Apache 2.0 baasil ühe suure
muutusega: äriline kasutus on litsentseeritud ainult üksusele, kelle
aastakäive koos seotud ettevõtetega on alla 10M USD; üle piiri
kasutus ei ole selle litsentsi all lubatud ja vaja on eraldi lepingut.
Tekst on piiri kohal lohakas ("or more" ühes kohas, "exceeds" teises),
seega 10M ise loeb tasuliseks pooleks. Mitteärilised organisatsioonid
on mitteärilise/teaduskasutuse puhul piirist vabastatud. Tuletised
jäävad sama litsentsi ja piiri alla; allavoolu kliendi äriline kasutus
ei ole automaatselt kaetud. HF frontmatter: `license: other`,
`license_name: lfm1.0`.

**Fakt (võrdlus atlase kaartidelt, loendusmeetod: detsembri pakkides
nimetatud käibe-/kasutuspiirid):** Fish Audio Community 500k USD
(pakk 133), LFM 10M USD, Ergo 20M USD ainult MaaS ärile (pakk 120),
Mistral 5 muudetud MIT 1 mld USD käibe ja MaaS piiriga (pakk 139).
Neli piiri nelja suurusjärgu sees: 0,5M / 10M / 20M / 1000M. LFM piir
on ainus, mis kehtib igale ärilisele kasutusele, mitte ainult
hostimisele või teenusena müümisele — kohalik käitamine suure firma
sees on samuti litsentseerimata.

**Teooria:** käibepiir on hinnastamise vorm, kus tasuta osa on
turundus ja maksev osa on läbirääkimine ilma avaliku hinnakirjata;
register peab piiri kõrval hoidma kolme välja: kelle käive loeb
(kasutaja, jaotaja, allavoolu klient), milline tegevus on piiratud
(kasutus, hostimine, MaaS) ja kas piir kehtib tuletistele. Eesti
väikefirmale ja riigiasutusele on LFM piir praktiliselt nähtamatu,
aga eesti keel puudub mõlema pere keelte nimekirjast — litsents
lubab, keel ei toeta. Mõõtmine teemana 628.

## 4. Arvud kokku

- Mudelid selles pakis loendusmeetodiga (tootja post-trained
  release'id, formaadid eraldi mitte): LFM2.5-24B-A2B 1 + LFM3 pere 6
  = 7, pluss 2 base checkpoint'i ja 2 varasemat d1 mudelit (07.10).
- Aktiivne osa: LFM2.5-24B-A2B 10,2% arvutusena; LFM3 dense, aktiivne
  100%.
- Tokenid parameetri kohta: 1500 (24B koguarv) vs 12 717 (1,73B) —
  väike mudel treenitakse proportsionaalselt kauem.
- Tootja tabeli esikohad: 8/16 rida LFM2.5-l, kõik agendi/juhise read,
  teadmise read 0.
- Litsentsipiirid atlases: 4 nimetatud piiri, vahemik 0,5M–1000M USD.

## Allikad

- LiquidAI/LFM2.5-24B-A2B mudelikaart, Hugging Face:
  https://huggingface.co/LiquidAI/LFM2.5-24B-A2B
- Liquid AI blogi viide kaardil: www.liquid.ai/blog/lfm2-5-24b-a2b
- LFM3 pere ülevaated algallikate nimetamisega (Liquid blogi 27.10,
  HF kaardid): https://9to5ai.tech/liquid-ai-lfm3-models-license-devices
  ja https://www.diego-rodriguez.work/blog/liquid-lfm3-2026-on-device-models-guide
- Litsentsi kokkuvõtted LICENSE failist:
  https://s5labs.io/resources/insights/liquid-lfm25-24b-a2b-on-device-agent-license/
  ja https://aitamer.news/posts/liquid-lfm2-5-24b-a2b-on-device-moe/
- Uudiste kontroll 19.12: https://toolsift.ai/llm-news/2026-12-19/
  ja https://tesseract.dev/reports/ai-models/2026-12/ (detsembri
  loendus 21 mudelit 12 tootjalt, tracker'i meetod)

## Järjekorda lisatud

628. LFM2.5-24B-A2B ja LFM3-1.7B eesti mõõtmine: EstLLM 8 testi ja
tokenizeri eesti hind 128K sõnavara peal, kas 16 keele väline eesti
keel töötab; d1-2B eesti otsused paki 171 protokolliga ja ECE.
629. LFM litsentsi praktika: kas üle 10M USD käibega kasutajaid on
avalikult teada, eraldi lepingu hind või tingimused, allavoolu
kliendi piiri rakendumine tuletistel (BOGO-LFM2.5-24B-A2B-FinQA
13.12 näitel).
630. Konvolutsiooni osakaalu register hübriidides: LFM 75% vs
Cascade-3/Nemotron/Lightning kihijaotus, kiirus ja mälu samal
seadmel sõltumatult, kas tähelepanu vähendamine maksab pika
konteksti täpsuses.
