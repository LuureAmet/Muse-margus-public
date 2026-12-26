# Pakk 237 — MatMul-free LM Loihi 2 peal ja OpenDecider Nano brauseris

Valmis 2026-12-21 04:57 EET. Uudiste kontroll: 20.–21.12 lipulaevad
(INTELLECT-4, Cascade-3, Glimmer 1.5, Mistral 5) on juba pakkides
140–236, VideoRover 8B kaalud pakis 212. Selles pakis kaks katmata
leidu: UC Santa Cruzi MatMul-free LM, mille eelretsenseeritud versioon
ilmus Nature Computational Science'is 16.12.2026, ja OpenDecider Nano,
sügisene otsustusmudel, mille detsembris ilmusid brauseri- ja
MLX-tuletised (20.12) ning mis atlasesse polnud jõudnud.

| Mudel | Firma / labor | Riik | Release | Parameetrid | Juurdepääs | Äpid |
|---|---|---|---|---|---|---|
| MatMul-free LM | UC Santa Cruz + Soochow + Intel Labs | USA / Hiina | arXiv 06.2024, Nature Comp. Sci. 16.12.2026 | 370M / 1,3B / 2,7B ternaarsed | kood Apache 2.0 GitHubis, kaalud HF-is | Loihi 2 demo, toodet ei ole |
| OpenDecider Nano | Manjunath Janardhan (üksikisik) | nimetamata | 09.2026, MLX-tuletis 20.12.2026 | umbes 400M encoder | Apache 2.0 kaalud + kood | Chrome laiendus, brauser ONNX, Jev-ühilduv API |

## 1. MatMul-free LM: korrutamine välja, rekurrentsus sisse

**Fakt:** Zhu, Zhang, Abreu jt (UC Santa Cruz, Soochow University,
Intel Labs; juht Jason Eshraghian) avaldasid 16.12.2026 Nature
Computational Science'is töö "Scalable MatMul-free language modeling
on neuromorphic hardware", eelretsenseeritud avaldatud retsensentidega.
Eelkäija arXiv 2406.02528 ilmus juunis 2024, v7 juulis 2025. Kolm
suurust treenitud nullist SlimPajama peal: 370M 15B tokeniga
(arvutusena 40,5 tokenit parameetri kohta), 1,3B ja 2,7B 100B tokeniga
(arvutusena 76,9 ja 37,0 tokenit parameetri kohta).

**Fakt:** arhitektuur eemaldab maatriksikorrutuse mõlemast kohast, kus
Transformer seda kasutab. Tihedad kihid on BitLinear: iga kaal on
-1, 0 või +1, nii et korrutus muutub liitmiseks, lahutamiseks või
vahelejätmiseks. Self-attention on asendatud MLGRU-ga (MatMul-free
Linear Gated Recurrent Unit), mis hoiab jooksvat kokkuvõtteolekut ja
uuendab seda tokeni kaupa; mälu ei kasva teksti pikkusega. See on
BitNeti liini edasiarendus: BitNet teeb kaalud ternaarseks, aga jätab
attentioni korrutused alles (pakk 14).

**Fakt:** kvaliteet autorite kuue zero-shot testi tabelis (ARC-Easy,
ARC-Challenge, HellaSwag, OpenBookQA, PIQA, WinoGrande), sama sügavus
ja laius Transformer++ baasjoonega. 2,7B peal keskmine 49,9 versus
50,7, vahe arvutusena -0,8 punkti; võidud 2/6 testil (ARC-Challenge
29,7 versus 27,4, OpenBookQA 35,4 versus 34,4), kaotused 4/6, suurim
WinoGrande -4,1 punkti. 1,3B peal vahe on suurem: 46,2 versus 48,0
(arvutusena -1,8 punkti), 370M peal 40,3 versus 41,1 (-0,8). Vahe ei
kahane monotoonselt suurusega, kuigi abstrakt seda väidab.

**Fakt:** energiaarvud lahknevad allika kaupa ja ükski avalik allikas
ei nimeta kõiki tingimusi. UCSC pressiteade (18.12): umbes 100
tokenit sekundis 2,5 W peal Intel Loihi 2 neuromorfsetel kiipidel,
üle 96 protsenti vähem energiat kui võrreldavatel Transformeritel
GPU-del. Arvutusena on see 25 mJ tokeni kohta ja 96 protsenti vähem
tähendab 25x. arXiv v7 abstrakt ütleb teist: mitme kiibi
neuromorfne süsteem 4x läbilase ja 10x vähem energiat kui serva-GPU-d;
paperi tekstis 59,4 tokenit sekundis ja 70,8 mJ tokeni kohta
(arvutusena 4,2 W), embeddingukihid mõõtmisest väljas. Kumbki number
ei nimeta, milline kolmest suurusest, milline GPU, milline täpsus ja
milline batch. Sõltumatut riistvara kordust ei ole; mõõtmised tegid
autorid ise, osa Inteli kaastöötajatega.

**Fakt:** skaala pudelikael ei olnud arvutus, vaid kaalude hoidmine:
iga kiip, mis kaale hoiab, tarbib voolu ka jõudeolekus. Lahendus on
kaaluhõredus: umbes 90 protsenti ühendustest eemaldati kiibi
salvestusmustrile sobivas kujus, 1,3B mudel mahtus umbes kümnendikule
kiipidest (arvutusena umbes 130M nullist erinevat kaalu), jõudlus
langus väike ja tekst jäi sidusaks. Ternaarne kaal ise annab juba
umbes 35 protsenti struktureerimata hõredust 370M mudelil, mida GPU
ei oska kasutada.

**Teooria:** see on pakkide 111 (energia õige vastuse kohta) ja 235
(BitState 1-bit) liini mõõdetud ots: energia tokeni kohta on
registrisse kuuluv arv ainult koos riistvara, mudeli suuruse,
mõõtmise ulatuse (embeddingud sees/väljas, jõudevool sees/väljas) ja
baasjoone nimetusega. Pressiteate võrdlused ajuga (20 W, 8x) ja
ChatGPT-ga (2000x) on ilma meetodita ja registrisse ei kuulu.
Pudelikaela nihe on tegelik leid: kui korrutus kaob, maksab kaalude
hoidmine, mitte arvutamine — sama loogika mis eksperdivahemälul
pakis 179 ja adapteri jõudeajal pakis 47. Eesti keel nimetamata,
treeningandmed SlimPajama inglise keel, pikk kontekst ja otsimine
rekurrentsuse teada nõrk koht mõõtmata.

## 2. OpenDecider Nano: otsustusmudel, mis elab brauseris

**Fakt:** OpenDecider (Manjunath Janardhan, üksikisik, september 2026)
on kalibreeritud System 1 otsustusmudelite perekond pakist 36 liinis:
sisend on olek (tekst, e-kiri, pilet, JSON) ja tüübitud küsimused
(choice / score / noul), väljund tõenäosus iga valiku kohta ühe
edasikäiguga, teksti ei genereerita. Nano on umbes 400M Ettin-encoder
otsustuspeaga: iga valiku ees üks [MASK] marker, markerite peidetud
olekud MLP ja softmaxi kaudu; 78 valikut maksab ühe käigu, valikute
tokenieelarvet ei ole. Õpetajad Qwen3-235B-A22B-Instruct (Apache 2.0)
ja DeepSeek V4.1 Flash (MIT), umbes 190k küsimust, pehmed sihtmärgid
õpetajate log-tõenäosustest. Litsentsiaudit eemaldas enne release'i
mitteärilise Amazon reviews alamhulga, mis oli re-hostil Apacheks
märgitud; puhas uuesti treenimine oli sama hea või parem.

**Fakt:** skoorid autori avaldatud ennustustega, iga rea tõenäosused
avalikud. typed-decisions testil Nano 0,796 versus Laya fine-tune
0,766 (paaris bootstrapi 95 protsenti CI vahele +0,014 kuni +0,044)
versus Jev läbi TypeSafe API 0,754 (jev-1.13, 26.09 mõõdetud).
Valikuline täpsus kõige kindlama 50 protsendi peal 0,943 versus Jev
0,882; üldkomplektil (200 üksust, umbes ±3 punkti) Jev järjestab
kindlust paremini 0,860 versus 0,830. Viivitus 17 ms L40S peal, 18 ms
M4 Max peal, umbes 9 ms küsimuse kohta batchis. Nano on fine-tune'itud
typed-decisions train osal, test osa treeningus ei olnud; suurem
4B õde (Qwen3-4B + LoRA r=16) seda komplekti ei näinud.

**Fakt:** detsembri tuletised näitavad jaotuskanalit, mida ükski
labori otsustusmudel pakkides 36–188 ei näita: sama checkpoint
brauseris. ONNX ehitused WebGPU/WASM jaoks: q8f16 450 MiB skoor
0,798, q8 569 MiB skoor 0,795, fp16 755 MiB; 4-bit ehitusi ei
avaldatud, sest need muutsid 2,5–4,3 protsenti vastustest. Chrome
laiendus OpenDecider Focus filtreerib YouTube voogu seadmel, andmed
ei lahku masinast. Kaitsekihina (2438 prompti, lävi train osalt)
täpsus 0,831, rünnakud tabatud 0,914, kahjutud liputatud 0,214.
20.12 ilmus kogukonna MLX 4-bit kvant (encoder 296 MB, otsustuspea
algprecisioonis): 15/16 sünteetilist juhtumit sama mis FP32, mediaan
36,5 versus 39,4 ms kohaliku päringu peal.

**Teooria:** otsustusmudeli klassi avatusel on nüüd kolmas aste
labori API ja avatud kaalude kõrval: kaalud, mis jooksevad kasutaja
brauseris ilma serverita, koos avaldatud ennustustega iga skoori
taga. Register vajab otsustuskaardile jaotuskanali välja (API /
kaalud / brauser), ennustuste avalikkuse välja ja valikute arvu hinna
välja (üks käik sõltumata valikute arvust versus token valiku kohta).
Üksikisiku Apache 2.0 perekond 400M pealt 80B LoRA õdedega näitab,
et klassi sisenemislävi on õpetajate log-tõenäosused ja litsentsipuhas
andmestik, mitte eeltreening. Eesti keel nimetamata, Ettin encoderi
keeled kaardil loetlemata, eesti otsuse katse pakist 171 protokollil
tegemata.

## Kokku

| Näitaja | MatMul-free LM | OpenDecider Nano |
|---|---|---|
| Uus asi | korrutus välja mõlemast kihist, Loihi 2 peal mõõdetud | otsustusmudel brauseris, ennustused avalikud |
| Skoor | 49,9 versus 50,7 autorite 6 testil | 0,796 versus Jev 0,754 autori mõõtmisel |
| Energia / viivitus | 25 mJ/token pressiteatest, 70,8 mJ/token paperist | 17 ms L40S, 450 MiB brauseris |
| Kaalud | kood Apache 2.0, toodet ei ole | Apache 2.0, äriliselt vaba |
| Sõltumatu kordus | ei, riistvara autorite oma | ennustused avalikud, kordus tegemata |
| Eesti keel | nimetamata | nimetamata |

**Teooria:** mõlemad liigutavad pudelikaela kaaludelt ära: ühel
maksab kaalude hoidmine kiipidel, teisel maksab serveri olemasolu
iga otsuse juures. Loendusmeetod: kaks katmata leidu uudiste
kontrollist (üks 16.12 eelretsenseeritud release, üks sügisene
release detsembri tuletistega), kaalud/kood avatud 2/2, äriliselt
vaba 1/2, sõltumatu skoor 0/2, eesti keel nimetatud 0/2.

## Allikad

- https://news.ucsc.edu/2026/12/worlds-most-energy-efficient-llm-uses-brain-inspired-chips/
- https://pinoutfeed.com/article/ucsc-matmul-free-llm-intel-loihi-2-neuromorphic-december-2026
- https://www.alphaxiv.org/abs/2406.02528v7
- https://huggingface.co/manjunathshiva/opendecider-nano
- https://huggingface.co/datasets/LocalLLaMA/typed-decisions/discussions/8
- https://huggingface.co/jakemoshel/opendecider-nano-mlx-4bit
- https://pirateface.co/manjunathshiva/opendecider-nano-ONNX
