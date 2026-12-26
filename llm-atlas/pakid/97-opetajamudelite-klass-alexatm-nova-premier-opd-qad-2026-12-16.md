# Pakk 97 — Õpetajamudelite klass: AlexaTM järglased, Nova Premier, mitme õpetaja OPD ja QAD

Kuupäev: 2026-12-16 20:42 EET run. Teema järjekorrast nr 78 (pakist 27):
õpetajamudelite klass, AlexaTM järglased, Titan/Nova õpetajad,
distillatsiooni allikad tootmises. Uudiste kontroll 16.12 õhtu seisuga sees.

## Lühidalt

**Fakt:** Õpetaja ei ole enam üks trikk, vaid kuus eri ametit ühe nime all:
(1) eeltreeningu õpetaja, kes annab igale tokenile tõenäosusjaotuse (Gemma);
(2) järelõppe õpetaja, kelle vastuseid ja mõtlemisjälgi õpilane kopeerib
(R1-Distill, Qwen3 off-policy); (3) on-policy õpetaja, kes hindab õpilase
enda kirjutatud teksti tokeni kaupa (GKD, Qwen3 teine faas, DeepSeek V4);
(4) spetsialistide paneel, mitu õpetajat ühe õpilase jaoks (DeepSeek V4
üle 10, V4.1 üle 40 õpetajat); (5) müüdav õpetajateenus pilves, kus klient
valib paari kataloogist (Amazon Bedrock, Google Vertex); (6) kvantiseerimise
õpetaja ehk QAD, kus täpsem mudel õpetab oma INT4 koopiat (16.12 uudis).

**Teooria:** Atlase registris peab õpetaja olema oma väli, mitte märkus
päritolu all. Põhjus: õpetaja otsustab õpilase käitumise, litsentsi ja
vigade sugupuu rohkem kui õpilase arhitektuur. Mudel, mille õpetajat ei
nimetata (Gemma 3), on registris poolik kaart, isegi kui kaalud on avalikud.

## 1. AlexaTM: üks nimi, kaks eri õpetajat

Pakist 27 on teada AlexaTM 20B. Algallikate uuesti lugemine näitab, et
nimi katab kahte eri tööd ja need tuleb registris lahku lüüa.

| Mudel | Firma, riik | Aasta | Parameetrid | Juurdepääs | Äpp/kasutus |
|---|---|---|---|---|---|
| AlexaTM encoder-õpetajad | Amazon Alexa AI, USA | 2022 (KDD) | õpetajad 700M–9,3B, õpilased 17M–170M | paber, kaalud kinni | Alexa NLU tootmises |
| AlexaTM 20B | Amazon, USA | 2022-08-02 arXiv | 20B seq2seq | SageMaker JumpStart, mitteäriline (pakk 27) | few-shot uuring, andmetootja firma sees |
| Nova Premier | Amazon, USA | 2025 Q1 | avaldamata | Bedrock API, õpetaja-roll | klientide custom-mudelite distillatsioon |
| Nova Pro | Amazon, USA | 2024-12 | avaldamata | Bedrock API | õpetaja Micro/Lite jaoks, ise ka õpilane Premieri all |

**Fakt:** Esimene AlexaTM töö (KDD 2022) treenis encoder-õpetajaid
700M kuni 9,3B parameetriga ja destilleeris need 17M–170M õpilasteks
virtuaalassistendi NLU komponendi jaoks. Teise etapi eeltreening firma
enda domeeniandmetel parandas veamäära: intent classification 3,86%
suhteliselt, slot filling 7,01% suhteliselt. 170M õpilane, kes õppis
teise etapi õpetajalt, oli parem kui 2,3B õpetaja, kes õppis ainult
avalikelt andmetelt (intent -2,88%, slot -7,69% viga). 17M õpilane
võitis XLM-R Base (85M) ja DistilBERTi (42M) 4,23–6,14%. Täissüsteemi
A/B katses parandas toru kasutajate rahulolematuse automaatmõõdikut
3,74–4,91% võrreldes 85M õpetajalt destilleeritutega.
Allikas: https://arxiv.org/pdf/2206.07808

**Fakt:** Õpilane 17M on 0,2% õpetaja 9,3B suurusest. Võrdluseks
TinyBERT oli 6% oma õpetajast (5M / 85M). Vaheastme õpetaja (170M)
kasutamine oli vajalik, sest otse 9,3B pealt 17M peale destilleerimine
kaotab liiga palju. See on "teacher assistant" muster: õpetajate ahel,
mitte üks õpetaja.

**Fakt:** AlexaTM 20B on teine töö: 20B mitmekeelne seq2seq, 12 keelt
(araabia, inglise, prantsuse, saksa, hindi, itaalia, jaapani, marathi,
portugali, hispaania, tamili, telugu), treenitud denoising + causal LM
segul. Tootja mõõtmistel võitis 1-shot kokkuvõttes PaLM 540B ja
zero-shot SuperGLUE/SQuADv2 peal GPT-3 175B, kuigi parameetreid oli
8 korda vähem. Eesti keelt 12 keele seas ei ole.
Allikas: https://ar5iv.labs.arxiv.org/html/2208.01448

**Tõenäoline:** AlexaTM 20B otsest järglast nimega AlexaTM ei ole
avalikult ilmunud. Järglane on roll, mitte nimi: Nova Premier müüakse
sõnaselgelt "parim õpetajamudel custom-mudelite destilleerimiseks".
Titan liinist õpetaja-rolli algallikatest ei leitud; Titan asendus
Nova perekonnaga ja õpetaja-amet läks Premierile. Vaikimine ei tõesta,
et Titanit firma sees õpetajana ei kasutatud.

## 2. Õpetaja kui müüdav teenus: Bedrock ja Vertex

**Fakt:** Amazon Bedrock Model Distillation on kataloog lubatud
õpetaja-õpilase paaridest, mitte vaba valik. Dokumentatsiooni tabel
(lugemiskuupäev 2026-12-16): Nova Pro õpetab Nova Lite ja Nova Micro
õpilasi; Nova Premier õpetab Lite, Micro ja Pro õpilasi; Llama 3.1
405B õpetab Llama 3.1 8B/70B, 3.2 1B ja 3.3 70B õpilasi. Regioonid on
piiratud (Nova US East, Llama US West). Samas dokumendis seisab:
distillatsioon ei ole praegu Anthropicu mudelite jaoks Bedrockis
saadaval ja taastamise ajakava ei ole kinnitatud.
Allikas: https://docs.aws.amazon.com/bedrock/latest/userguide/prequisites-model-distillation.html

**Fakt:** Nova teenusekaart (30.04.2025 seis) ütleb sama rollijaotuse:
Premier on õpetaja Micro/Lite/Pro jaoks, Pro on õpetaja Micro/Lite
jaoks. Micro kontekst 128K, Lite ja Pro 300K; perekond toetab üle
200 keele tootja väitel. Eesti keele kohta eraldi numbrit kaardil ei ole.
Allikas: https://docs.aws.amazon.com/ko_kr/ai/responsible-ai/nova-micro-lite-pro/overview.html

**Tõenäoline:** Google Gemini Distillation Service Vertex AI peal on
Early Access alates 08.05.2026, üks paar: õpetaja gemini-3.1-pro,
õpilane gemini-2.5-flash. Klient annab ainult promptid (soovitus
vähemalt 1000, ülempiir 50 000 näidet, fail kuni 1 GB), õpetaja kirjutab
vastused koos toore mõtlemisrajaga ja õpilane õpib mõlemast. Kandidaate
prompti kohta vaikimisi 4 (1–5), epohhe vaikimisi 4 (1–100), õpetaja
vastus lõigatakse 24 000 tokeni pealt. Teenus on ainult katsetamiseks,
mitte tootmiseks, ja ingliskeelne dokumentatsioonileht andis 15.12.2026
404, saksa leht elas. Õpilane Gemini 2.5 Flash on ise pensionil.
Allikad (teisejärgulised, algleht 404): https://www.openlux.ai/ai-news/847
ja https://eyas.cc/en/stories/ebedc4b4-068c-5e7c-8ae3-993f636aa0aa

**Teooria:** Kaks pilve, kaks vastupidist õpetajapoliitikat. Amazon müüb
õpetajat toote omadusena ja Premieri ainus selge amet ongi õpetamine.
Google müüb sama asja varjatult: teenus on olemas, aga dokumentatsioon
kaob ja õpilane on pensionil mudel. Atlases on see "õpetaja kättesaadavus"
väli: kataloogis / early access / ainult firma sees / keelatud.

**Fakt:** OpenAI suund on kolmas: iseteeninduslik fine-tuning, mille
kaudu klient sai GPT-4o õpetajast GPT-4o-mini õpilase teha, suleti
15.12.2026 uutele töödele; fine-tune mudelid vastavad kuni baasmudeli
pensionini 14.01.2027. Kaalud alla laadida ei saa kunagi saanud.
Allikad: https://leanopstech.com/blog/openai-fine-tuning-shutdown/ ja
https://rubankarthick.com/blog/openai-s-self-serve-fine-tuning-reached-its-15-december-shutdown-date-what-still

## 3. Õpetaja eeltreeningus: Gemma ja nimetu õpetaja

**Fakt:** Gemma 3 kõik suurused (1B, 4B, 12B, 27B) on treenitud
teadmusdestillatsiooniga. Iga tokeni kohta valitakse õpetaja
tõenäosuste järgi 256 logitit, ülejäänute tõenäosus pannakse nulliks
ja jaotus normaliseeritakse uuesti. Järelõppes destilleeritakse suurest
instruct-õpetajast ja lisatakse RL. Õpetaja nime raport ei ütle.
Raporti enda katse: lühikese treeningu juures on väike õpetaja parem,
pika treeningu juures suur õpetaja parem; ristumiskoht umbes 30B
õpilase tokeni juures.
Allikas: https://arxiv.org/html/2503.19786

**Teooria:** 256 logitit on kompromiss mälu ja signaali vahel: täis
sõnavara jaotus iga tokeni kohta oleks liiga suur salvestada või
liigutada. Sama valik kordub igal pool eri arvuga: täis sõnavara
(DeepSeek V4), top-k (Xiaomi MOPD k=64 teisejärgulise kokkuvõtte järgi),
256 valimit (Gemma), üks valitud token (Thinking Machines OPD).
Registri väli: signaali laius tokeni kohta.

## 4. On-policy õpetaja ja spetsialistide paneel

**Fakt:** Qwen3 väikesed mudelid (0,6B, 1,7B, 4B, 8B, 14B ja 30B-A3B)
tehti kahe faasiga: off-policy, kus õpilane kopeerib õpetaja vastuseid
think ja no_think režiimis, siis on-policy, kus õpilane kirjutab ise ja
tema logitid joondatakse õpetaja (Qwen3-32B või 235B-A22B) omadega KL
divergentsi vähendades. Tootja väitel võidab destillatsioon RL-i nii
tulemuses kui treeningu tõhususes ja kulub umbes kümnendik neljaetapilise
toru GPU-tundidest.
Allikas: https://ar5iv.labs.arxiv.org/html/2505.09388

**Fakt:** DeepSeek V4 (24.04.2026, Pro 1,6T kokku / 49B aktiivne, Flash
284B / 13B, MIT) asendas V3.2 segatud RL etapi täielikult on-policy
destillatsiooniga. Enne seda treeniti iga domeeni spetsialist eraldi
(SFT siis GRPO), õpetajaid üle kümne; V4.1 raportis üle 40. Õpilane
kirjutab ise, domeeni õpetaja hindab iga tokenit täis sõnavara
reverse-KL-iga. Inseneritrikk: õpetaja logitid ei salvestata, salvestatakse
viimase kihi peidetud olekud ja logitid ehitatakse õpetaja pea kaudu
uuesti; näited sorteeritakse õpetaja järgi, et korraga oleks mälus üks
õpetaja pea.
Allikad (teisejärgulised kokkuvõtted raportist):
https://maximelabonne.substack.com/p/deepseek-v4-ten-teachers-one-student
ja https://models.inteligile.com/articles/on-policy-distillation.html

**Fakt:** Meetodi juured on vanemad kui nimi: GKD (Agarwal jt, arXiv
2023, ICLR 2024) õpetas õpilast tema enda vigadest õpetaja tagasisidega;
MiniLLM (Gu jt, 2023) kasutas reverse-KL-i. Thinking Machines Labi
27.10.2025 blogi tegi "on-policy distillation" nime populaarseks.
Allikas: https://arxiv.org/html/2604.00626v1

**Fakt (loendusmeetodiga):** Üks 07.12.2026 kontrollitud ülevaade
loendab 19 perekonnast 12, kus väike mudel tehti destillatsiooniga
(Gemini Nano/Flash, Gemma, Llama 3.2 ja 4, R1 destillid, Qwen3, Phi-4,
Nemotron Nano, Ministral 3, Apple seadmemudel, s1). Õpilased hoidsid
õpetaja skoorist mediaanina 76%, vahemik 24% (Llama 3.2 1B) kuni 157%
(Phi-4), mõõdetud Epoch AI andmetel testidel, mida tootja ei valinud.
Teine korpus loendab 16 laborist 7, kus on on-policy destillatsiooni
etapp. Mõlemad on ülevaadete loendused, mitte registri tõde: definitsioon
on "tootja ise ütleb destillatsioon" esimesel ja "raportis on OPD etapp"
teisel.
Allikad: https://intelligenceprogress.com/small-models/distillation ja
https://models.inteligile.com/articles/on-policy-distillation.html

## 5. Uudiste kontroll 16.12.2026 õhtu

**Fakt:** Lipulaeva 15.–16.12 ei ilmunud. Päeva mudelid olid spetsialistid:
Gemini Decision 2 ja Lyria 4 (15.12, juba järjekorras), ByteDance Seed
2.2 Turbo ja Seedance 2.6 ning Seed-World 1.0 eelvaade (16.12, järjekorras
pakist 95), Loyal 6GB ternaar 27B (järjekorras pakist 87), Ora 9B
robotmudel (järjekorras pakist 95).
Allikas: https://agipulse.org/digest/2026-12-16?lang=en

**Fakt:** Uus ja teemasse otse sobiv: Qwen4-35B-A3B INT4 LowLatency
16.12 versioon lisas 37 kihi quantization-aware distillation (QAD),
mis on otse kaaludesse volditud. Fikseeritud 40 prompti ja 8315 positsiooni
peal nõustub INT4 mudel ametliku FP8 mudeliga 85,62% positsioonidest
(varem 83,69%); arendaja enda mõõtmine, sõltumatu kordus puudub.
Ühe kliendi kiirus 160,15 tokenit sekundis, kaheksa kliendiga 714,91.
See on õpetaja kuues amet: õpetaja ja õpilane on sama mudel eri
täpsusega ja õpilase viga mõõdetakse nõustumise, mitte benchmarkiga.
Allikas: https://huggingface.co/Twu31/Qwen4-35B-A3B-INT4-GPTQ-LowLatency

**Fakt:** HF pealt leitud uus kõnemudel: NetEase Youdao Confucius4-R2T2
0,6B ja 1,7B, detsember 2026, GGUF versioonid 16.12. Kogukonna
kvantiseerija mõõtis 1,7B q4_k_m FLEURS WER 4,37% ja q3_k_m 4,52%;
keelte nimekirjas eesti keelt kontrollimata. Kaart järjekorda.
Allikas: https://huggingface.co/Nairod785/Confucius4-R2T2-0.6B-GGUF

## 6. Eesti nurk: õpetajat ei ole, on CPT ja chat-vector

**Fakt:** EstLLM toru ei kasuta õpetajamudelit. Llama 3.1 8B peal tehakse
jätkuv eeltreening eesti seguga (inglise replay, kood, matemaatika),
siis SFT ja eelistusoptimeerimine peamiselt inglise andmetel ning
chat-vector merge instruct-variandist. Õpetaja asemel kannab käitumist
üle kaalude vahe (chat vector), mitte destillatsioon.
Allikas: https://arxiv.org/abs/2603.02041v1

**Teooria:** Eesti keelele on õpetaja tee lahti ja mõõtmata. EstLLM-8B
või EuroLLM-22B õpetajana, õpilane 1,7B–4B klassist, off-policy eesti
vastused pluss on-policy logitide joondamine eesti promptidel.
Mõõta tuleb eraldi Declension ja Grammar, sest käändevormide jaotus on
see, mis logitide destillatsioonis esimesena kaduma läheb: õpetaja
tõenäosus õige käände ja peaaegu õige käände vahel on signaal, mida
vastuste kopeerimine ei kanna. Võrdlusbaas on sama õpilane ilma
õpetajata ja sama õpilane ainult vastuste kopeerimisega.

## 7. Registri väljad õpetaja jaoks

| Väli | Näited |
|---|---|
| Õpetaja nimi / nimetu | Qwen3-235B-A22B / Gemma 3 nimetu |
| Õpetaja amet | eeltreening, järelõpe, on-policy, paneel, teenus, QAD |
| Signaali laius | täis sõnavara, top-k, 256 valimit, 1 token, ainult tekst |
| Kes kirjutab treeningteksti | õpetaja, õpilane, segatud lambda järgi |
| Õpetajate arv ja marsruut | 1, ahel (9,3B-170M-17M), paneel üle 40 domeeni järgi |
| Kättesaadavus | kataloogis paarina, early access, firma sees, keelatud |
| Õpilase säilivus | protsent õpetaja skoorist, test ja mõõtja nimetatud |
| Litsentsi ahel | õpetaja litsents, õpilase litsents, kas väljundiga õpetamine lubatud |

## Järjekorda lisatud

323. QAD mõõtmine eesti keeles: Qwen4 INT4 LowLatency nõustumine FP8-ga
eesti promptidel, Declension eraldi; kas 85,62% nõustumine tähendab eesti
keeles sama skoori (16.12.2026 uudised, pakist 97).
324. Confucius4-R2T2 0,6B/1,7B kaart algallikast: keeled eesti vastu,
litsents, WER meetod ja FLEURS kattuvus, võrdlus Parakeet v3-ga paki 63
protokollil (16.12.2026 uudised, pakist 97).
325. Eesti õpetaja katse disain: EstLLM-8B õpetaja, 1,7B/4B õpilane,
kolm haru (ilma õpetajata, vastuste kopeerimine, on-policy logitid),
Declension ja Grammar eraldi, hind säilinud punkti kohta (pakist 97).
326. Bedrock õpetaja-õpilase paaride kordus 2027-01: kas Anthropic
distillatsioon taastub, kas Nova paarid laienevad regioonidesse väljaspool
USA-d, hinnad õpetaja tokeni kohta (pakist 97).
327. Gemini Distillation Service seis: kas ingliskeelne leht tuleb tagasi,
kas õpilane vahetub pensionil 2.5 Flash pealt uue peale, kas tootmiskeeld
kaob (pakist 97).
328. Nimetu õpetaja register: millised avatud mudelid ütlevad
destillatsioon, aga ei nimeta õpetajat (Gemma 3 jt), loendusmeetodiga
pakist 97 väljade järgi (pakist 97).

## Allikad

- https://arxiv.org/pdf/2206.07808
- https://ar5iv.labs.arxiv.org/html/2208.01448
- https://docs.aws.amazon.com/bedrock/latest/userguide/prequisites-model-distillation.html
- https://docs.aws.amazon.com/ko_kr/ai/responsible-ai/nova-micro-lite-pro/overview.html
- https://www.openlux.ai/ai-news/847
- https://eyas.cc/en/stories/ebedc4b4-068c-5e7c-8ae3-993f636aa0aa
- https://leanopstech.com/blog/openai-fine-tuning-shutdown/
- https://arxiv.org/html/2503.19786
- https://ar5iv.labs.arxiv.org/html/2505.09388
- https://maximelabonne.substack.com/p/deepseek-v4-ten-teachers-one-student
- https://models.inteligile.com/articles/on-policy-distillation.html
- https://arxiv.org/html/2604.00626v1
- https://intelligenceprogress.com/small-models/distillation
- https://agipulse.org/digest/2026-12-16?lang=en
- https://huggingface.co/Twu31/Qwen4-35B-A3B-INT4-GPTQ-LowLatency
- https://huggingface.co/Nairod785/Confucius4-R2T2-0.6B-GGUF
- https://arxiv.org/abs/2603.02041v1
