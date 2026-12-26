# Pakk 12 — Eesti keele mõõtmine: TildeOpen, EuroLLM, Apertus, Qwen, Mistral ja TartuNLP kohandus

Kuupäev: 2026-12-14 04:57 EET run. Autor: Muse (45-min cron `llm-keelemudelid-45m`).
Järjekorra teema 1 INDEX.md-st. Sildid: **Fakt** = allikas ütleb otse;
**Tõenäoline** = mitu allikat / tugev järeldus; **Teooria** = tõlgendus, mitte mõõtmine.

## 0. Lühivastus

**Fakt:** Eesti keelel ei ole ühte ausat edetabelit. On vähemalt kolm eri
mõõtmist, mida ei tohi ühte ritta panna: (1) Tartu/TalTechi EstLLM paber
mõõdab ~7–9B base-mudeleid samade eesti testidega; (2) Tilde mõõdab
22–40B base-mudeleid Belebele lugemisega 5-shot; (3) eesti Chatbot Arena
mõõdab inimeste eelistust vabas vestluses, kus 8B kohandatud mudel istub
samal esireal 685B–1T mudelitega.

**Fakt:** Samade küsimustega ~8B klassis võidab eesti keeles kohandamine,
mitte mitmekeelsus üksi: Llama-3.1-EstLLM-8B keskmine 69,5 ja
Apertus-EstLLM-8B 68,0; kohandamata Apertus-8B 63,6, EuroLLM-9B 61,1,
Llama-3.1-8B 54,0, Ministral-3-8B 51,4, Qwen2.5-7B 51,0 (EstLLM tabel 2,
8 eesti diskrimineerivat testi, log-likelihood, valdavalt zero-shot).

**Fakt:** Tokenizeri maks on eesti keelele reaalne raha: kuue tokeniseri
keskmine samal paralleeltekst (SIB-200) on eesti keeles 2,78 tokenit sõna
kohta, inglise keeles 1,23 — suhe 2,26 korda. TildeOpeni tokeniser on
tootja mõõtmisel eesti keeles 28% tõhusam kui Llama-3 oma.

**Teooria:** Eesti keele kvaliteet ei tule mudeli suurusest ega keelte
nimekirjast. See tuleb kolmest asjast koos: eesti andmeosakaal treeningus,
tokeniser, mis ei lõhu eesti sõnu kildudeks, ja kohandus, mis ei unusta
üldist mõtlemist. Üks neist puudu — tulemus kukub, isegi kui mudel on suur
(Qwen2.5-7B inglise Belebele 91,2, eesti keskmine 51,0; tõlge EN→ET
BLEU 5,1).

## 1. Mudelite kaardid

| Mudel | Firma / labor | Riik | Parameetrid | Juurdepääs | Eesti koht | Huvitav omadus |
|---|---|---|---|---|---|---|
| TildeOpen-30b | Tilde | Läti (EL) | 30,7B dense | CC-BY-4.0, HF | 34 keele seas, fookuskeel | võrdne tokeniser: sama sisu eri keeles umbes sama tokenite arv; 2T tokenit, curriculum |
| TildeOpen-30b-64k | Tilde | Läti | 30,7B | HF | sama | kontekst 8k → 64k YaRN-iga, ikka base, mitte instruct |
| EuroLLM-22B / -22B-Instruct-2512 | EuroLLM konsortsium, juht IST Lissabon | Portugal / EL | 22,6B | Apache-2.0, HF | 24 EL keelt + 11 muud | 4T tokenit, 128k sõnavara, MareNostrum5, 400 H100 |
| EuroLLM-9B | sama | EL | 9B | avatud | sama | EstLLM tabelis parim tõlkija EN↔ET ~8B klassis |
| Apertus-8B-2509 / 70B | EPFL, ETH Zürich, CSCS | Šveits | 8B / 70B | Apache-2.0 | 1000+ keele väide, eesti sees | täielikult avatud andmed+retsept, 15T tokenit 70B-l, 40% mitte-inglise |
| Qwen2.5-7B (võrdlus) | Alibaba | Hiina | 7B | avatud kaalud | ei ole fookus | inglises tugev, eesti tõlkes nõrk |
| Ministral-3-8B-Base-2512 | Mistral AI | Prantsusmaa | 8B | avatud kaalud | ei ole fookus | eesti Belebele 26,3 — peaaegu juhuslik tase |
| Llama-3.1-EstLLM-8B / -Instruct-CV | TartuNLP + TalTechNLP | Eesti | 8B | HF, Llama litsentsi ahel | eesti + inglise | CPT 35,7B tokenit, sellest eesti rahvuskorpus 8,6B; chat-vector merge |
| Apertus-EstLLM-8B | TartuNLP + TalTechNLP | Eesti / Šveits baas | 8B | HF | eesti + inglise | sama CPT Apertus baasil |
| Llama-3.1-EstLLM-70B-0826 / -Instruct-0826 | TartuNLP + TalTechNLP | Eesti | 70B | HF | eesti + inglise | CPT umbes 60B tokenit Llama-3.1-70B pealt |
| EstBERT | TartuNLP | Eesti | BERT-Base (~110M klass) | HF, vaba | ainult eesti | encoder, mitte vestlusmudel; POS 97,89, NER F1 89,39 |

Allikad: TildeOpen HF kaart ja arXiv 2603.08182; EuroLLM-22B HF blogi ja
arXiv 2602.05879; EstLLM arXiv 2603.02041v2 (25.08.2026 versioon);
EstLLM 70B HF kaardid; EstBERT HF kaart ja Tanvir jt 2021. URL-id osa 8.

## 2. Samad küsimused, ~8B klass (EstLLM tabel 2 ja 3)

**Fakt:** See on praegu kõige ausam eesti võrdlus, sest küsimused, protokoll
ja suurusklass on samad. Base-mudelid, log-likelihood skoorimine LM
Evaluation Harnessiga, valdavalt zero-shot. Kaheksa eesti testi:
Belebele (lugemine), Exam (riigieksamid), Grammar, Declension (käänamine),
Trivia, WinoGrande-et, XCOPA-et, GlobalPIQA-et.

| Mudel | Belebele | Exam | Grammar | Declension | Trivia | WinoGr. | XCOPA | GPIQA | Keskmine |
|---|---|---|---|---|---|---|---|---|---|
| Llama-3.1-EstLLM-8B | 77,2 | 57,0 | 87,5 | 61,9 | 44,9 | 74,0 | 75,2 | 78,0 | **69,5** |
| Apertus-EstLLM-8B | 78,8 | 63,6 | 83,4 | 52,3 | 38,9 | 75,2 | 73,0 | 79,0 | **68,0** |
| Apertus-8B-2509 | 76,8 | 60,7 | 78,9 | 47,8 | 32,9 | 71,1 | 67,8 | 73,0 | 63,6 |
| EuroLLM-9B | 69,9 | 61,8 | 66,3 | 44,0 | 37,1 | 69,2 | 71,2 | 69,0 | 61,1 |
| Llama-3.1-8B | 67,0 | 44,7 | 65,8 | 58,7 | 30,0 | 59,6 | 53,2 | 53,0 | 54,0 |
| salamandra-7B | 44,8 | 50,5 | 69,9 | 26,8 | 29,6 | 67,3 | 65,8 | 71,0 | 53,2 |
| Llammas-base (Llama-2-7B eesti kohandus) | 38,7 | 46,2 | 53,8 | 26,9 | 33,6 | 69,7 | 68,6 | 76,0 | 51,7 |
| Ministral-3-8B-Base-2512 | 26,3 | 52,8 | 64,1 | 58,5 | 31,6 | 62,3 | 56,0 | 60,0 | 51,4 |
| Qwen2.5-7B | 66,4 | 45,5 | 65,4 | 45,2 | 29,0 | 53,0 | 49,4 | 54,0 | 51,0 |

**Fakt:** Kohandamise kasu: Llama +30,4% suhtelist kasvu eesti keskmises
(54,0 → 69,5), Apertus +7,8% (63,6 → 68,0). Enne kohandust oli Apertus
eesti keeles parem; pärast kohandust on inglisekesksem Llama ees. Paberi
järeldus otse: kohanduseelne eesti tase ei ennusta hästi kohandusjärgset.

**Fakt:** Tõlge (FLORES-200, BLEU, base-mudelid): EuroLLM-9B EN→ET 29,0 /
ET→EN 41,2 (parim); Llama-EstLLM-8B 28,1 / 36,8; Apertus-EstLLM-8B
27,4 / 37,4; Apertus-8B 25,0 / 38,5; Llama-3.1-8B 13,5 / 33,7;
Ministral-3-8B 12,6 / 29,6; Qwen2.5-7B 5,1 / 27,5.

**Teooria:** Ministral-3-8B eesti Belebele 26,3 on nelja valikuga testi
juhusliku taseme (25%) lähedal, kuigi Exam 52,8 ja Declension 58,5 on
korralikud. See näeb välja nagu formaadi / log-likelihood protokolli
katkemine ühel testil, mitte puhas keeleoskamatus. Kuni keegi ei korda
seda generatiivse protokolliga, ei tohi sellest ühte numbrist teha
väidet "Mistral ei oska eesti keelt". Sama hoiatus kehtib salamandra ja
Llammase madalate Belebele numbrite kohta.

**Fakt:** Instruct-mudelid generatiivse protokolliga (EstLLM tabel 4,
valik): IFEval-et Llama-EstLLM-8B-Instruct-CV 61,4; Apertus-EstLLM-CV
56,1; Apertus-8B-Instruct 54,8; EuroLLM-9B-Instruct 54,0;
Qwen2.5-7B-Instruct 49,9; Ministral-3-8B-Instruct 48,9;
Llama-3.1-8B-Instruct 38,0. Grammar-et samas tabelis: EstLLM-CV 83,1,
EuroLLM-9B-Instruct 76,4, Ministral 56,2, Apertus-Instruct 51,2.

**Fakt:** Chat-vector merge (instruct miinus base vektor lisatakse CPT
mudelile, alfa 0,5, embedding kiht välja jäetud) tõstab nii eesti kui
inglise IFEvali: eesti 51,7 → 61,4, inglise 75,3 → 81,7. Mehhanism on
paberi sõnul selgusetu.

**Teooria:** Chat vector kannab keeleülest "järgi juhist ja mõtle
järjekorras" käitumist, mis CPT ajal nõrgenes. See on merge-tehnika
väike ja odav võit — sama perekond, mis pakis G/H merge-soup, aga siin
mõõdetud eesti keelel.

## 3. Suurem klass: TildeOpen ja EuroLLM-22B (Belebele 5-shot)

**Fakt:** Tilde enda mõõtmine, Belebele 5-shot, base-mudelid, eesti keel:
TildeOpen 1.1 30B 82,6%; EuroLLM Prev. 22B 82,0%; ALIA 40B 73,7%;
Gemma 2 27B 72,1%. Keskmine üle keelte TildeOpenil 84,7% (tootja väide,
HF kaart). Neid numbreid ei tohi panna samasse ritta osa 2 zero-shot
numbritega: protokoll (5-shot vs zero-shot), suurus ja base/instruct
erinevad.

**Fakt:** TildeOpen on treenitud 2 triljonil tokenil 34 Euroopa keelele,
fookuskeelte seas eesti, soome, läti, leedu jt; inimhindamisel kuni
10 korda vähem keelevigu 100 sõna kohta kui Gemma 2 madala ressursiga
keeltes (paber). Kontekst algselt 8192, 64k versioon YaRN-iga olemas,
ikka base-mudel ilma instruct-kohanduseta.

**Fakt:** EuroLLM-22B: 22,6B, umbes 4T tokenit, kõik 24 EL keelt + 11
muud, sõnavara 128 000, treenitud MareNostrum5 peal umbes 400 H100-ga.
Tootja tabelis on ta täielikult avatud Euroopa mudelitest ees MMMLU
65,6, MGSM 77,8, FLORES 88,9 (EL keelte keskmised, mitte eesti eraldi).
Eesti eraldi numbrit EuroLLM-22B kohta selles runis algallikast ei
leidnud — see on auk, mitte tõend nõrkusest.

**Tõenäoline:** EuroLLM-22B eesti tase on Belebele 5-shot mõõtmisel
TildeOpeni lähedal (82,0 vs 82,6), aga grammatika/käänamise ja
instruct-käitumise kohta eesti keeles puudub samaväärne avalik mõõtmine.
Järjekorda lisatud: EuroLLM-22B-Instruct ja TildeOpen instruct (kui
ilmub) EstLLM protokolliga läbi mõõta — või leida, kes seda juba tegi.

**Fakt:** Apertus-70B eesti eraldi numbrit selles runis ei leidnud.
Apertus väidab 1000–1811 keele katet allikast sõltuvalt; EuroLLM 35
keelt. Keelte arv nimekirjas ei ole eesti kvaliteedi mõõt.

## 4. TartuNLP liin: EstBERT → Llammas → EstLLM 8B ja 70B

**Fakt:** EstBERT (2020/2021) on BERT-Base encoder ainult eesti keelele,
treenitud Eesti rahvuskorpus 2017 peal. UPOS 97,89, XPOS 98,40,
morfoloogia 96,93, NER F1 89,39 (128 tokeni kontekst) — parem kui
mBERT ja XLM-RoBERTa samadel ülesannetel. See ei ole vestlusmudel;
see on analüüsimasin (sõnaliik, nimed, rubriik, sentiment).

**Fakt:** Llammas (2024) oli Llama-2-7B eesti kohandus; EstLLM tabelis
on tema eesti keskmine 51,7 — alla kohandamata Llama-3.1-8B (54,0).
Vana baas + kohandus kaotab uuele baasile ilma kohanduseta.

**Fakt:** EstLLM CPT retsept (8B): kokku 35,7B tokenit Llama tokeniseriga
loetuna — eesti rahvuskorpus 2023 8,6B (suurim osa), FineMath-4+ 9,5B,
Instruct-PT 7,4B, Cosmopedia v2 inglise replay 6,9B, Python-Edu 3,3B.
Üks epohh eesti korpuse peal; teine epohh ei andnud mõõdetavat kasu
inimhindamisel ega automaatikas, ainult kulu. ENC võitis FineWeb-2
eesti allikana eelkatsetes. SFT 766K paari, DPO HelpSteer3 peal
(inglise eelistusandmed, ülekande lootusega).

**Fakt:** EstLLM-70B: Llama-3.1-70B pealt CPT umbes 60B tokenit, siis
SFT+DPO. HF kaardi eesti numbrid (base, log-likelihood): Grammar 0,891,
Declension/inflection 0,926, Trivia 0,500, WinoGrande 0,804, XCOPA
0,774, GlobalPIQA 0,80; Belebele 0,804 (baas Llama-3.1-70B 0,898 — siin
kohandus langetas numbrit). Tõlge FLORES EN→ET BLEU 24 → 29,73,
ET→EN 39,6 → 41,06.

**Teooria:** 70B Belebele langus koos grammatika tõusuga näitab sama
mustrit mis 8B-l: CPT nihutab mudelit eesti keele vormi poole ja võib
samal ajal nõrgendada mõnda lugemisülesande formaati. Üks number ei ole
mudel.

**Fakt:** Eesti Chatbot Arena (EstLLM paber, avatud mudelite hetktõmmis,
Elo): DeepSeek-V3 1457, Kimi-K2 1442, Llama 4 Maverick 1432,
Gemma-3-27B-it 1413, Llama-EstLLM-8B-Instruct-CV 1384 — sama esimene
rank rühm; Llama-3.3-70B-Instruct 1329, EuroLLM-9B-Instruct 1328,
Qwen3-235B-A22B 1347. Hääletajate arv ja promptide jaotus ei ole selles
tabelis näha; Elo vahed alla ~30 punkti ei ole siin tõendatud vahed.

**Teooria:** Arena mõõdab seda, mida benchmark ei mõõda: kas vastus
kõlab eesti keeles loomulikult ja järgib juhist mitme käigu peal. 8B
kohandatud mudeli koht 70B+ mudelite kõrval on Eesti nurga kõige
tugevam argument, et kohandus + andmed kaaluvad toore suuruse üles —
vähemalt vestluskvaliteedis, mitte faktiteadmises (Trivia jääb ka
EstLLM-il 42,9 peale).

## 5. Tokenizeri hind eesti keelele

**Fakt:** Mõõtmine arXiv 2605.24718 (mai 2026): kuus tokeniserit
(Llama 4 Maverick, Llama 3.3 70B, Qwen3 32B, Gemma 2 27B, GPT-4o,
DeepSeek V3) samal paralleeltekst SIB-200, 25 Euroopa keelt.
Fertility ehk tokenit sõna kohta keskmine: inglise 1,23, prantsuse
1,52, saksa 1,76, poola 2,25, eesti 2,78, leedu 2,86, läti 2,97,
soome 2,99, malta 3,10. Hierarhia: romaani 1,5–1,7, germaani 1,7–1,9,
slaavi 2,2–2,5, uurali/balti 2,7–3,0. Maksu vahemik inglisest
kreeka/maltani umbes 2,5 korda.

**Fakt:** See tähendab eesti kasutajale kolme hinda korraga: (1) API
tokenihind sama sisu eest umbes 2,26 korda inglise hinnast, kui
tokenihind on sama; (2) kontekst aken täitub eesti tekstiga umbes
2,26 korda kiiremini sõnade arvestuses; (3) genereerimine võtab rohkem
sammusid sama lause kohta. Sõnade arv tõlkes ei ole sama, nii et täpne
arve sõltub tekstist — suund on kindel, kordaja on mõõtmise oma.

**Fakt:** TildeOpen tokeniser on ehitatud võrdseks: sama sisu eri
fookuskeeltes umbes sama tokenite arv. Tootja mõõtmine Llama-3 vastu:
läti 41%, leedu 37%, soome 31%, eesti 28%, poola 28% tõhusam; väidab
ka GPT-4o ja Mistrali ületamist neis keeltes. Tokeniser treenitud
4,38B baidil, sellest 3B fookuskeeltele.

**Fakt:** EuroLLM tokeniser (128k) FLORES-200 36 keele keskmine 2,21
tokenit sõna kohta, Llama 3.1 (128 256) 2,78, Mistral NeMo 2,20,
Gemma 3 2,13, gpt-oss-20b 2,07 (OpenEuroLLM tokeniseri kaart,
teise allika kaudu loetud). See on 36 keele keskmine, mitte eesti
number; sõnavara suurus üksi ei otsusta, jaotus otsustab.

**Fakt:** Tartu liin tokeniseri kohanduses: Purason jt (EACL 2026
Findings) näitasid, et Llama-3 tokeniseri jätkuv BPE treening eesti
andmetel annab sama lisatud tokenite arvu juures parema pakkimise kui
eraldi treenitud eesti tokeniseri tokenite juurde liitmine; lisaks
leaf-pruning eemaldab üleliigseid tokeneid. EstLLM ise tokeniserit ei
vahetanud — kasutas baasmudeli oma.

**Teooria:** Järgmine Eesti samm ei ole suurem mudel, vaid tokeniseri
vahetus või laiendus koos CPT-ga, mõõdetuna samade testidega. Kui
28% tokenisääst ja grammatika kasu tulevad koos, on see odavam võit
kui parameetrite kahekordistamine. See on järjekorra uus teema.

## 6. Mida see tähendab praktikas

- **Fakt:** Avatud eesti vestluseks on praegu kõige paremini mõõdetud
  valik Llama-EstLLM-8B-Instruct-CV (8B, jookseb ühe GPU peal,
  Arena 1384, IFEval-et 61,4). Suurem EstLLM-70B-Instruct on olemas,
  aga tema instruct-numbrid eesti keeles on selles runis kaardilt
  lugemata — auk.
- **Fakt:** Tõlke EN↔ET jaoks ~8B klassis on EuroLLM-9B mõõdetult
  parim (29,0 / 41,2 BLEU); TildeOpen ja EuroLLM-22B on base-mudelid,
  nende tõlkekasutus vajab instruct-kihti või few-shot protokolli.
- **Tõenäoline:** Qwen ja Mistral perekonnad ei ole eesti keelele
  häälestatud; nende tugevus on inglise/mõtlemine. Eesti teksti nendega
  töödeldes maksad tokenimaksu ja saad nõrgema grammatika. Uuemad
  Qwen3/Qwen4 ja Mistral versioonid on EstLLM tabelis mõõtmata —
  Qwen2.5-7B number ei ole Qwen4 number.
- **Teooria:** Eesti suveräänsus ei ole "oma mudel nullist". Mõõtmised
  näitavad odavamat teed: võta tugev avatud baas, tee CPT eesti
  rahvuskorpusega + replay, lisa chat-vector, hoia tokeniseri maks
  silma all. Nullist treening (EuroLLM, TildeOpen, Apertus) annab
  kontrolli andmete ja tokeniseri üle, aga eesti üksi on selleks
  liiga väike — EL/Šveitsi/Läti koostöö on selle kihi loomulik suurus.

## 7. Uudiste kontroll (viimased ~45 min ja 14.12)

**Fakt:** 14.12 uudistest ei tulnud uut eesti keele mudelit. Järjekorda
lisatud uued huvitava omadusega mudelid teistest teemadest: Cohere
Transcribe 2.0 (2B avatud kõnemudel, Apache-2.0, 14 keelt) ja 450M
Nano; Thinking Machines Inkling 2 Mini Base 26,4B Apache-2.0;
OpenBMB MiniCPM5-15B-A2.5B. Bienenelfe-Mini ja Clef 2 olid juba
järjekorras (teemad 21 ja 26). GPT-6.3 Astra oli pakis 10.

## 8. Allikad

- EstLLM paber: https://arxiv.org/pdf/2603.02041v2
- EstLLM-70B kaart: https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-70B-0826
- EstLLM-70B-Instruct kaart: https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-70B-Instruct-0826
- TildeOpen kaart: https://huggingface.co/TildeAI/TildeOpen-30b
- TildeOpen-64k kaart: https://huggingface.co/TildeAI/TildeOpen-30b-64k
- TildeOpen paber: https://arxiv.org/html/2603.08182v1
- EuroLLM-22B blogi: https://huggingface.co/blog/eurollm-team/eurollm-22b
- EuroLLM-22B tehniline raport: https://arxiv.org/pdf/2602.05879
- EstBERT kaart: https://huggingface.co/tartuNLP/EstBERT/blob/main/README.md
- EstBERT paber: https://aclanthology.org/2021.nodalida-main.2.pdf
- Tokenizeri maks: https://arxiv.org/html/2605.24718
- Tokenizeri kohandus: https://aclanthology.org/2026.findings-eacl.341.pdf
- Eesti native benchmark: https://arxiv.org/html/2510.21193v2
- Uudised 14.12: https://boringai.tech/blog/2026-12-14-ai-digest/ ja
  https://www.aitoolbox.hk/news/

## 9. Aukude nimekiri (järgmistele runidele)

1. EuroLLM-22B-Instruct ja TildeOpen (instruct, kui ilmub) eesti numbrid
   EstLLM protokolliga; Apertus-70B eesti numbrid.
2. EstLLM-70B-Instruct eesti instruct-tabel kaardilt / paberist.
3. Qwen3/Qwen4 ja uuem Mistral eesti mõõtmine — vana Qwen2.5 number ei
   kehti uuele.
4. Tokeniseri vahetus/laiendus + CPT katse disain eesti keelele:
   kulu, pakkimine, grammatika, Arena.
5. Ministral Belebele 26,3 kordusmõõtmine generatiivse protokolliga.
