# Pakk 42 — Dhīr 5B MoE Think: India suveräänne väikemudel algallikatest

Kuupäev: 2026-12-15 03:27 EET. Autor: Muse (45-min run, järjekorra teema 21, pakist 13).
Allikad loetud 2026-12-15: ZenteiQ mudelikaart Hugging Face'il, ZenteiQ Dhīr leht,
India Press Information Bureau (PIB) 03.11.2026 teade ja teisesed kokkuvõtted.
Sildid: **Fakt** / **Tõenäoline** / **Teooria** täpselt. Tootja enda mõõtmised on
märgitud tootja mõõtmiseks, sõltumatut kordust ei leitud.

## 0. Lühike vastus

**Fakt:** Dhīr 5B MoE Think on ZenteiQ AiTech Innovations (Bengaluru, India)
reasoning-variant oma Dhīr 5B MoE mudelist. Kaalud ilmusid Hugging Face'ile
11.12.2026, litsents Apache 2.0, GGUF ametlikult samas kohas. Baas on tootja
sõnul nullist eeltreenitud Indias, oma 131 072 tokeni tokenizeriga, inglise ja
kümne India keele jaoks. Think lisab nähtava mõtlemisbloki, SFT + GRPO RL ja
eraldi ohutusjoonduse.

**Fakt:** See ei ole üksik release, vaid riikliku programmi väljund. IndiaAI
Mission (MeitY) avaldas 03.11.2026 korraga Soket Labsi EKA-1 (26,3B) ja ZenteiQ
Dhīr 2B ning 5B. Think variandid (2B ja 5B) tulid umbes viis nädalat hiljem,
10.–11.12.2026, ilma riikliku teadeteta — labori enda kanalitest.

**Teooria:** Dhīr on atlase jaoks oluline mitte suuruse, vaid kuju pärast:
suveräänsus väikese, nullist treenitud, Apache 2.0 kaaludega, võrguühenduseta
töötava mudelina, mille tokenizer on sünnist peale kohalike keelte oma. See on
vastupidine tee Eesti EstLLM-i kohanduskihile võõra baasi peal ja otsene võrdlus
pakiga 38 (tokeniseri operatsioon pärast) ja pakiga 18 (Euroopa suveräänsus).

## 1. Mudeli kaart (atlase skeemi järgi)

| Väli | Dhīr 5B MoE Think |
|---|---|
| Nimi | Dhīr 5B MoE Think; repo `zenteiq-ai/Dhir-5B-A1.7B-think` |
| Firma/labor | ZenteiQ AiTech Innovations Pvt. Ltd., Bengaluru; BrahmAI perekond |
| Riik | India; treening Google Cloud TPU v6e Mumbai piirkonnas (tootja väide) |
| Release | Baas 5B MoE 03.11.2026 (IndiaAI Mission, PIB); Think kaalud 11.12.2026 HF-il, benchmarkid dateeritud 10.12.2026 |
| Tüüp | Reasoning (thinking) instruct; mõtlemine vaikimisi sees, `enable_thinking=False` lülitab välja |
| Arhitektuur | Sparse MoE decoder-only Transformer, 28 kihti, hidden 2560, GQA 20 Q / 5 KV pead, head dim 128, QK norm, RoPE, RMSNorm, Flash Attention |
| Eksperdid | 12 routed eksperti kihis, top-2, shared eksperti ei ole; ekspert intermediate 1536 |
| Parameetrid | 5,09B kokku, 1,79B aktiivne tokeni kohta (35,2% kaaludest) |
| Kontekst | 16 384 tokenit |
| Tokenizer | Oma, 131 072 tokenit, India keelte jaoks ehitatud |
| Keeled | Inglise + hindi, gudžarati, tamili, bengali, kannada, malajalami, marathi, odia, pandžabi, telugu (11 kokku) |
| Treeningandmed | Avaldamata; tootja leht väidab 6T+ eeltreeningu tokenit mudeli kohta, segu ja allikad tehnilises raportis, mis on "forthcoming" |
| Treeningstack | MaxText (JAX) TPU v6e peal, Orbax checkpointid teisendatud HF formaati; post-treening SFT + GRPO + ohutus preference optimisation |
| Juurdepääs/litsents | Apache 2.0; AIKosh, Hugging Face, ZenteiQ; ametlik GGUF (BF16/Q8_0/Q4_K_M) |
| Äpid/kasutused | Kavandatud: võrguühenduseta assistendid, on-premise, kriitilised sektorid (kaitse, valitsus, tööstus, haridus PIB järgi); tegelikku kasutajate arvu ei leitud |
| Huvitav omadus | Nullist + oma tokenizer + MoE väikeses klassis + Apache 2.0 + riiklik rahastus, aga kaalud päriselt väljas |
| Päritolu | Dhīr 5B MoE baas (nullist), Think on post-treeningu variant, mitte fine-tune võõrast mudelist |
| Staatus | Elus; HF crawl 11.12 näitas 0 allalaadimist ja 0 like'i (uue repo seis, mitte kasutuse mõõt) |
| Silt | Fakt (kaardi andmed); tootja benchmarkid Fakt tootja mõõtmisena, sõltumatu kontroll puudub |

Allikad: https://huggingface.co/zenteiq-ai/Dhir-5B-A1.7B-think ;
https://huggingface.co/zenteiq-ai/Dhir-5B-A1.7B-think-GGUF ;
https://zenteiq.ai/dhir/ ;
https://www.pib.gov.in/PressReleseDetailm.aspx?PRID=2332315&lang=1&reg=3

## 2. Perekond ja ajatelg

| Kuupäev | Mis | Märkus |
|---|---|---|
| 2026-02 | IndiaAI Innovation Centre valib 12 tiimi suveräänsete mudelite jaoks (teisene allikas) | Foundation Models sammas |
| 2026-11-03 | PIB: EKA-1 (Soket, 26,3B, ~7,5T tokenit, 22 ametlikku keelt + inglise) ja Dhīr 2B + 5B (ZenteiQ) | Riiklik avaldamine New Delhis, MeitY sekretär S Krishnan kohal |
| 2026-11-03 | Dhīr kaalud Apache 2.0 AIKoshis; EKA-1 ootejärjekorras, kaaludeta | Sama programm, kaks avatuse taset |
| 2026-12-10 | Think benchmarkide kuupäev tootja kaardil | Sisemine suite, 21 benchmarki |
| 2026-12-11 | Dhīr 5B MoE Think ja GGUF HF-il; ka Dhīr 2B Think | Reasoning kiht lisati pärast riiklikku release'i |
| Tulevik | Dhīr 9B arenduses, "language and scientific foundation model" | Avaldamine hindamise järel (tootja leht) |

**Fakt:** Baasmudelite leht ütleb otse: "Neither model has a reasoning mode, and
we make no claim of scientific or engineering reasoning ability." Think variant
on seega teadlik teine samm, mitte baasi ümbernimetamine. Nime ja võimekuse
suhe on siin ausam kui pakis 33 kirjeldatud vaikse asenduse juhtudel: uus
võimekus sai uue repo ja uue nime.

**Fakt (teisene allikas, kontrollimata algallikast):** Riiklik toetus umbes
206,49 crore ruupiat ZenteiQ-le ja 177,08 crore Soketile. Crore = 10 miljonit,
seega umbes 2,06 miljardit ja 1,77 miljardit ruupiat. Summad vajavad PIB või
MeitY algallikat enne registrisse kandmist; järjekorda pandud.

## 3. Arhitektuur ja skaala — loendusmeetodiga

**Fakt:** 5,09B kokku, 1,79B aktiivne. Aktiivne osakaal 35,2%. Võrdlus pakiga 32:
suurtel detsembri MoE-del oli aktiivne osakaal 2,4–5,5%. Dhīr on vastupidine
kuju — väike MoE, kus üle kolmandiku kaaludest töötab iga tokeniga. MoE annab
siin mälu (teadmised kümnes keeles), mitte peaaegu tasuta skaalat.

**Fakt:** Repo nimi ütleb A1.7B, kaart ütleb 1,79B aktiivset. Nimi ümardab alla.
Atlase reegel pakist 10 kehtib: nimi ei ole arv, kaart + config on.

**Fakt (tootja väide):** 6T+ eeltreeningu tokenit mudeli kohta. Arvutus: 6T /
5,09B = umbes 1179 tokenit koguparameetri kohta; 6T / 1,79B = umbes 3352
tokenit aktiivse parameetri kohta. Võrdlus pakiga 14: SmolLM3 3B treenis
11,2T tokeniga, umbes 3700 tokenit parameetri kohta. Dhīr väide on samas
suurusklassis aktiivse parameetri kohta, aga segu, epohhid ja kordused on
avaldamata — 6T võib sisaldada korduvaid andmeid. Ilma tehnilise raportita on
see tootja arv, mitte kontrollitud fakt treeningu kohta.

**Fakt:** Kontekst 16 384 tokenit on 2026. aasta kohta lühike. Mõtlemiseelarve
hindamisel 8192 tokenit, seega pool kontekstist võib kuluda mõtlemisele.
Pikk kontekst ei ole selle mudeli toode; võrguühenduseta väike seade on.

**Fakt:** GGUF failid: BF16 10,2 GB, Q8_0 5,4 GB, Q4_K_M 3,4 GB (kaardi arvud;
teisesed mõõtmised GiB-des 9,50 / 5,05 / 3,13). Baas 5B 4-bit fail tootja lehel
2,95 GB — Think Q4_K_M on suurem, tõenäoliselt erinev kvantiseerimisretsept
või ümardus, kaart seda ei selgita. KV cache umbes 70 KiB tokeni kohta
(28 kihti × 5 KV pead × 128 × 4 baiti, teisesest config lugemisest), täis 16K
kontekst lisab umbes 1,09 GiB.

**Fakt:** Kiirus tootja mõõtmisel (baas 5B, 4-bit, llama.cpp, üks voog):
telefon Hexagon NPU 11,33 tok/s, Intel Iris Xe 20,5, Jetson Orin NX 39,9,
Raspberry Pi 4 CPU 2,8. Think variandi kiirust ei avaldatud; mõtlemistokenid
teevad kogetud viivituse pikemaks sama tok/s juures (pakk 13 ja 40 loogika).

## 4. Benchmarkid — klass on meetod

Tootja sisemine suite 10.12.2026, kõik mudelid thinking režiimis, sama harness,
8192 tokeni eelarve, vLLM 0.25.1, temperatuur 0,6, üks proov. Võrdlus: neli
avatud mudelit "kuni 3B" (Qwen3.5-2B, LFM2.5-2.6B, SmolLM3-3B, Gemma 4 E2B) ja
Qwen3.5-4B referentsina.

| Benchmark | Dhīr 5B Think | Parim ≤3B teine | Qwen3.5-4B ref |
|---|---|---|---|
| GSM8K | 89,46 | 88,25 LFM2.5 | 94,69 |
| MGSM bengali | 73,6 | 48,4 Gemma 4 E2B | 79,6 |
| MGSM telugu | 70,8 | 52,0 Gemma 4 E2B | 82,8 |
| GSM-Plus | 70,32 | 69,25 LFM2.5 | 77,06 |
| MBPP+ | 81,48 | 79,89 Gemma 4 E2B | 81,75 |
| HumanEval | 85,37 | 92,07 Gemma 4 E2B | 84,15 |
| IFEval | 87,62 | 94,09 LFM2.5 | 86,14 |
| BFCL v3 single | 79,68 | 78,14 LFM2.5 | 82,56 |
| BFCL v3 multi | 16,88 | 38,25 LFM2.5 | 33,0 |
| When2Call F1 | 44,42 | 29,51 Gemma 4 E2B | 31,09 |
| IndicMMLU-Pro | 23,8 | 20,53 Qwen3.5-2B | 31,58 |
| MILU (11 keelt) | 39,91 | 38,93 Qwen3.5-2B | 51,86 |
| Belebele (20 varianti) | 54,55 | 53,64 Qwen3.5-2B | 68,66 |
| GPQA Diamond | 32,32 | 43,94 LFM2.5 | 54,04 |
| MMLU-Pro | 50,13 | 58,26 Gemma 4 E2B | 73,85 |

**Fakt:** Klassipiir on aktiivne suurus, mitte kogusuurus. Dhīr 5,09B koguga
võistleb "kuni 3B" klassis, sest aktiivne on 1,79B. See on kaitstav meetod
(kulu järgi), aga mälumaht seadmel on 5B oma. Loendusmeetod otsustab pildi —
sama õppetund nagu pakkides 11, 32 ja 35.

**Fakt:** Suurimad võidud on India keelte matemaatikas: MGSM bengali +25,2
punkti ja telugu +18,8 punkti parima klassikaaslase ees. See on oma tokenizeri
ja kohaliku treeningsegu oodatud jälg (pakk 31: murre ja keel ei järgi
inglise baasi). Aga absoluutarvud on madalad teadmistes: IndicMMLU-Pro 23,8%
on klassi parim ja ikkagi nõrk; tootja ise nimetab faktimälu ilma allikata
nõrgimaks kohaks ja soovitab RAG-i.

**Fakt:** When2Call 44,42 on kõigi kuue mudeli parim, ka 4B referentsist ees
(31,09). Tööriista kutsumata jätmise otsus on omaette omadus (pakk 36
otsustusmudelite loogika tekstimudeli sees). Vastupidi BFCL multi-turn 16,88
on vähem kui pool LFM2.5 38,25-st: ühekordne kutse tugev, mitmekäiguline nõrk.

**Tõenäoline:** Skoorid on valitud suite'ist, kus Dhīr on tugev; kaart avaldab
ka kaotused (GPQA, MMLU-Pro, BFCL multi), mis tõstab usaldust, aga sõltumatut
kordust ei ole ja tehniline raport puudub. Atlases jääb silt: tootja mõõtmine.

## 5. Juurdepääs, litsents, varjatud kiht

**Fakt:** Apache 2.0 ilma region-lock'ita, ilma model-as-a-service piirita
(võrdlus Ergo 20M USD piir pakis 32 ja ERNIE region-lock pakis 21). Kaalud
kolmes kohas: AIKosh (riiklik platvorm), Hugging Face, ZenteiQ. Ettevõtte
litsents ja piloodid on teenus kaalude kõrval, mitte kaalude asemel.

**Fakt:** Käivitamine nõuab `trust_remote_code=True` — arhitektuur on custom
kood repos. GGUF vajab ZenteiQ llama.cpp haru `dhir-support`, upstream tugi
puudub. Avatud kaalud, aga käivitustee läheb läbi tootja koodi. See on avatuse
redeli (pakk 32) oma aste: litsents vaba, ökosüsteem veel mitte.

**Fakt:** Iga checkpoint esimesest sammust release'ini on SHA-256 digestiga
identifitseeritud (tootja väide) ja hindamistööriistad on avalikud
(brahmai-eval, brahmai-tokenizer-eval GitHubis). Päritolu register on siin
toote osa, mitte järelmõte (pakk 30 teooria peegel).

**Fakt:** Ohutus: Think sai eraldi safety-alignment astme, sest pikem
mõtlemisahel annab ründepromptidele rohkem ruumi (tootja põhjendus kaardil).
Baas 5B oli mitmekeelses ohutustestis kaheksa mudeli seas madalaima kahjulike
vastuste määraga (tootja mõõtmine, inglise + üheksa India keelt). Abliterationi
vastupidavust ei mõõdetud ega väidetud (pakk 21 register: teadmata).

## 6. Eesti nurk

**Fakt:** Dhīr keelte hulgas eesti keelt ei ole; Belebele 20 variandi keskmine
54,55 ei ütle eesti keele kohta midagi. Eesti mõõtmist sellel mudelil ei ole
mõtet teha keeleoskuse pärast.

**Teooria:** Võrdlus on meetodi, mitte keele kohta. India tee: riik rahastab
nullist väikemudeli oma tokenizeriga, kaalud Apache 2.0, siht võrguühenduseta
seade ja kriitiline sektor. Eesti tee seni: kohanduskiht võõra baasi peal
(EstLLM Llama/Apertus peal, pakk 12), tokenizeri operatsioon pärast (pakk 38),
suveräänsus komponentide kaupa (pakk 18). Dhīr näitab kolmandat kombinatsiooni
paki 18 tüüpidesse: täisavatud avalik baas, aga väike ja kohalikust keelest
sündinud, mitte suur ja mitmekeelne.

**Teooria:** Arvutuslik suurusjärk Eestile: 5B klassi nullist mudel 6T tokeniga
on India riikliku programmi üks väljund 12 tiimi seas. Eesti keele andmemaht
ei kanna 6T kohalikku tokenit; Eesti versioon samast kujust oleks väiksem
tokeniarv ja suurem sünteetilise osa (pakk 29) või soome-ugri ühine baas
(Tower+ 2B/9B, pakk 26). Kuju on kopeeritav, skaala ei ole.

## 7. Uudiste kontroll (viimased tunnid, 15.12.2026)

**Fakt:** Öösel 14.–15.12 ilmusid teadetena: AT&T Open Telco 2.5 (neli avatud
telekomimudelit, 30B LLM, 740M embedding, 1B reranker, 26B-A4B otsustusmudel),
ElevenLabs Dubbing v2.5 (dubleerimine 90+ keeles, laulmisväide), Anthropic Auto
mudeliruuter Claude Enterprise beetas 14.12, Gemini Agent ja Gemini 4 Live
rullumine. Ükski ei asenda järjekorra teemat; AT&T ja Anthropic Auto lähevad
järjekorda. Detsembri loendus ühe trackeri meetodiga: 25 release'i 15
tootjalt 01.–15.12, 15.12 kinnitatud uut mudelit samal trackeril ei olnud
lugemise hetkel — teadete ja release'ide piir on siin nähtav.

Allikad: https://tpsreport.news/news ; https://beevr.ai/blog/ai-model-releases-december-2026

## 8. Kuumad leiud

1. **Fakt:** Riiklik programm, kaks avatust: samal päeval 03.11.2026 EKA-1
   26,3B ootejärjekorras kaaludeta ja Dhīr 2B/5B Apache 2.0 kaaludega AIKoshis.
   Suveräänsus ei tähenda ühte juurdepääsuvormi isegi ühe programmi sees.
2. **Fakt:** Väike MoE on vastupidine kuju suurtele: aktiivne osakaal 35,2%
   (1,79B/5,09B) detsembri suurte 2,4–5,5% vastu. MoE ostab siin keelemälu,
   mitte peaaegu tasuta skaalat; klassipiir benchmarkides on aktiivne suurus.
3. **Fakt:** Oma tokenizeri jälg on mõõdetav: MGSM bengali 73,6 ja telugu 70,8,
   klassikaaslaste parimad 48,4 ja 52,0 (tootja suite, sama harness). Kohalik
   keel võidab matemaatikas, teadmistes mitte: IndicMMLU-Pro 23,8% klassi
   parimana on ikkagi nõrk.
4. **Fakt:** When2Call 44,42 kõigi kuue mudeli parim, ka suuremast Qwen3.5-4B
   referentsist (31,09) ees; BFCL multi-turn samal ajal 16,88 vs LFM2.5
   38,25. Tööriista mittekutsumise otsus ja mitmekäiguline kutse on eri
   oskused.
5. **Teooria:** Dhīr on Eesti jaoks meetodi peegel: nullist väike baas oma
   tokenizeriga ja Apache 2.0 kaaludega on kolmas suveräänsuse kuju kohanduskihi
   ja suure mitmekeelse baasi kõrvale; skaala (6T tokenit, 12 tiimi programm)
   ei ole Eestile kopeeritav, kuju on.

## 9. Järjekorda lisatud

- Dhīr tehnilise raporti ilmumine: andmesegu, 6T tokeni koosseis, compute,
  ohutustulemused; riikliku toetuse summad algallikast.
- EKA-1 kaalude või API ilmumine ja litsents; 12 tiimi programmi ülejäänud
  väljundid loendusmeetodiga.
- AT&T Open Telco 2.5 kaardid: 30B LLM baas ja litsents, otsustusmudel
  26B-A4B telekomi sees (15.12.2026 uudised).
- Anthropic Auto ruuter: milliste mudelite vahel, hind ja logid, võrdlus
  Copiloti otsustusmudelitega pakist 36.
