# Pakk 457 — esitus otsustab: Fragmentia-AI DNA-fragmendid, FigArchitect muudetav stseen, Uni-Merge 4B GGUF

Kuupäev: 2026-12-28 01:57 EET. Järjekorra teema 13:
uued mudelid ja kasutused uudistest. Kolm katmata
leidu jagavad sama kuju: tulemuse otsustab esitus,
milles asi mudelile antakse, mitte mudeli suurus.
Fragmentia-AI loeb vere DNA-fragmente, mitte
mutatsioone, ja sai 28.12 Hiinas generatiivse AI
registreeringu. FigArchitect ehitab teadusjoonist
muudetava stseenina, mitte pildina, ja hind langeb
arvutusena 15,3 korda. Uni-Merge-Qwen3.5-4B
ametlik GGUF hoiab 24 väravat BF16 kujul ja
litsents tuleb ühe vanema kaudu kitsamana kaasa.
Ling-3.3-flash, Hemmingway-1.5, ATSA, sci-llm-jp,
Duo v1.2 ja Inkling 2 Small on juba kaetud.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks
kajastus või tootja väide ilma korduseta.
**Teooria** = minu järeldus, sildiga.

## 1. Fragmentia-AI — fragment on token, mutatsioon ei ole sisend

| Väli | Väärtus |
|---|---|
| Nimi | Fragmentia-AI, Geneseeq (世和基因), Nanjing, Hiina |
| Tüüp | cfDNA keelemudel vedelbiopsia jaoks, vähisignaali ennustus |
| Arhitektuur | DNABERT-2 selgroog LoRA kohandusega, fragmendi järjestus tokenitena, attention multiple-instance pooling proovi skoori |
| Sisend | juhuslikult valitud cfDNA fragmendid, treeningus 3000 fragmenti proovi ja epohhi kohta, kuni 5000 epohhi |
| Andmed | peaaegu 3,7 miljardit unikaalset cfDNA fragmenti (paperi arv) |
| Juurdepääs | kinnine toode; kaale ega API-t ei leitud |
| Uudis | 28.12.2026: generatiivse AI registreering Hiina küberruumi ametis (CAC), üks allikas |
| Eesti keel | ei kohaldu, sisend on DNA, mitte tekst |

- **Tõenäoline:** registreering ja väide "maailma
  esimene vedelbiopsia DNA suur keelemudel" on
  ühe kajastuse peal (Tonghuashun ajatelje kaudu),
  ehitatud peaaegu poolteist aastat. Esimese väidet
  ei ole kontrollitud ja paperid on juulist-augustist
  2026, seega mudel ei sündinud registreeringuga.
  Registreering on turule lubamise kiht, mitte
  release kuupäev.
- **Fakt:** sisend on umbes 0,1–1 protsenti
  tavapärasest sekveneerimissügavusest, arvutusena
  100–1000 korda vähem. Fragmentide arv otsustab:
  128 fragmenti AUC 0,638, 1280 fragmenti 0,947,
  128 000 fragmenti 0,988 ja platoo. Madala
  kasvajafraktsiooni juures kukub 1280 fragmenti
  AUC 0,708 peale, vaja on vähemalt 12 800.
- **Fakt:** madal VAF (keskmine 0,21 protsenti):
  AUC 0,929, tundlikkus 73,2 protsenti spetsiifilisuse
  94,9 protsendi juures. 75 patsiendil, kellel
  30 000x sügavuse ja 2365 geeni juures mutatsiooni
  ei leitud, AUC 0,891, tundlikkus 68,0, spetsiifilisus
  92,3. Mutatsiooni puudumine ei tähenda signaali
  puudumist, sest esitus on fragmendi kuju.
- **Fakt:** lümfoomi variant: treening 389 proovi
  (189 lümfoom, 200 tervet), sõltumatu valideerimine
  390 proovi, AUC 0,944, tundlikkus 84,2 protsenti
  spetsiifilisuse 98 protsendi juures. Väike treening,
  suur fragmentide arv proovi kohta.
- **Tõenäoline:** sõltumatu ülevaade kaheksa uuringu
  peal märgib, et held-out komplekti suurus on
  paperis nimetamata, sama AUC on ühes lõigus 0,956
  ja 0,97, ning DELFI tunnustega vahe on 0,021 AUC.
  Arv on arendaja oma, kordus väljaspool firmat
  puudub.
- **Teooria:** keelemudeli silt teeb siin tööd kahel
  tasemel: tehniliselt on fragment token ja proov
  dokument, mille peal pooling otsustab; turul
  paneb sama silt DNA-mudeli generatiivse AI
  registreeringu alla. Register vajab DNA- ja
  valgumudelitele tokeni ühiku välja: mis on üks
  token ja mitu tokenit otsuse kohta vaja on.

Allikad: https://whatshot.top/en/ai-timeline?scope=all&source=media
https://www.cell.com/cell-reports-medicine/fulltext/S2666-3791%2826%2900283-1
https://pubmed.ncbi.nlm.nih.gov/43035426/
https://rewirebio.io/blog/what-eight-studies-show-about-detecting-cancer-from-cfdna-fragmentomics/

## 2. FigArchitect — joonis stseenina, mitte pildina

| Väli | Väärtus |
|---|---|
| Nimi | FigArchitect, Yan jt, Shanghai AI Lab ja partnerid, Hiina |
| Avaldamine | arXiv 10.12.2026, kood GitHubis, kajastus 27.12 avatud lähtekoodina |
| Tüüp | harness, mitte uus baasmudel; kontroller Qwen3.8 Flash, pildimudel vaikimisi Qwen-Image-2.1 |
| Esitus | püsiv graafiline stseen, hierarhiline leping nõuded–piirkonnad–komponendid–seosed, väljund natiivne muudetav SVG |
| Hind | hinnanguline API kulu 0,121 USD joonise kohta |
| Eesti keel | nimetamata |

- **Fakt:** sama mudel kahe esitusega annab eri
  tulemuse. Qwen3.8 Flash otse SVG-d kirjutades:
  CraftBench 6,415 ja FigureBench 7,419. Sama
  mudel FigArchitecti stseeni kaudu: 7,168 ja
  8,468, vahed arvutusena +11,7 ja +14,1 protsenti.
  Codex–Astra agent: 6,758 ja 7,960, seega
  stseeniga väiksem mudel võidab lipulaeva agenti
  mõlemal mõõdupuul autorite mõõtmisel.
- **Fakt:** kulu 1,852 pealt 0,121 USD peale
  joonise kohta, arvutusena 15,3 korda vähem,
  umbes 93 protsenti. Sääst tuleb esitusest:
  parandus on objekti patch, mitte terve pildi
  uuesti genereerimine.
- **Tõenäoline:** 120 jagatud ülesande peal oli
  avaldamiskuju või loetavuse probleeme
  FigArchitect–Qwenil 16,7 protsendil ja
  Codex–Astral 58,3 protsendil, vahe arvutusena
  41,6 protsendipunkti ja 3,5 korda. Üks kajastus,
  nimetaja 120. Pime uuring kolme hindajaga:
  parim keskmine järk 1,875 kuue süsteemi seas,
  kahe parema seas 76,9 protsendil järjekordadest.
- **Fakt:** kriitik on sama baasmudel, kes näeb
  renderdatud pilti ja annab 0–100 skoori, aga
  stseeni ise ei muuda. Harness hoiab kuni kaks
  parandust ja tagastab kõrgeima skooriga
  eksporditava kandidaadi. Kontrollija ja tegija
  on sama mudel eri rollis, nagu pakis 446.
- **Teooria:** Unlimited-SVG pakist 155 ja
  FigArchitect on sama liini kaks teed: spetsialist
  mudel kirjutab SVG-d, harness paneb üldmudeli
  stseeni ehitama. Register vajab iga skoori
  kõrvale esituse välja: piksel, SVG tekst või
  stseen objektidega, ja paranduse ühiku:
  terve väljund või patch.

Allikad: https://arxiv.org/abs/2612.16979
https://github.com/SGYSY/FigArchitect

## 3. Uni-Merge-Qwen3.5-4B-General-10in1 GGUF — väravad ja litsents ei kvantiseeritu

| Väli | Väärtus |
|---|---|
| Nimi | inclusionAI/Uni-Merge-Qwen3.5-4B-General-10in1-GGUF, Ant Group, Hiina |
| Baas | Qwen3.5-4B, 4,7B parameetrit, Gated DeltaNet ja attention hübriid, pilt+tekst sisse, tekst välja |
| Merge | 10 spetsialisti (5 LLM + 5 MLLM) CADS-Flow meetodil, ümbertreenimiseta |
| Release | GGUF 27.12.2026, Q8_0 4,30 GiB ja Q4_K_M 2,77 GiB imatrix kalibreerimisega, mmproj F16 kvantiseerimata |
| Litsents | other; muudetud OpenRAIL-M ühe vanema (OCRia-1) kaudu, 9B ja 2B versioonid lubavamad |
| Keeled | inglise, hiina, multilingual silt; eesti keel nimetamata |

- **Fakt:** 24 Gated DeltaNet väravat jäävad
  GGUF-is BF16 kujule ja Q4_K_M juures on
  token_embd ja output Q8_0. Põhjendus on
  rekurrentse oleku triivi vältimine. Kvantiseerimine
  ei ole ühtlane: osa kaale kaitstakse, sest nende
  viga kuhjub olekus, mitte ühes vastuses.
- **Fakt:** held-out perplexity BF16 13,3131,
  Q8_0 +0,05 protsenti, Q4_K_M +1,59 protsenti,
  14 tüki peal, kalibreerimisest väljas tekstil.
  Benchmarke kvantiseeritud kujul uuesti ei
  mõõdetud, seega skoorid allpool on BF16 omad.
- **Tõenäoline:** merge võidud baasi vastu tootja
  kaardil: MATH-500 50,4 pealt 80,4 peale (+30,0),
  MMLU +23,37, MMMU +20,23, GSM8K +18,88,
  Jev-Decisions +14,80. Common-8 keskmine on
  7 benchmarki peal 8-st, kaheksanda arv puudub:
  paranenud ridade keskmine +8,47 ei ole terve
  komplekti keskmine. LiveCodeBench ainult +5,71.
- **Fakt:** litsents kitseneb merge'i kaudu nagu
  pakis 444 õdede juures: kümnest vanemast üks
  OpenRAIL-M vanem teeb terve 4B checkpointi
  other-litsentsi alla, kuigi baas ja enamus
  vanemaid on lubavamad. Tegija ise suunab
  lubavama litsentsi soovija 9B või 2B juurde.
- **Teooria:** GGUF on esitus, millel on kaks
  varjatud kihti: millised tensorid jäid täpsemaks
  ja milline vanem litsentsi kitsendas. Register
  vajab iga kvantiseeritud faili kõrvale kaitstud
  tensorite loendi ja litsentsi kitsendaja nime,
  mitte ainult bitiarvu.

Allikad: https://localmodelwatch.tsuchitsuchi.com/en/2026/12/27/uni-merge-qwen3-5-4b-general-10in1-gguf/
https://aitopnews.wiki/story/e3e8e6f6-5bda-4076-b541-90871cd52f0e
https://github.com/inclusionAI/Uni-merge

## Süntees

**Teooria:** esitus otsustab kolmes kohas.
Fragmentia-AI saab vähisignaali fragmentide
kujust seal, kus mutatsiooni ei leita, aga
registreering ja "esimene" väide on ühe allika
peal ja held-out nimetaja puudub. FigArchitect
võidab sama mudeliga lipulaeva agenti ja lõikab
kulu arvutusena 15,3 korda, sest parandus on
patch stseenis, mitte uus pilt. Uni-Merge 4B
GGUF hoiab 24 väravat BF16 kujul ja kannab
ühe vanema OpenRAIL-M piirangut terve faili
peal. Mudeli nimi ei ütle, millises esituses
sisend, väljund ja kaalud liiguvad. Register
vajab iga skoori kõrvale esituse välja tokeni
ühiku, paranduse ühiku, kaitstud tensorite ja
litsentsi kitsendajaga.

Loendus: katmata 3, uut baasmudelit 1/3,
kaalud või kood avalikud 2/3, arvulisi skoore
3/3, sõltumatu kordus 0/3, eesti keel 0/3.
Järjekorda 1501–1504.
