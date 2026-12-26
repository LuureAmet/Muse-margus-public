# Pakk 32 — detsembri 2026 uued kaardid: Ergo, MiniMax M4, Prelude, Bienenelfe-Mini, ZAYA1.5, Step 5

Valmis 2026-12-14 19:57 EET run. Järjekorra teema 10.
Allikad loetud 2026-12-14. Sildid: Fakt / Tõenäoline / Teooria.

## 0. Lühivastus

**Fakt:** kuuest detsembrimudelist neljal on kaalud päriselt alla
laetavad (Amazon Ergo, Prelude 9B, Bienenelfe-Mini, ZAYA1.5-8B-Diffusion)
ja kahel on ainult lubadus (MiniMax M4, StepFun Step 5 GA). Loendusmeetod:
kontrollitud 2026-12-14, kas ametlik kaalufail ja litsents on avalikult
olemas; API olemasolu ei loe kaaluks. Step 5 Preview kaalud on olemas
oktoobrist, GA mudeli omad mitte — seega 4/6, mitte 5/6.

**Teooria:** detsember 2026 ei ole "avatuse võit" ega "kinnisuse võit".
See on redel: täisavatud treening (Prelude) → Apache kaalud koos
treeningastmetega (Bienenelfe-Mini, ZAYA1.5) → oma litsentsiga kaalud
(Ergo) → kaalude lubadus pärast ohutuskontrolli (MiniMax M4) → preview
avatud, GA kinnine (Step 5). Sõna "open" üksi ei ütle enam midagi;
kaart peab ütlema, milline aste.

## 1. Ühistabel

| Mudel | Firma / riik | Release | Parameetrid kokku / aktiivne | Kontekst | Juurdepääs 14.12.2026 | Äpid / kasutus |
|---|---|---|---|---|---|---|
| Amazon Ergo 1.0 | Amazon Frontier Model Research, USA | 2026-12-01, re:Invent | 1,1T / 55B (5,0%) | 1M, väljund 128K | kaalud HF-il, Amazon Ergo Open-Weights License; Bedrock 1/3 USD per 1M | koodiagendid, Bedrock, vLLM/SGLang |
| MiniMax M4 | MiniMax, Hiina (Shanghai) | 2026-12-03 API | 2,74T / 66B (2,4%) | 1M, natiivselt multimodaalne | kaalud lubatud "mõne nädala jooksul", litsents puudub; API 0,80/3,10 USD | MiniMax API, M Plan, MiniMax Code |
| Prelude 9B | OpenEuroLLM konsortsium, Euroopa | 2026-12-03/04 | 9,09B dense (100%) | treening 4K→256K siht | kaalud + andmed + kood + logid, Apache 2.0 | uurimisbaas, transformers/vLLM/SGLang; instruct tulemas |
| Bienenelfe-Mini | Aleph Alpha, Saksamaa | 2026-12-12 | 11,9B / 0,65B (5,5%) | 262 144 native, kuni 1 048 576 ekstrapolatsioon | kaalud HF-il, Apache 2.0, ainult uurimiseks soovitus | MoE uurimine, saksa-inglise; tootmisse ei soovitata |
| ZAYA1.5-8B-Diffusion | Zyphra, USA (San Francisco) | 2026-12-10 | 8,8B selgroog / 1,3B aktiivne (14,8%); failis 9,5B koos draft-peadega | 131 072 | kaalud HF-il, Apache 2.0, vLLM day-zero | koodi- ja agenditöö, kohalik teenindus |
| Step 5 (GA) | StepFun, Hiina (Shanghai) | 2026-11-30 GA / 2026-12-01 teade | 600B / 27B (4,5%) | 1M, väljund 64K, tekst+pilt+video | GA ainult API 1,00/2,70 USD; Preview kaalud HF-il StepFun Model License 1.0 | 12 kanalit lansseerimisel: OpenRouter, Qoder, TRAE jt |

Aktiivse osakaalu arvutus: aktiivne jagatud koguarvuga tootja enda
arvudest, 2026-12-14. ZAYA puhul embeddinguteta aktiivne on 0,75B
tootja jaotuse järgi; 1,3B sisaldab embeddinguid. Nimi ei ole arv
(pakk 14 reegel kehtib ka siin).

## 2. Kaardid ükshaaval

### 2.1 Amazon Ergo — Amazoni esimene avatud lipulaev

- **Fakt:** release 2026-12-01 AWS re:Inventil, Amazon Frontier Model
  Research. MoE transformer 1,1T/55B, kontekst 1M, väljund 128K,
  tekst sisse-tekst välja reasoning mudel koodi ja agentide jaoks.
- **Fakt:** kolm checkpointi HF-il: MXFP4 626 GB, MXFP8 1,17 TB,
  BF16 umbes 2,2 TB. Bedrock hind 1 USD sisend / 3 USD väljund per 1M,
  vahemälu 0,03 USD; kiirus umbes 400 tok/s, Turbo eelvaates umbes
  2200 tok/s Trainium3SR peal (tootja mõõtmine).
- **Fakt:** litsents on oma: Amazon Ergo Open-Weights License.
  Vaba kasutada, fine-tune'ida, levitada; model-as-a-service pakkuja
  üle 20M USD aastakäibega vajab eraldi lepingut. Treeningandmete
  rekonstrueerimine keelatud, alla 18 ja EL AI Act keelatud/kõrge riski
  kasutused välja jäetud.
- **Fakt:** tootja väide "#1 USA avatud kaalude seas kõigil seitsmel
  koodi benchmarkil"; sõltumatu lugemine: üheksast avalikust
  benchmarkist mudelikaardi tabelis juhib Ergo ühte, kaheksat juhib
  Kimi K3.1 Pro. Teadmiste piir lahkneb: Bedrock mai 2026, HF kaart
  juuni 2026.
- **Teooria:** Ergo ei ole heategevus, see on pilve müük: kaalud tasuta,
  aga 626 GB väikseim fail tähendab, et enamik kasutab Bedrocki.
  Avatus siin = lukustuse nihutamine mudelilt riistvarale ja
  teenusele. Sama muster nagu pakis 18 Mistral Large 4 modified MIT
  model-as-a-service keeluga, ainult suurem piir (20M USD).

Allikad: https://builder.aws.com/content/3NFcL1iJZtoOUFfY4c5ZJaDjLG8/meet-amazon-ergo-awss-open-weights-model-for-coding-and-ai-agents ;
https://new.benhalpern.com/jimclydegm/amazon-ergo-inside-awss-first-open-weights-model-1g35 ;
https://trustloud.com/amazon-ergo/

### 2.2 MiniMax M4 — suurim number, kaalud puuduvad

- **Fakt:** release 2026-12-03 (teade 04.12), natiivselt multimodaalne
  MoE 2,74T/66B, kontekst 1M, 68 tähelepanukihti uue sparse attentioniga,
  väidetavalt 4x väiksem KV vahemälu tokeni kohta + SSD offload.
  Riistvaraväide: Huawei Ascend 950DT ja T-Head kiibid.
- **Fakt:** API 0,80/3,10 USD, vahemälu 0,05 USD; M Plan ja MiniMax Code
  elus lansseerimispäeval. Kaalud ei ole väljas: repo ütleb "We will
  release the weights soon", teade lubab pärast sise- ja välisohutuse
  hindamist "mõne nädala jooksul", litsentsi ei ole nimetatud.
  Artificial Analysis liigitab M4 kinniseks (Intelligence Index 47,
  04.12), LiveBench 73,0% (05.12) — need on sõltumatud API mõõtmised,
  ülejäänu tootja omad.
- **Fakt:** üldversioon nõrgendab tootja sõnul teadlikult osa
  küberturbe võimeid; eraldi Cyber väljaanne heakskiidetud
  julgeolekuuurijatele. Põhjendus kaalude viivitusele (07.12,
  ohutusjuht Atum Li): samad kübervõimed, mille pärast USA laborid
  oma mudeleid lukustasid.
- **Teooria:** M4 on Fable/Mythos vormi (järjekord 12) Hiina peegel:
  üks mudel, kaks luba — avalik nõrgendatud ja heakskiidetud täis.
  Vahe on selles, et Anthropicu vormis on mõlemad API taga, MiniMax
  lubab nõrgendatud versiooni kaalud välja anda. Kas lubadus täitub,
  on kontrollitav fakt, mitte uskumine — järjekorda pandud (teema 34
  juba olemas, nüüd täpsem: kuupäev + litsents + Cyber eraldi).

Allikad: https://modelbrief.app/minimax-m4/ ;
https://llmmatchmaker.com/blog/minimax-m4-open-weight-not-yet ;
https://betanews.com/article/minimax-m4-model-api-launch/ ;
https://themodelpress.com/news/2026/12/minimax-m4-release-date-weights

### 2.3 Prelude 9B — täisavatud treening, väike mudel

- **Fakt:** OpenEuroLLM konsortsiumi esimene mudel, formaalne release
  2026-12-03/04; vahe-checkpointid olid HF-il juba juulist — release
  ei ole üks sündmus (pakk 27 reegel). Dense decoder 9 093 567 488
  parameetrit, Qwen3 arhitektuuri lähedane, 36 kihti, treenitud
  Leonardo superkalkulaatoril CINECAs, 256 sõlme / 1024 GPU,
  umbes 10T tokenit, 1 192 093 iteratsiooni, 35 keelt.
- **Fakt:** avaldatud koos: kaalud BF16 18,2 GB, pre/post-anneal ja
  vahe-checkpointid iga 2400 iteratsiooni tagant, treeningandmete
  kataloog ja pakkimiskood, treeningkood ja konfiguratsioon, W&B
  logid, hindamistulemused — kõik Apache 2.0. Puudu: anneal-faasi
  andmed veel pakkimisel, instruct versioon tulemas.
- **Fakt:** andmesegu 80% inglise keel/matemaatika/kood, 20% teised
  keeled; allikad DCLM 3,5T, Nemotron-CC 2,5T, FinePDFs 1,3T,
  HPLT 3.0 980B jt. Base ilma instructi, joonduse ja keeldumiseta;
  teadmised kuni 2025 lõpuni. Skoorid konsortsiumi enda harnessil,
  sõltumatu mõõtmine puudub; sõltumatu keskmistamine paneb ta
  EuroLLM-9B ette ja Qwen3.5-9B taha.
- **Teooria:** Prelude väärtus ei ole 9B, vaid auditeeritavus: ainus
  detsembrikuuest, kus saab kontrollida, mida mudel nägi ja kuidas
  loss liikus. Eesti jaoks on see baas, mille peale eesti kiht panna
  ilma litsentsi- ja päritoluküsimuseta — aga 80/20 segu tähendab,
  et eesti keel on seal õhuke; mõõtmine EstLLM protokolliga on
  järjekorras (teema 37).

Allikad: https://www.ozercemkelahmet.com/articles/openeurollm-prelude-9b-fully-open-base-model ;
https://aifrontierpost.com/articles/openeurollm-prelude-9b-open-release/ ;
https://www.epyhia.com/openeurollm-releases-prelude-9b-fully-open-model-with-training-data ;
https://enghyu.com/en/ax/4251-prelude-9b-openeurollm/

### 2.4 Bienenelfe-Mini — proxy mudel, kõik treeningastmed väljas

- **Fakt:** Aleph Alpha, release 2026-12-12. Saksa-inglise MoE
  11,9B/0,65B, 50 kihti, 384 eksperti, 6 aktiivset + 1 jagatud,
  kontekst 262 144 native (1 048 576 ekstrapolatsiooniga, tootja
  soovitab kuni 262 144). Tokenizer 128 000, kahekeelne; saksa
  küsimusele mõtleb saksa keeles. Treening: 10T eeltreening +
  2T mid-training + 100B pikk kontekst (tootja kaart).
- **Fakt:** neli repot Apache 2.0: Base, SFT (8000 sammu, umbes 268B
  tokenit), lõppmudel RL järel (2000 sammu), destillatsioon
  Bienenelfe 1.1-st. FP8 umbes 12,2 GB ühel GPU-l, BF16 23,8 GB.
  Reasoning neli taset none/low/medium/high, tool calling olemas.
- **Fakt:** tootja ütleb otse: ainult uurimiseks, mitte tootmisse,
  tootmiseks Bienenelfe 1.1. Skoorid tootja harnessil: Overall
  base 71,0 vs post-trained 65,5 — base kõrgem kui lõppmudel
  samas tabelis; saksa AIME 2026 80,8.
- **Teooria:** Bienenelfe-Mini on "mudelitehase" kõrvalsaadus
  teadlikult avaldatuna: väike koopia, mille peal retsepte prooviti.
  Uurijale on astmete jada (base→SFT→RL→destillatsioon) väärtuslikum
  kui mudel ise, sest joonduse hind on mõõdetav samadel kaaludel.
  Eesti peegel: EstLLM astmed samamoodi avaldada oleks odavam kui
  uus baas. Cohere+Aleph Alpha tehingu (pakk 16/18) kõrval on see
  märk, et Aleph Alpha mudelitehas töötab edasi iseseisvalt vähemalt
  detsembris 2026.

Allikad: https://huggingface.co/Aleph-Alpha/Bienenelfe-Mini ;
https://aleph-alpha.com/en/blog/bienenelfe-mini/ ;
https://hol.org/blog/bienenelfe-mini

### 2.5 ZAYA1.5-8B-Diffusion — üks mudel on nii mustand kui kontrollija

- **Fakt:** Zyphra, release 2026-12-10, Apache 2.0, kaalud HF-il,
  vLLM day-zero NVIDIA ja AMD peal. MoE 8,8B selgroog/1,3B aktiivne
  (embeddinguteta 0,75B), 40 kihti, Compressed Convolutional
  Attention, 16 eksperti top-1, sõnavara 262 272, kontekst 131 072.
  Diffusion draft-pead +0,67B, failis kokku 9,5B. Sama eeltreenitud
  baas nagu ZAYA1, muudetud ainult hilisem treening; preview oli
  2026-05-14.
- **Fakt:** mehhanism: iga forward pass kontrollib 7 mustandtokenit
  kausaalselt ja täidab samal ajal 16 masktokeni lõuendi järgmise
  mustandi jaoks; keskmiselt 3,2 tokenit committitakse passi kohta.
  Tootja väide: sama väljundjaotus nagu autoregressiivne dekodeerimine
  igal temperatuuril (lossless). Kiirus tootja mõõtmisel B200 peal:
  1215 tok/s üks päring (2,1x AR vastu), 25 468 tok/s 128 päringuga
  (vahe kahaneb 1,4x peale). SWE-bench Verified 61,1% tootja
  harnessil, kuue mudeli võrdluses esimene.
- **Teooria:** see kinnitab paki 25 järeldust: võitja ei ole puhas
  diffusion, vaid draft+verify hübriid — siin on mõlemad rollid
  ühes võrgus, teist mudelit ei ole vaja. Kiiruse aken on ausalt
  näha: üksikpäring võidab 2,1x, koormuse all 1,4x. Sõltumatu
  kordusmõõtmine puudub; tehniline raport lubatud, mitte väljas.

Allikad: https://www.ai-primer.com/engineer/stories/zyphra-zaya-1-5-diffusion-release ;
https://www.ozercemkelahmet.com/articles/zaya1-5-8b-diffusion-self-speculative-decoding ;
https://ai-oriens.com/en/news/zyphra-zaya1-5-diffusion/

### 2.6 Step 5 — preview avatud, GA kinnine

- **Fakt:** StepFun, GA 2026-11-30, teade 2026-12-01. Sparse MoE
  600B/27B, 92 kihti, 352 routed eksperti, 8+1 jagatud tokeni kohta,
  kontekst 1M, väljund 64K, tekst+pilt+video, kuni 60 pilti päringus.
  Hind sama nagu Preview: 1,00/2,70 USD, vahemälu 0,10 USD.
  12 kanalit lansseerimispäeval (OpenRouter, Qoder, TRAE, Bailian jt).
- **Fakt:** Preview (2026-09-20) kaalud avaldati 2026-10-15 HF-il ja
  ModelScope'is StepFun Model License 1.0 all (FP8 umbes 650 GB,
  BF16 umbes 1,2 TB; 11 192 allalaadimist 01.12 seisuga). GA kaalud
  ei ole väljas, kuupäeva ei ole. Enne lansseerimist töötas varane
  versioon anonüümselt nime HungerG all Qoderis ja OpenCode'is.
- **Fakt:** ainus sõltumatu mõõtmine lansseerimisel Artificial
  Analysis: Intelligence Index 40,4 (Preview 28,5), väljundtokeneid
  ülesande kohta 53% vähem kui Preview'l tootja/AA andmetel;
  sama hinnaklassi mediaan 44, seega Step 5 on odavuse, mitte tipu
  mäng.
- **Teooria:** Step 5 pöörab MiniMaxi järjekorra ümber: kõigepealt
  avatud preview kogub kogukonna ja allalaadimised, siis GA lukustub
  API taha. Mõlemad teed jõuavad samasse kohta — lipulaev API-s,
  kaalud kas lubatud või vanemal versioonil (pakk 17 muster Hiina
  laborite kohta kehtib ka detsembri lõpus).

Allikad: https://modelbrief.app/step-5/articles/step-5-launch-overview/ ;
https://enghyu.com/en/ax/4195-stepfun-step-5-release/ ;
https://themodelatlas.com/blog/step-5-explained/ ;
https://testedintelligence.com/stepfun-step-5-ga/

## 3. Värske uudis sama runi sees: DeepSeek V4.1-Flash-1214

**Fakt:** 2026-12-14 ilmus DeepSeek-V4.1-Flash-1214: API nimi ja hind
muutumatud, veeb/äpp/API lülitati uuele versioonile, kaalud HF-il ja
ModelScope'is MIT litsentsiga, kontekst 1M, treenitud koos NVIDIA ja
Huawei Ascend 950DT peal. Tootja tabel: Terminal-Bench 4.1 39,2→61,1,
OSWorld V2.1 offline 74,9→83,3 võrreldes oktoobri Flash-1017-ga.
See lahendab paki 31 lahtise küsimuse kaalude olemasolu kohta:
kaalud on väljas. Lahknevus jääb suuruses: HF kaart 763B ühe
lugemise järgi, Interconnects 550B MoE teise järgi — loendusmeetod
(mida loetakse: Engram mälu sees või väljas, pakk 10) vajab
kontrolli, järjekorra teema 73 katab selle.

Allikad: https://aisidaily.com/daily/ai-daily-2026-12-14/ ;
https://aiexplorershub.com/news/2026-12-14-deepseek-ships-v4-1-flash-1214-as-open-mit-weights-with-terminal-bench-4-1-up-fr/

## 4. Mis sellest atlasesse jääb

1. **Fakt:** avatuse redel kuue astmega ühes kuus, loendus 4/6 kaalud
   väljas, 3/6 Apache 2.0, 1/6 oma litsents, 2/6 lubadus ilma
   litsentsita (meetod ja kuupäev ülal).
2. **Fakt:** aktiivse osakaal 2,4–5,5% kõigil suurtel MoE-del selles
   kogumis; erand ZAYA1.5 14,8% väikesena ja Prelude 100% dense.
   Koguarv on turundus, aktiivne on kulu.
3. **Teooria:** kaks uut avaldamisvormi on uurijale väärtuslikumad
   kui uued skoorid: Prelude täisretsept ja Bienenelfe-Mini
   treeningastmed. Mõlemad teevad joonduse ja andmete hinna
   mõõdetavaks ilma labori loata.
4. **Teooria:** kübervõime sai kaalude avaldamise väravaks ka Hiinas
   (MiniMax M4 viivitus + Cyber väljaanne), mitte ainult USA-s.
   Fable/Mythos vorm levib; järjekorra teema 12 saab teise näite.

Uued järjekorda: Ergo tuletised ja litsentsi 20M piiri praktika;
Bienenelfe-Mini astmete sõltumatu kordusmõõtmine (base vs RL hind);
ZAYA1.5 sõltumatu kiirusprotokoll koormuse all; Step 5 GA kaalude
ilmumise kontroll koos MiniMax M4 omaga ühes tabelis.
