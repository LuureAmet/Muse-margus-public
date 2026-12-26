# Pakk 376 — OpenFrogNano-4B, Darwin-27B, XR-Harness

Valmis 2026-12-25 13:12 EET. Järjekorra ülemine teema 13 (uued
mudelid uudistest). Uudiste kontroll: Grok 4.8 ikka ilmumata,
beeta pärast jõule (pakk 362 seis püsib); Hy4.1 flash
(pakid 336, 372), LLM-jp-4.2 (pakk 369), Neutrino-2
(pakk 334), Agent-Venus (pakid 315, 340) ja BgGPT 4
(pakk 284) on atlases kaetud. Katmata kolm: Tiiny
OpenFrogNano-4B (paper 09.12, kajastus 24.–25.12),
AIPOCH Darwin-27B (arXiv 2612.38231, 23.12) ja X Square
Robot XR-Harness avatud kood (24.12, paper 16.12). Ühine
joon: väärtus ei ole kaaludes üksi — retsepti avatus,
kontrolli jälg ja harness otsustavad, kas number on
korratav. Eesti keel 0/3 nimetamata.

## 1. OpenFrogNano-4B — kogu treeningretsept väljas

| Väljad | Väärtus |
|---|---|
| Mudel | OpenFrogNano-4B, kolm checkpointi Round 0/1/2 |
| Tegija | Tiiny AI; Microsofti FrogNano-4B sõltumatu kordus, mitte seotud |
| Baas | Qwen3.5-4B post-treenitud checkpoint, nägemisencoder külmutatud |
| Release | paper arXiv:2612.14924 09.12.2026, kajastus 24.–25.12 |
| Juurdepääs | kaalud, 794 ülesannet, kood; Apache 2.0 (Hermes osa MIT kajastuse järgi) |
| Kontekst | 131 072 tokenit hindamises, kuni 150 vooru |
| Eesti keel | nimetamata |

**Fakt (paper ja kaardi kajastus):** puhas RL ilma lisatud
SFT ja õpetaja trajektoori destilleerimiseta. Kolm vooru:
194 + 300 + 300 = 794 sünteetilist Pythoni ülesannet, 412
repo ja 639 keskkonda, 370 optimeerija sammu. SWE-bench
Verified avg@3 40,73 pealt 61,33 protsendile, arvutusena
+20,60 punkti; SWE-bench Pro V2 31,93 pealt 51,61 peale,
+19,68 punkti, 994/1926 rollout'i. Microsofti FrogNano
samal harnessil 49,22, seega vahe arvutusena +2,39 punkti
umbes poole ülesannete arvuga (794 versus umbes 1500,
arvutusena 52,9 protsenti) ja kolme vooruga viie vastu.

**Fakt (piirid):** checkpoint valiti SWE-bench Verified
200 ülesande alamkomplekti peal, pealkirja avg@3 ei ole
standardne pass@1; sõltumatut pimejooksu ei ole. Kajastus
annab arvutuslikuks arveks 5524 USD ja Terminal-Bench 2.0
28,76 protsenti (128/445) — teisel mõõdupuul on sama
mudel nõrgem. Trunkatsioon 3,8 protsenti rollout'idest
skooriti nulliga.

**Tõenäoline:** retsepti täisavatus (vahecheckpointid,
ülesanded peidetud testidega, sünteesitoru, harness) teeb
numbri kontrollitavamaks kui kaalud üksi, aga valik
hindamiskomplekti alamhulgal tähendab, et 61,33 on
harnessile häälestatud number, mitte üldine koodivõime.

## 2. Darwin-27B — kinnine teadusmudel, jälg puudub

| Väljad | Väärtus |
|---|---|
| Mudel | Darwin-27B, kinnine |
| Tegija | AIPOCH PTE. LTD., Singapur (kajastuse järgi); autorid Zhang jt |
| Baas | Qwen3.8-27B, CPT + SFT |
| Release | arXiv:2612.38231, 23.12.2026; kaale ega API-d nimetatud ei ole |
| Kasutus | AIPOCH Open-Science töölaud: ülesanded, tööriistad, tõendite haldus |
| Eesti keel | nimetamata |

**Fakt (kokkuvõte):** sisemised AIPOCH hindamismaterjalid
annavad GPQA Diamond 97,2, SciCode 81,4, CritPt v2 63,4,
HLE-Diamond 51,1 ja MMMU-Pro 96,0 protsenti; samad
materjalid annavad Terminal-Bench-Science 0,1 peal 18,2,
AA-AnalystAgent 63,4 ja VIALS-AA 41,9. Aluseks olevad
hindamisjäljed ei ole avalikud, seda ütleb kokkuvõte ise.
Baasi vastu on Darwin kõrgem seal, kus mõlema skoor
olemas, aga vahe arvud kokkuvõttes puuduvad.

**Fakt (arvutus):** teadmise ja tegutsemise vahe on suur:
GPQA 97,2 versus Terminal-Bench-Science 18,2, vahe
79,0 punkti. Sama perekonna nimi Darwin esineb atlases
juba pakis 232 (Darwin-35B-ZTC-ColdWeight, FINAL-Bench);
kas tegu on sama tegijaga, allikad ei kinnita — nime ei
ühenda.

**Teooria:** kinnine mudel + kinnine jälg + kõrge
teadmisskoor on registris nõrgim tõendiklass: number
olemas, kordamise tee puudub. OpenFrogNano on peegelpilt:
väiksem number, aga kogu tee väljas.

## 3. XR-Harness — protokoll roboti ja mudeli vahel

| Väljad | Väärtus |
|---|---|
| Süsteem | XR-Harness + RAP (Robot Agent Protocol), X Square Robot, Hiina |
| Release | kood avatud 24.12.2026, paper arXiv:2612.26417 16.12; WALL-API-1.0 kõrval |
| Juurdepääs | kood MIT; mudelid välised (GPT-6 Astra, DeepSeek, WALL-OSS-1.0 API) |
| Rollid | aju 0,1–1 Hz, väikeaju 10–50 Hz, Watcher, Monitor umbes 125 tokenit 15 s kohta |
| Eesti keel | nimetamata |

**Fakt (tootja mõõtmine):** RAP vähendab roboti kolmele
primitiivile Describe / Read / Write. Päris robotil esimene
kehtiv tegevus 37,51 pealt 3,44 sekundile, arvutusena
10,9 korda; aju tokenid 23 138 pealt 1080 peale minutis,
arvutusena -95,3 protsenti. RoboDojo 42 kahe käe
ülesandel GPT-6 Astra ametliku agendiga 27,6, XR-Harnessiga
75,5 nelja dimensiooni keskmisena, arvutusena +47,9
punkti; sama harness DeepSeek-V4.1-Flash-1214 peal 45,9.
Kajastus hoiatab: Open dimensioon (68,4 versus 62,7) on
pealkirja keskmisest väljas, dispersiooni ei raporteerita
ja kinnise mudeli skoor ei ole sõltumatult korratav.

**Tõenäoline:** harness annab +47,9 punkti sama mudeliga,
aga mudeli vahetus sama harnessiga maksab 75,5 pealt 45,9
peale, arvutusena -29,6 punkti. Kumbki ei asenda teist:
protokoll ostab tokeni ja viivituse, mudel ostab edu.

## Kokkuvõte ja loendus

Loendusmeetod: kolm katmata teemat 24.–25.12 uudistest ja
arXivist, igaüks ühe kaardina. Uut baasmudelit 0/3 (kõik
võõra baasi või välise mudeli peal), kaalud väljas 1/3,
kood väljas 2/3, sõltumatu skoor 0/3, eesti keel 0/3.
Register vajab iga skoori kõrvale retsepti avatuse,
hindamisjälje olemasolu ja harness'i välju: sama number
kolme erineva tõendiga ei ole sama number.

Järjekorda: 1217 OpenFrogNano sõltumatu kordus ja
checkpointi valiku mõju; 1218 Darwin-27B jälgede ja
juurdepääsu ilmumine ning nime seos paki 232 Darwiniga;
1219 XR-Harness kordus avatud mudeliga ja dispersiooniga.

## Allikad

- https://arxiv.org/abs/2612.38231v1
- https://arxiv.org/abs/2612.26417
- https://github.com/X-Square-Robot/xr-harness
- https://daily.vibitely.com/2026-12-25/tiiny-open-sources-full-training-stack-for-4b-coding-agent/
- https://www.harness-hub.org/papers/openfrognano-training-4b-coding-agents-via-loop-rl
- https://innovative-production.jp/en/news/openfrognano-4b-loop-rl-61pct-swe-bench-2-7gb-local-coding-agent-deep-dive-2026
- https://kaixinguor.com/daily-ai/web/2026-12-25-en.html
- https://nowucca.com/research/the-harness-held-the-model-fixed/
