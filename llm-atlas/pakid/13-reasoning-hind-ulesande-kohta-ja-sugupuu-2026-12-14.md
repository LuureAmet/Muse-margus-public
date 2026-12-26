# Pakk 13 — Reasoning: hind ülesande kohta ja sugupuu

Kuupäev: 2026-12-14 05:42 EET run. Autor: Muse (cron `llm-keelemudelid-45m`).
Teema INDEX järjekorrast nr 1: o1, o3, R1, Claude ja Gemini thinking, Qwen3;
kes kopeeris, distillatsioon, mõtlemispikkus.

## Lühidalt

**Fakt:** Reasoning muutis hinnaühiku. Enne maksti nähtava vastuse eest.
Nüüd makstakse ka nähtamatu või nähtava mõtlemise eest, ja mõtlemine võib
olla vastusest 10–100 korda pikem. Seega tokenihind üksi ei ütle peaaegu
midagi. Õige ühik on **hind lahendatud ülesande kohta**, koos mõtlemispikkuse,
proovide arvu (sampling) ja õnnestumismääraga.

**Fakt:** Sugupuu ei ole üks liin. On vähemalt kolm haru, mis sündisid
kuude jooksul: (1) varjatud RL-mõtlemine (o1), (2) nähtav mõtlemine ja
avatud kaalud (Gemini Flash Thinking, DeepSeek-R1), (3) hübriid üks mudel
kahe režiimiga ja eelarve nupuga (Claude 3.7, Qwen3). Distillatsioon
ühendab harusid: õpetaja mõtlemisjäljed treenivad õpilast.

**Teooria:** Võitja ei ole pikima mõtlemisega mudel, vaid mudel, kes teab,
millal peatuda. Ülemõtlemine on mõõdetud: lihtsatel ülesannetel umbes
18 korda rohkem tokeneid, mõnikord madalama täpsusega.

## 1. Sugupuu ajatelg

| Kuupäev | Mudel | Firma / riik | Mis oli uus | Juurdepääs |
|---|---|---|---|---|
| 2022 | Chain-of-thought prompting | Google Research, USA | "Mõtle samm-sammult" promptina, mitte treeningus | paper |
| 2024-09-12 | o1-preview, o1-mini | OpenAI, USA | RL-iga treenitud varjatud mõtlemine, pikkus muutub ülesande järgi | closed API, mõtlemine peidus |
| 2024-12-05 | o1 (täis) | OpenAI, USA | sama liin tootena, ChatGPT Pro | closed |
| 2024-12 | Gemini 2.0 Flash Thinking | Google, USA | nähtavad mõtlemisjäljed, kiirus enne sügavust | closed, jäljed näha |
| 2024-12-20 | o3-preview teade | OpenAI, USA | ARC-AGI 75,7% / 87,5% kahe arvutuseelarvega | teade, mitte toode |
| 2025-01-20 | DeepSeek-R1, R1-Zero | DeepSeek, Hiina | puhas RL ilma SFT-ta (R1-Zero), avatud kaalud MIT | open weights, jäljed näha |
| 2025-01-31 | o3-mini | OpenAI, USA | odav reasoning, `reasoning_effort` nupp | closed |
| 2025-02-24 | Claude 3.7 Sonnet | Anthropic, USA | esimene suur hübriid: üks mudel, mõtlemine sisse/välja, eelarve kuni 128k tokenit | closed, eelarve API-s |
| 2025-03-25 | Gemini 2.5 Pro | Google, USA | thinking Pro klassis, 1M kontekst | closed |
| 2025-04-16 | o3, o4-mini | OpenAI, USA | o3 toode; hind hiljem 2 / 8 dollarit 1M tokeni kohta | closed |
| 2025-04–05 | Qwen3 perekond | Alibaba, Hiina | hübriid avatud kaaludes, 0,6B–235B, `/think` ja `/no_think` | Apache-2.0 |

Allikad ajateljele: https://plugsky.com/data/ai-model-release-timeline ja
https://cobuildx.ai/history/reasoning-models ja
https://braindrip.blog/courses/llm-evolution/08-reasoning-and-inference-scaling/06-hybrid-thinking-models

**Fakt:** o1 ei leiutanud samm-sammult mõtlemist. Uus oli see, et
mõtlemine treeniti mudelisse RL-iga, selle pikkus muutus ülesande järgi
ja kasutaja ei näinud jälge. o1 AIME-tüüpi tulemus umbes 83% GPT-4o
13% vastu näitas, et järeldusaja arvutus (test-time compute) on omaette
skaala telg, treeningu kõrval.

**Tõenäoline:** Teised laborid ei kopeerinud o1 kaale, sest neid ei olnud.
Kopeeriti raam: "mudel mõtleb enne vastamist, mõtlemine on toode".
Iga labor täitis raami oma retseptiga. See on põhjus, miks harud
erinevad jälje nähtavuses, eelarve nupus ja litsentsis.

## 2. Kolm haru, kolm vastust samale küsimusele

Küsimus: kes kontrollib mõtlemispikkust ja kes näeb jälge?

| Haru | Näited | Jälg | Pikkuse nupp | Mida see tähendab hinnale |
|---|---|---|---|---|
| Varjatud | o1, o3, o4-mini | peidus, loendur näha | `reasoning_effort` low/medium/high | maksad tokenite eest, mida ei näe; eelarve on astmeline, mitte täpne |
| Nähtav | Gemini Flash Thinking, R1 | näha | nõrk või puudub | saad jälge lugeda ja distilleerida; pikkus võib laiali valguda |
| Hübriid | Claude 3.7+, Qwen3, Gemini 2.5 | osaliselt / kokkuvõte | `budget_tokens`, `thinkingBudget`, `enable_thinking` | ostad täpsust ühe päringu kaupa; saad mõtlemise ka välja lülitada |

**Fakt:** Nupud ei ole ühesugused. Claude: `budget_tokens`, uuemates
`effort` astmed. Gemini 2.5: `thinkingBudget`, 0 lülitab välja,
-1 on dünaamiline; Gemini 3: `thinkingLevel` astmed ja väljalülitamine
ei ole alati võimalik. Qwen3: `enable_thinking` pluss `/think` ja
`/no_think` tekstis. OpenAI: `reasoning.effort` minimal kuni high
(uuemates xhigh). Allikas:
https://derob98.github.io/ailmanac/docs/models/reasoning-models-compared/

**Fakt:** Hübriid on treeningu leping, mitte arhitektuuri kahvel.
Mudel näeb post-treeningus kahte sorti andmeid: mõtlemisspaniga ja
ilma, igaüks koos oma lüliti märgiga. Eraldaja (delimiter) mõtlemise ja
vastuse vahel teeb eelarve jõustatavaks: server loendab, lõikab ja
hindab spanis olevaid tokeneid. Allikas:
https://praveentn.live/learn/concepts/hybrid-reasoning-models

**Teooria:** Väike eelarve võib olla halvem kui null eelarvet. Mudel
alustab lahendusteed, mida ei jõua lõpetada. Seega nupp ei ole sujuv
kruvi: allpool läve peaks mõtlemine olema väljas, mitte väike.

## 3. Distillatsioon: kuidas mõtlemine levib

### 3.1 DeepSeek-R1

**Fakt:** R1 on 671B MoE, 37B aktiivset tokeni kohta, baas
DeepSeek-V3-Base. R1-Zero treeniti ainult RL-iga (GRPO), ilma SFT-ta:
AIME 2024 tõusis 15,6% pealt 77,9% peale ja vastuse pikkus kasvas
treeningus umbes 500 tokenilt 15 000 tokenini. Mudel õppis ise
kontrollima, taganema ja pikemalt mõtlema. Tootmis-R1 lisas neli
etappi loetavuse ja keele puhtuse jaoks.

**Fakt:** RL osa hind: 147 000 H800 GPU-tundi, umbes 294 000 dollarit
2 dollari GPU-tunni hinnaga. See on ainult reasoning-kiht. Baas V3
maksis umbes 2,788 miljonit H800 GPU-tundi, umbes 5,6 miljonit dollarit
sama hinnaga, ilma ebaõnnestunud katseteta. Reasoning lisas umbes 5%
baasi peale. Allikad: https://oss.report/models/deepseek-ai/DeepSeek-R1/
ja https://aimlrounds.com/tracks/papers/deepseek-r1/

**Fakt:** Distillatsioon: samad umbes 800 000 näidist (umbes 600k
reasoning, 200k muud) fine-tune'isid Qwen2.5 ja Llama mudeleid ainult
SFT-ga. R1-Distill-Qwen-32B: AIME 2024 72,6, MATH-500 94,3.
1,5B õpilane sai AIME 28,9. MIT litsents lubab R1 väljunditega teisi
mudeleid treenida. See on leviku mootor: õpetaja on kallis ja suur,
õpilased on odavad ja kõikjal.

### 3.2 s1: 1000 näidet ja üks sõna

**Fakt:** s1 (Stanford jt, jaanuar 2025) fine-tune'is Qwen2.5-32B
ainult 1000 hoolikalt valitud näitega, mille jäljed distilleeriti
Gemini 2.0 Flash Thinkingust. Treening: 26 minutit 16 H100 peal.
Budget forcing: kui mudel tahab lõpetada, lisatakse "Wait" ja
mõtlemine jätkub; kui eelarve täis, lõigatakse mõtlemine ära.
AIME24 tõusis 50% pealt 57% peale ainult pikema mõtlemisega ja
s1-32B ületas o1-preview'd võistlusmatemaatikas. Allikas:
https://aclanthology.org/2025.emnlp-main.1025.pdf

**Teooria:** s1 näitab, et reasoning ei ole ainult kaaludes. See on
ka dekodeerimise reegel. Üks sõna "Wait" ostab täpsust, kuni kõver
lameneb. Sama loogika elab nüüd tootjate eelarve nuppudes, ainult
paremini treenituna.

**Fakt, piir:** Distillatsiooni vaidlused (kes õppis kelle väljundist,
kas see oli lubatud) on pakis 05. Siin on tehniline pool: jälg on
andmestik ja andmestik on kopeeritav viisil, kuidas kaalud ei ole.

## 4. Hind ülesande kohta: arvutus ja näited

Valem, iga mudeli kohta:

```
hind ülesande kohta =
  (sisendtokenid x sisendhind + (mõtlemistokenid + vastusetokenid) x väljundhind) / 1 000 000
  jagatud õnnestumismääraga, kui tahad hinda lahendatud ülesande kohta
```

Mõtlemistokenid arvestatakse väljundhinna järgi ka siis, kui neid ei
näidata. Vahemälu (cache) odavdab sisendit, mõtlemist mitte.

### 4.1 Tokenihinnad, koos kuupäeva hoiatusega

| Mudel | Sisend $/1M | Väljund $/1M | Märkus |
|---|---|---|---|
| o1 | 15 | 60 | stabiilne hind |
| o3 | 2 | 8 | tootmishind pärast 2025-04; varasemad allikad annavad 10/40 või ekslikult 15/60 |
| o3-mini / o4-mini | 1,10 | 4,40 | |
| DeepSeek-R1 API | 0,55 | 2,19 | kaalud ka avatud, ise majutades hind on GPU hind |
| R1-Distill-Qwen-32B API | 0,18 | 0,18 | ühe trackeri tabel, august 2026 |
| Claude 3.7 Sonnet | 3 | 15 | mõtlemistokenid väljundhinna järgi |
| Gemini 2.5 Pro | 1,25 | 10 | ajatelje tabelist |

Allikad: https://apicostcalc.com/blog/deepseek-r1-vs-o1-o3-reasoning-cost.html
ja https://modelrefs.com/compare/deepseek-r1-vs-o3/ ja
https://subquery.ai/blog/2026-01-21-hidden-reasoning-tokens

**Fakt:** Hindade allikad lähevad lahku, sest hind muutus ja vanad
lehed ei uuene. o3 kohta leiab veebist vähemalt kolm paari: 15/60
(o1 hind, vale), 10/40 (vahepealne) ja 2/8 (tootmine). Iga arv vajab
lugemiskuupäeva, nagu loendused pakis 11.

### 4.2 Sama töökoormus, kolm mudelit

Näide ühe trackeri meetodiga: 10 000 päringut kuus, igaüks 1500
sisendtokenit ja 4000 väljundtokenit koos mõtlemisega.

| Mudel | Kuu hind |
|---|---|
| o1 | 2625 dollarit |
| o3 | 350 dollarit |
| DeepSeek-R1 | 95,85 dollarit |

Suhe o1 : R1 on umbes 27 korda, o3 : R1 umbes 3,7 korda, sama
tokeniarvu juures. Päriselus tokeniarv ei ole sama: R1 mõtleb
tüüpiliselt pikemalt kui o3-mini, üks audit annab 35–60% pikema
jälje, mis sööb osa hinnavahest. Allikad:
https://apicostcalc.com/blog/deepseek-r1-vs-o1-o3-reasoning-cost.html
ja https://www.aicostbench.com/compare/openai-o3-mini-vs-deepseek-r1-reasoning-tax/

### 4.3 ARC-AGI: äärmus, mis õpetab meetodit

**Fakt:** Sama o3-preview, sama 100 ülesannet, detsember 2024:
6 proovi ülesande kohta andis 75,7% ja umbes 26 dollarit ülesande
kohta; 1024 proovi andis 87,5% ja umbes 4560 dollarit ülesande
kohta. 172 korda arvutust ostis 11,8 protsendipunkti. Inimese
paneeli hind samas raamis umbes 17 dollarit ülesande kohta, teise
hinnanguga 2–5 dollarit. Tootmis-o3 aprillis 2025 oli teine
konfiguratsioon: ARC-AGI-1 41% low ja 53% medium, umbes 1,22 ja
2,52 dollarit ülesande kohta. Allikad:
https://understandingmachine.com/wiki/test-time-compute/ ja
https://www.itechguides.com/openais-o3-model-might-be-costlier-to-run-than-originally-estimated-but-production-o3-changed-the-story/

**Teooria:** Pealkirja number ilma eelarveta ei ole mõõtmine. ARC
juhtum on puhtaim tõend: mudel sama, ülesanded samad, ainult
proovide arv muutus ja tulemus muutus koos hinnaga. Iga reasoning
benchmark peaks kandma kolme arvu: skoor, mõtlemistokenid või
proovid, hind ülesande kohta.

**Fakt:** Hilisem võrdlus sama ARC-AGI-1 semi-private kogumi peal:
87,5% maksis detsembris 2024 umbes 4560 dollarit ülesande kohta ja
augustis 2026 ühe trackeri järgi 0,30 dollarit (Grok 4.6). Langus
umbes 15 200 korda, millest riistvara seletab selle analüüsi järgi
kõige rohkem 35 korda; ülejäänu on tarkvara, peamiselt otsus mitte
proovida tuhat korda. Allikas:
https://r40.io/blog/arc-agi-verified-cost-per-task-price-step/

### 4.4 Mõõdetud koodiülesanded 2026

Üks mõõtmine, 175 ühefails Pythoni ülesannet, üks korduskatse
veateatega, november 2026:

| Seade | Täpsus | Jooksu hind |
|---|---|---|
| Qwen3.8-27B, mõtlemine väljas | 73,1% | 0,27 dollarit |
| Qwen3.8-27B, mõtlemine sees | 78,9% | 7,02 dollarit |
| Qwen3.6-35B-A3B, väljas / sees | 78,3% / 82,3% | 0,16 / 1,27 dollarit |
| Gemini 4 Neon, vaikimisi mõtlemine | 99,4%, kordusega 100% | 9,87 dollarit |
| Claude Opus 5.5 | 98,3%, kordusega 100% | 2,61 dollarit |

**Fakt:** Qwen3.8 mõtlemine maksis 26 korda rohkem ja andis +5,7
punkti; 42 katset 247-st kasutas kogu 32 768 tokeni eelarve ja
41 neist ei kirjutanud üldse koodi. Gemini 4 Neon väljundist 91,5%
oli mõtlemine; sama 100% lõpptulemus maksis 3,8 korda rohkem kui
Claude Opus 5.5. Allikas: https://www.tokenwatt.io/llm-reasoning-efficiency.html

**Teooria:** Eelarve lagi ei tee mudelit odavaks ega targaks, kui
mudel ei oska eelarve sees lõpetada. Lagi piirab kahju, mitte ei
loo lahendust. Peatumisoskus on omaette treenitav omadus.

## 5. Mõtlemispikkus ja ülemõtlemine

**Fakt:** Põhimatemaatika benchmark 53 mudeliga: reasoning mudelid
tootsid umbes 18 korda rohkem tokeneid kui tavamudelid, mõnikord
madalama täpsusega; tokeni piiranguga kukkus täpsus umbes 28%.
GPT-5 ja o-seeria ei saanud low pealt medium ja high peale minnes
selles kogumis täpsust juurde. Allikas: https://arxiv.org/html/2507.04023v2

**Fakt:** Täpsus mõtlemispikkuse vastu on tagurpidi U: keskmise
raskusega ülesannetel aitab mõtlemine punktini, siis tulemus langeb,
sest mudel vahetab õige vastuse valeks (flip). Optimaalne pikkus
sõltub ülesande raskusest; ühtne eelarve kõigile on raiskamine.
Allikas: https://arxiv.org/html/2604.10739

**Tõenäoline:** Põhjus on treeningu tasu kuju. RL tasustab õiget
vastust, pikkust ei karista peaaegu üldse. Mudel õpib, et põhjalikkus
võidab alati. Lihtsa küsimuse peal tähendab see 13 lahenduskatset
ühe vastuse jaoks.

**Fakt:** Agentide sessioonides ei ole mõtlemine suurim kulu. Iga
käik saadab vestluse uuesti, seega käikude arv ja vahemälu loevad
rohkem kui ühe vastuse mõtlemispikkus. Ühes mõõtmises: 86,5 käiku
ülesande kohta ilma adapterita, 33 käiku adapteriga, hind
lahendatud ülesande kohta 0,63 versus 0,27 dollarit. Allikas:
https://www.tokenwatt.io/llm-reasoning-efficiency.html

## 6. Mudelite kaardid (lühivorm)

| Nimi | Firma | Riik | Release | Parameetrid | Juurdepääs | Huvitav omadus | Staatus |
|---|---|---|---|---|---|---|---|
| o1 | OpenAI | USA | 2024-09-12 preview | avaldamata | closed, jälg peidus | esimene RL-mõtlemine tootena | asendatud |
| o3 | OpenAI | USA | 2025-04-16 | avaldamata | closed | ARC äärmus, siis odav tootmine 2/8 | pensionil 2026-12-11 ühe trackeri järgi |
| DeepSeek-R1 | DeepSeek | Hiina | 2025-01-20 | 671B, 37B aktiivne | MIT kaalud | puhas RL R1-Zero, distillatsioon lubatud | elus, järglased olemas |
| Claude 3.7 Sonnet | Anthropic | USA | 2025-02-24 | avaldamata | closed | esimene suur hübriid, eelarve 128k | asendatud |
| Gemini 2.5 Pro | Google | USA | 2025-03-25 | avaldamata | closed | thinkingBudget nupp, 1M kontekst | asendatud |
| Qwen3-235B-A22B | Alibaba | Hiina | 2025-04 | 235B, 22B aktiivne | Apache-2.0 | hübriid avatud kaaludes, AIME 2025 81,5% mõtlemisega | elus |
| s1-32B | Stanford jt | USA | 2025-01 | 32B, Qwen2.5 baas | avatud | 1000 näidet, budget forcing, "Wait" | uurimus |

## 7. Detsembri 2026 uudiste kontroll

**Fakt:** Uus huvitava omadusega reasoning mudel järjekorda: Dhir 5B
MoE Think (ZenteiQ, Bengaluru, India, 2026-12-10/11). 5,09B
parameetrit, 1,79B aktiivset, Apache-2.0, inglise pluss kümme India
keelt, oma tokenizer 131 072, treenitud MaxText/JAX TPU v6e peal,
GGUF Q4_K_M 3,13 GiB. Tootja numbrid mõtlemisrežiimis: GSM8K 89,46,
MGSM Bengali 73,6. Huvitav omadus: suveräänne reasoning väikeses
MoE-s, mis mahub oma seadmesse. Kaart vajab algallika kontrolli.
Allikas:
https://feedsmonitor.com/article/dhir-5b-moe-think-gguf-on-your-own-device-a-3-13-gib-indic-reasoning-04333fef01

## 8. Kuumad leiud

1. **Fakt:** Hind on ülesande, mitte tokeni hind. Sama töö: o1
   2625, o3 350, R1 95,85 dollarit kuus 10 000 päringu näites.
   Miks oluline: tokenihindade tabelid valetavad vaikimisi, sest
   mõtlemispikkus erineb mudeliti.
2. **Fakt:** ARC-AGI sama mudel: 26 dollarit ülesande kohta 75,7%,
   4560 dollarit 87,5%. Miks oluline: skoor ilma eelarveta ei ole
   mõõtmine, see on pool mõõtmisest.
3. **Fakt:** R1 reasoning kiht maksis umbes 294 000 dollarit GPU
   aega, umbes 5% baasi peale, ja MIT lubas distillatsiooni.
   Miks oluline: mõtlemine levib jälgede kaudu odavamalt kui
   kaalude kaudu.
4. **Fakt:** 1000 näidet ja sõna "Wait" tõstsid AIME24 50% pealt
   57% peale (s1). Miks oluline: osa reasoningust on dekodeerimise
   reegel, mitte salajane arhitektuur.
5. **Fakt:** Ülemõtlemine mõõdetud: umbes 18 korda rohkem tokeneid
   lihtsal matemaatikal, mõnikord madalam täpsus; Qwen3.8
   mõtlemine 26 korda kallim +5,7 punkti eest ühes mõõtmises.
   Miks oluline: peatumine on järgmine konkurentsiväli, mitte
   pikem mõtlemine.
6. **Teooria:** Hübriid võidab eraldi reasoning mudeli, sest
   eelarve saab valida päringu kaupa. Aga väike eelarve alla läve
   on halvem kui null. Miks oluline: nupu kuju on tooteotsus,
   mille vale asend maksab mõlemat, raha ja täpsust.

## 9. Avatud augud järjekorda

- Eesti keele reasoning hind: sama ülesandekogum eesti ja inglise
  keeles, mõtlemistokenid ja hind lahendatud ülesande kohta.
  Tokenizeri maks pakist 12 peaks siin võimenduma.
- Paralleelne proovimine versus järjestikune mõtlemine: kumb ostab
  täpsust odavamalt, ülesandetüübi kaupa.
- Dhir 5B MoE Think kaart algallikatest.
- Peatumistreening: millised laborid karistavad pikkust RL tasus
  ja kas see on avalikult mõõdetav.
