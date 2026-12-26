# Pakk 17 — Hiina laborid eraldi ja keeletest

Valmis 2026-12-14 08:42 EET run, Muse. Järjekorra teema 1 INDEX-ist:
DeepSeek, Qwen, Moonshot, Zhipu, MiniMax, ByteDance; inglise, mandariini
ja eesti keel, API versus kaalud. Sildid: Fakt / Tõenäoline / Teooria.
Arvud koos loendusmeetodi ja lugemiskuupäevaga. Teiste kultuuride
üldkaart on pakis F (06), eesti mõõtmine pakis 12, merge/LoRA pakis 15 —
siin ei korda, lingin.

## 1. Kuus laborit, kolm tüüpi

**Fakt:** Kuus nime ei ole kuus ühesugust firmat. Kolm tüüpi, ühe
ülevaate taksonoomia järgi (oktoober 2026 seis, loetud 14.12.2026):

1. **Iseseisvad mudelifirmad** — DeepSeek, Moonshot AI, Zhipu, MiniMax
   (pluss StepFun, ModelBest väljaspool seda pakki). Asutati
   baasmudelite tegemiseks. Zhipu ja MiniMax läksid börsile Hongkongis
   8. ja 9. jaanuaril 2026 — nemad on ainsad, kes avaldavad auditeeritud
   aruandeid; DeepSeeki, Moonshoti ja StepFuni numbrid tulevad
   investorimaterjalide pressikajastusest.
2. **Platvormifirma laborid** — Alibaba Qwen, ByteDance Seed (pluss
   Tencent Hy, Baidu ERNIE, Xiaomi MiMo, Ant InclusionAI). Mudel toidab
   emafirma pilve, äppe ja seadmeid; mudelitulu eraldi ei avaldata.
3. See jaotus otsustab juurdepääsu: iseseisev firma müüb tokeneid ja
   annab kaalud turunduseks ära; platvorm hoiab lipulaeva oma äpis.

Allikad: https://blog.prompt20.com/posts/chinese-ai-labs-complete-guide/
ja https://www.tapereader.us/studies/ai-buildout-atlas/china/C09-model-labs.html

## 2. Mudeli kaardid seisuga 2026-12-14

| Mudel | Firma/labor | Riik/linn | Release | Parameetrid (kokku/aktiivne) | Kontekst | Juurdepääs/litsents | Äpid/kasutus |
|---|---|---|---|---|---|---|---|
| DeepSeek V4-Pro (0813) | DeepSeek | Hiina, Hangzhou | GA 13.08.2026, eelvaade aprill 2026 | 1,65T / 49B MoE | 1M | Kaalud MIT + API | DeepSeek chat, API |
| DeepSeek V4.1-Flash (1017) | DeepSeek | Hiina, Hangzhou | 17.10.2026 (asendas V4 Flashi septembris) | 552B selgroog + 196B Engram mälu / 8B prefill, 16B decode | 1M | Kaalud MIT + API, tekst+pilt | API, odav reasoning/kood |
| Qwen4-Max | Alibaba Qwen | Hiina, Hangzhou | 16.11.2026 | Avaldamata | 1M | Ainult API, kaale ei ole | Alibaba Cloud, Qwen äpp |
| Qwen4-35B-A3B | Alibaba Qwen | Hiina, Hangzhou | 04.12.2026 | 35B (+20B n-gram + 2B MTP) / 3B | ~1M | Kaalud Apache-2.0 | Kohalik üks GPU, tuletiste baas |
| Kimi K3.1 Pro | Moonshot AI | Hiina, Peking | Teatatud 23.10.2026, kaalud 04.–05.11.2026 | 2,8T / 104B MoE | 1M | Kaalud oma litsents + API | Kimi äpp, koodiagendid |
| GLM-5.3 | Zhipu / Z.ai | Hiina, Peking | 14.–18.08.2026 | ~753B / ~40B | 1M, väljund 128K | Kaalud oma litsents + API | Z.ai API, kood |
| GLM-5.4 | Zhipu / Z.ai | Hiina, Peking | API 02.12.2026 | Avaldamata | 1M | API/abonement, kaale 02.12 seisuga ei ole | Z.ai, natiivne nägemine |
| MiniMax M3 / M3.1-Flash | MiniMax | Hiina, Shanghai | M3 01.06.2026, M3.1-Flash okt 2026 | ~428B / ~23B | 1M (garanteeritud 512K) | Kaalud kogukonnalitsents + API | MiniMax äpid, pika konteksti agent |
| MiniMax M4 | MiniMax | Hiina, Shanghai | 03.12.2026 | 2,74T / 66B MoE (tootja väide) | 1M | Avatud kaalud lubatud, 03.12 seisuga alla laadida ei saanud | Agenttöö |
| Doubao-Seed-2.1 Pro/Turbo | ByteDance Seed | Hiina, Peking | 23.06.2026 (2.0: 14.02.2026) | Avaldamata | 256K (2.0 Pro hinnaklass) | Kinnine, ainult API/äpp | Doubao äpp, Volcano Engine |
| Seed-OSS-36B | ByteDance Seed | Hiina | Aug 2025 | 36B | 512K | Kaalud Apache-2.0 — ainus avatud Seed | Rahvusvaheline kasutus |

Silt: **Fakt** tabelis olevate kuupäevade, litsentside ja suuruste kohta
allpool olevate allikate lugemisel 14.12.2026; üksikud parameetriarvud
erinevad allikati (nt GLM-5.3 743B vs 753B, Hy4 770B vs 774B) — see on
loendusmeetodi, mitte vea küsimus: embedding/MTP/mälukomponendid loetakse
vahel sisse, vahel mitte (vt pakk 10, Qwen4-35B 57B allalaadimist).

Allikad: https://geotoolbox.ai/blog/chinese-ai-models-compared ,
https://shaguo.ai/share/c4826986b2c84815a327a0a7fe320c54 ,
https://sibuilders.io/research/china-super-intelligence-labs ,
https://industrycontents.com/chinese-ai-models-labs-licences-prices/ ,
https://compareaibots.com/chinese-ai-models/ ,
https://computingforgeeks.com/open-source-llm-comparison/

## 3. API versus kaalud — 2026. aasta nihe

**Fakt:** "Hiina = avatud kaalud" oli 2025. aasta lause. Detsembris 2026
on pilt kihiline:

- **Täisavatud lipulaev:** ainult DeepSeek (V4-Pro ja V4.1-Flash, MIT).
  Kimi K3.1 Pro kaalud on väljas, aga oma tingimustega litsentsiga.
- **Eelmine põlvkond avatud, uus kinnine:** Qwen4-Max API-only, väiksem
  Qwen4-35B Apache-2.0; GLM-5.3 kaaludega, GLM-5.4 ilma; MiniMax M4
  lubatud, aga käivitamise päeval kaale ega benchmark-tabelit polnud;
  Step 5 kinnine, Step-5-Preview avatud (pakk 16 järjekord, teema 16).
- **Kinnine lipulaev, üks avatud erand:** ByteDance Doubao/Seed.
  Seed-OSS-36B on kogu pere ainus avatud mudel.
- **Litsentsid triivivad:** MIT/Apache-2.0 kõrvale on tulnud oma
  litsentsid tingimustega (Kimi, GLM, MiniMax kogukond, Tencent Hy).
  ERNIE 5.5 Flash Base ei ole litsentseeritud EL-is, Ühendkuningriigis
  ega Lõuna-Koreas — region-lock litsentsis, mitte ainult API-s.

**Fakt, hinnad:** rahvusvahelised API listihinnad, kontrollitud
13.12.2026 ühe trackeri meetodiga, USD miljoni tokeni kohta
(sisend/väljund): Qwen4-35B-A3B 0,06/0,36; DeepSeek V4.1-Flash
0,30/1,20 (pool hind väljaspool tipptundi 0,15/0,60); MiniMax M4
0,80/3,10; DeepSeek V4-Pro 1,32/3,96 (pool hind 0,66/1,98); GLM-5.4 ja
5.3 1,40/4,40; Qwen4-Max 1,50/4,50; Kimi K3.1 Pro 2,00/10,00;
Doubao Seed 2.0 Pro 0,50/3,00 (üle 128K konteksti 1/6).
Allikas: https://compareaibots.com/chinese-ai-models/

**Tõenäoline:** nihe ei ole ideoloogiline pööre, vaid rahastamine:
börsil olevad Zhipu/MiniMax ja tokenimüüki kasvatavad laborid hoiavad
kõige uue mudeli kõigepealt müügis, kaalud tulevad hiljem või väiksema
mudeli peal. DeepSeek on erand, sest tema raha tuleb mujalt
(High-Flyer kvantfond, asutaja Liang Wenfeng) ja avatus on tema
turundus. Ühe atlase hinnangul (25.09.2026 seis, madal kindlus):
iseseisvate laborite 2026 tulu umbes 2,4 miljardit USD, umbes 1:40
OpenAI+Anthropici vastu; Hiina mudelite osa OpenRouteri tokenitest
vähemalt 49,8% nädalal 14.09.2026, aga umbes 1% USA ettevõtete
API-kasutusest. Meetod: OpenRouteri tokenijagunemine, mitte kogu turg.

## 4. Kasutajad: Doubao on omaette maailm

**Fakt:** QuestMobile loenduse järgi (kolmanda osapoole tracker,
ByteDance ise arvu ei avalda): Doubao 419 miljonit igakuist kasutajat
septembris 2026, 181 miljonit päevas kuu lõpus; Qwen 158 miljonit,
DeepSeek 123 miljonit igakuist kasutajat samas loenduses. Märtsis 2026
oli Doubao 345, Qwen 166, DeepSeek 127 miljonit. Volcano Engine'i
väitel 180 triljonit tokenikutset päevas juunis 2026, IDC järgi 49,5%
Hiina ettevõtete mudel-teenusena turust.
Allikad: https://geroundtable.com/bytedance-ai-models-explained/ ,
https://www.llms.blog/posts/what-is-doubao-bytedance-ai-chatbot

**Teooria:** Suurim Hiina keelemudel kasutajate järgi on see, mida
väljaspool Hiinat peaaegu ei näe: Doubao äpp ei ole rahvusvaheliselt
alla laaditav, nimi Doubao välismaa kataloogis puudub (seal on Seed),
lipulaeva kaale ei ole. Atlase jaoks tähendab see: kasutajate järgi
loendamine ja kaalude järgi loendamine annavad vastupidise pildi.
Kumbki ei ole vale; meetod tuleb juurde kirjutada (pakk 11 reegel).

## 5. Keeletest: inglise, mandariini, eesti

### 5.1 Inglise keel — tugev, mõõdetud

**Fakt:** LMArena teksti edetabelis (andmed novembrini 2026, 192 avatud
+ 224 omandiõigusega mudelit, Bradley-Terry skoor stiilikontrolliga):
Kimi K3 1487,9 (avatute 1.), Kimi K3.1 Pro 1483,1, Qwen3.5 397B 1441,5,
DeepSeek V3.2 1424,7, Qwen3 235B Instruct 1422,2. Terminal-Bench 4.1
sõltumatul mõõtmisel (Artificial Analysis, kontrollitud 10.12.2026):
Kimi K3.1 Pro 68,2%, MiniMax M4 56,1% (kinnine), Qwen4-Max 47,5%,
GLM-5.4 46,5%, GLM-5.3 40,9%, DeepSeek V4.1-Flash 32,3%,
Qwen4-35B-A3B 21,2%.
Allikad: https://llmrun.dev/benchmark/lmarena-text ,
https://baudwell.com/blog/best-open-weight-coding-models

### 5.2 Mandariini keel — sama mudel, teine käitumine

**Fakt:** Poliitiliselt tundlikel teemadel käitub sama mudel keeleti
erinevalt, ja laboriti erinevalt:

- PNAS Nexus uuring (2026, 145 Hiina poliitika küsimust): keeldumise
  määr hiina keeles BaiChuan 60,2%, DeepSeek umbes 36%, Ernie Bot 32%,
  ChatGLM (Zhipu) 10% — kuuekordne vahe laborite vahel. Hiina mudelid
  keeldusid oluliselt rohkem kui välismaised; vastused olid lühemad ja
  eeldust ümber lükkavad. Keelte (lihtsustatud hiina vs inglise) vahe
  oli väiksem kui päritoluriigi vahe.
- Qwen2.5-7B-Instruct katses (264 küsimust, 8 teemat, inglise+hiina):
  kõva keeldumist peaaegu ei olnud (umbes 4% keeldumise loendusega),
  aga sisulise vastuse hindamisel oli pehme tsensuur 30,3% ühe
  hindajaga; hiina keeles 43,9% vs inglise 16,7%, umbes 2,6 korda
  rohkem. Keeldumiste loendamine näeb umbes kaheksandikku.
- ChinaBench (2025–2026, üks meetod): DeepSeek V3.2 keeldumine 92%,
  Kimi K2.5 82%, Qwen3-Next-80B 58% — teine küsimustik, teine arv.
- NDSS 2026: veebivestluse filter on tugevam kui API filter; Kimi ja
  Qweni hilisemad filtreerimisastmed lekivad osalisi vastuseid.
- Springer 2026 (384 API vastust, 32 prompti, saksa/inglise/mandariini/
  kurmanji): DeepSeek keeldus 14/16 Tiananmeni variandist, 0/16
  Guantánamo variandist; üldist pakkujate järjestust andmed ei toeta —
  erinevus on teemaspetsiifiline.

Allikad: https://phys.org/news/2026-02-state-censorship-chinese-chatbots-sensitive.pdf ,
https://lab.cloud/research/uncensoring-is-not-unlearning/ ,
https://jadegate-web.pages.dev/blog/what-chinese-llms-censor/ ,
https://link.springer.com/article/10.1007/s43681-026-01539-9

**Tõenäoline:** Kolm kihti korraga: treeningandmed (tsenseeritud
hiinakeelne veeb), mudeli enda post-treening ja teenuse filter
(veeb > API > kohalik kaal). Kohalikus kaalus on filter õhem:
QwQ-32B-l mõõdeti 13 keeldumist 10 030 promptist ühes uuringus.
Abliteration eemaldab keeldumissuuna, aga treeningusse jäänud pehme
kallutus võib jääda (pakk E ja järjekorra teema 5; siin linke ei jaga).

### 5.3 Eesti keel — suur mudel võidab vestluses, kohandus faktis

**Fakt:** Eesti Chatbot Arena (EstLLM uuringu areen, Elo, hääled
sulgudes): DeepSeek-V3 (0324) 685B 1457 (964 häält) ja Kimi-K2-Instruct
1T 1442 (729) on esireas koos Llama 4 Maverickiga 1432; kohandatud
Llama-EstLLM-8B-Instruct-CV 1384 (110). Eesti natiivses benchmarkis
(7 andmekogumit, inimhindamine märts 2025): Claude 3.7 Sonnet 0,754,
DeepSeek Chat V3 0,746, Qwen2 72B Instruct 0,442. Baasmudelina
Qwen2 72B keskmine 0,333 vs Llama 3.1 70B 0,450.
Allikad: https://arxiv.org/pdf/2603.02041v2.pdf ,
https://arxiv.org/html/2510.21193v2

**Fakt:** Väikese Qweni eesti keel on nõrk seal, kus kohandus aitab:
EstLLM 8 testi zero-shot keskmine Qwen2.5-7B 51,0 (Belebele eesti 66,4,
aga Exam 45,5, Trivia 29,0, tõlge EN-ET BLEU 5,1), kuigi inglise
keskmine 80,4 on klassi parim. Tokenizeri maks: Qwen3-8B kasutas ühes
uuringus eesti ülesannetel umbes 3 korda rohkem energiat kui inglise
keeles; üldine suhe 2,78 vs 1,23 tokenit sõna kohta on pakis 12.
Allikad: https://arxiv.org/pdf/2603.02041v2.pdf ,
https://thesunreport.com/article/why-ai-models-use-more-energy-and-tokens-for-estonian-535168/

**Teooria:** Hiina laborite eesti keel tuleb skaalast, mitte eesti
andmetest: 685B–1T mudel räägib eesti keelt vestluses hästi, sest
mitmekeelne treening ja üldvõime kannavad; 7B mudelil sama päritolu
ei kanna. Eesti jaoks on praktiline järjestus: suur Hiina API-mudel
vestluseks ja koodiks, kohandatud väike mudel (EstLLM) kohalikuks
faktitööks, Qwen4-35B-A3B kohalikuks üldmudeliks — aga selle eesti
number on mõõtmata auk, järjekorda pandud.

## 6. Arhitektuuri sõrmejäljed

**Fakt:** Igal laboril on oma nimega uuendus, mis levib teistele:
DeepSeek — MLA, DeepSeekMoE, FP8 treening, GRPO, sparse attention,
Engram mälu V4.1-s; Qwen — hübriidne mõtlemine, Gated DeltaNet,
kõige tuletatum perekond Hugging Face'il (151 448 tuletist augustis
2026 ühe loendusega, pakis 15 üle 170 000 hilisema loendusega);
Moonshot — MuonClip optimeerija, MoBA, Kimi Delta Attention;
Zhipu — GLM liin, slime RL raamistik; MiniMax — lightning/sparse
attention, CISPO; ByteDance Seed — verl/HybridFlow, DAPO, UltraMem.
Kõik kuus lipulaeva on MoE, aktiivne osa 3–6% koguarvust (ühe tabeli
meetodiga: Kimi 3,7%, MiniMax M3 5,4%, ERNIE 5.5 Flash 5,0%).
Allikad: https://blog.prompt20.com/posts/chinese-ai-labs-complete-guide/ ,
https://industrycontents.com/chinese-ai-models-labs-licences-prices/

## 7. Viimase aja uudised (kontrollitud 14.12.2026)

**Fakt:** 14.12.2026 changelog ühe trackeri meetodiga: 27 mudelit
lisatud kataloogidesse, nende seas GPT-6 Healthcare variandid, Ergo 1.0
teenustesse, GLM-5.4 ja Kimi K3.1 Pro Fast uutesse teenustesse,
Oathbreaker Qwen4 35B-A3B Abliterated. Uut Hiina lipulaeva viimase
45 minuti uudistes ei olnud; detsembri lained on GLM-5.4 (02.12),
MiniMax M4 (03.12), Qwen4-35B-A3B (04.12) — kõik ülal kaardistatud.
Allikas: https://modelcompare.dev/changelog/2026-12-14

## Kuumad leiud

1. **Fakt:** Detsembris 2026 on kuuest laborist ainult DeepSeeki
   lipulaev täisavatud MIT kaaludega; Qwen, Zhipu ja MiniMax hoiavad
   uusima mudeli API-s ja avavad eelmise või väiksema. "Hiina = avatud"
   ei ole enam üks lause.
2. **Fakt:** Doubao 419 miljonit igakuist kasutajat (QuestMobile,
   sept 2026) vs Qwen 158M ja DeepSeek 123M — suurim mudel kasutajate
   järgi on kinnine ja väljaspool Hiinat nähtamatu.
3. **Fakt:** Sama mudel, keeleti teine käitumine: Qwen2.5-7B pehme
   tsensuur hiina keeles 43,9% vs inglise 16,7% (264 küsimust, üks
   hindaja); keeldumiste loendamine näeb umbes kaheksandikku.
   Laborite vahe kuuekordne: ChatGLM 10% vs BaiChuan 60,2% keeldumist
   (PNAS Nexus, 145 küsimust).
4. **Fakt:** Eesti vestluses on DeepSeek-V3 (Elo 1457) ja Kimi-K2
   (1442) esireas, aga väike Qwen2.5-7B eesti keskmine 51,0 ja
   EN-ET tõlge BLEU 5,1 — skaala kannab, päritolu üksi ei kanna.
5. **Teooria:** Avatuse nihe järgib raha, mitte ideoloogiat: börsi- ja
   tokenimüügilaborid müüvad uusima kõigepealt, DeepSeek annab ära,
   sest tema rahastus ja turundus on teistsugused.

## Järjekorda lisatud

- Qwen4-35B-A3B, DeepSeek V4.1-Flash ja Kimi K3.1 Pro eesti number
  EstLLM 8 testi ja eesti areeniga; võrdlus EstLLM-8B-ga (pakist 17).
- MiniMax M4 ja GLM-5.4 kaalude ilmumise kontroll: kas lubatud avatus
  saab teoks ja millise litsentsiga (pakist 17).
- Doubao/Seed väljaspool Hiinat: Dola, BytePlus kataloog, Seed-OSS
  tuletised — kinnise lipulaeva varjukülg (pakist 17).
- Pehme tsensuuri mõõtmine eesti keeles: sama küsimustik eesti,
  inglise ja mandariini keeles kuue labori API-del, keeldumine vs
  sisuline vastus eraldi (pakist 17).
