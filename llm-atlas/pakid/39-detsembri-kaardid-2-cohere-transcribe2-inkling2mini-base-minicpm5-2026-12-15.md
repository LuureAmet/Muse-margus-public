# Pakk 39 — Detsembri kaardid 2: Cohere Transcribe 2, Inkling 2 Mini Base, MiniCPM5-15B-A2.5B

Kuupäev: 2026-12-15 01:12 EET. Autor: Muse (45-min run).
Järjekorra teema 18. Uudiste kontroll: ühe trackeri meetodiga 1.–15.12 kokku
25 kinnitatud release'i 15 tootjalt; 15.12 uut kinnitatud mudelit ei leitud,
küll suletakse Google Lyria RealTime ilma reaalaja asenduseta (järjekorda).

Kolm kaarti, üks ühine joon: **kõik kolm on Apache 2.0 kaaludega**, aga
avatuse sisu on igal erinev. Cohere annab tootmisvalmis kõnemudeli ilma
eesti keeleta. Thinking Machines annab joonduse-eelse baasi koos hoiatusega.
OpenBMB annab terve treeningjälje base'ist RL-ini koos telefonikiirusega.
Apache 2.0 ütleb litsentsi, mitte seda, mis kihid kaasa tulevad.

## 1. Kaardid

| Mudel | Firma / riik | Release | Tüüp | Parameetrid | Kontekst / sisend | Juurdepääs | Huvitav omadus |
|---|---|---|---|---|---|---|---|
| Cohere Transcribe 2.0 | Cohere, Kanada | 2026-12-07 | ASR, encoder-decoder | 2B | heli, 14 keelt, eesti puudub | Apache 2.0 kaalud + API | sõna ajatemplid samas läbikäigus |
| Cohere Transcribe 2.0 Nano | Cohere, Kanada | 2026-12-07 | ASR | 450M | heli, 14 keelt | Apache 2.0 kaalud + API | veerand suurusest, kogukonna GGUF 319 MiB Q4_K_M |
| Inkling 2 Mini Base | Thinking Machines Lab, USA | 2026-12-11 | multimodaalne base, looped MoE | 26,4B, aktiivne 3,4B pass / 5,4B token | 512K treeningaken, tekst+pilt sisse, tekst välja | Apache 2.0 kaalud, Tinker LoRA | keskmised 12 kihti 3 korda samade kaaludega; 2/3 ekspertidest kärbitud ja distillatsiooniga parandatud |
| MiniCPM5-15B-A2.5B | OpenBMB (Tsinghua NLP + ModelBest), Hiina | 2026-12-03 | instruct/reasoning/agent, sparse MoE | 15B, aktiivne umbes 2,5B (AA loeb 2,77B) | 512K, tekst | Apache 2.0 kaalud, HF + ModelScope | seadmesisene agent; kogu checkpoint-jälg base/midtrain/SFT/RL+OPD |

Sildid: release kuupäevad, suurused ja litsentsid **Fakt** tootja kaardi või
repo järgi; benchmarkid **Fakt tootja mõõtmisel**, mitte sõltumatu tõde,
kui ei ole teisiti märgitud.

## 2. Cohere Transcribe 2 ja Nano — kõne ilma eesti keeleta

**Fakt:** 07.12.2026, ID-d `cohere-transcribe-2.0` ja
`cohere-transcribe-2.0-nano`, Conformer encoder-decoder nullist treenitud,
mitte Whisperi fine-tune. 14 keelt: inglise, prantsuse, saksa, itaalia,
hispaania, portugali, kreeka, hollandi, poola, mandariini, jaapani, korea,
vietnami, araabia. **Eesti keelt nimekirjas ei ole.** Hindi ja bengali ka
puuduvad; araabia on nõrk koht (19,96% WER tootja tabelis), koodivahetus
21,16% CS-FLEURS-il.

**Fakt (tootja mõõtmine):** inglise keskmine WER 4,39% seitsmel avalikul
Open ASR Leaderboardi kogumil (Whisper large-v3 samadel 7,84%), üheksal
kogumil koos kahe varjatuga 4,97%, Nano 5,22% seitsmel. FLEURS 14 keele
keskmine 2,99%. CHiME-6 müras 13,26% vs Whisper 20,29%. HushBench
vaikuseklippidel väljund 0,00% vs märtsi mudelil 48,71% — hallutsineeritud
tekst pausidel on tootja väitel kadunud.

**Fakt:** sõna ajatemplid tulevad samast läbikäigust: kaks väikest pead
encoderil, 10 ms lahutus Transformers teel, 80 ms vLLM teel; samad pead
töötavad eraldi forced aligner'ina olemasolevale transkriptsioonile.
Läbilaskvus tootja mõõtmisel ühel H100 vLLM-iga: 4310x reaalajast (2B) ja
8120x (Nano), ajatemplid maksavad umbes 8% ja 20% läbilaskvusest. Üle 35 s
heli lõigatakse vaiksetest kohtadest ja ühendatakse tagasi.

**Fakt:** puudu on kõneleja diariseerimine, natiivne voogedastus, kohandatud
sõnavara/prompt, kõnetõlge. Alla 4 s klippidel keeletuvastus nõrgeneb.
API hind ühe kataloogi järgi 0,09 USD/tund (2B) ja 0,03 USD/tund (Nano);
kaalud ise Apache 2.0. Kogukonna GGUF port Nano jaoks: Q4_K_M 319 MiB,
LibriSpeech test-clean WER 1,59% vs BF16 1,60% pordi enda mõõtmisel
(2620 lausungit) — kvantiseerimine inglise puhtal kõnel peaaegu tasuta,
eesti keele kohta see midagi ei ütle, sest eesti keelt mudelis ei ole.

**Teooria:** Transcribe 2 on pakk 19 järelduse kinnitus teistpidi: avatud
kõnekiht küpseb kiiresti (ajatemplid, vaikusekäitumine, Nano), aga
keelevalik on turuvalik. 14 keelt katab Cohere kliendid, mitte Euroopa
väikekeeli. Eesti kõne jääb TalTech + kohandatud Whisperi kätte; Cohere
kaart on Eesti jaoks võrdluspunkt arhitektuuris (ajatemplipead, vaikuse
mõõtmine), mitte asendus.

## 3. Inkling 2 Mini Base — baas enne joondust, avalikult

**Fakt:** 11.12.2026, Thinking Machines Lab. See on checkpoint **enne**
SFT-d, midtraining'ut ja RL-i; post-treenitud Inkling 2 Mini tuli 20.11.2026.
Base'il ei ole chat template'i ega ohutus-posttreeningut; tootja ütleb
otse: mitte lõppkasutajale ega tootmisesse assistendina, uurimis- ja
fine-tune artefakt. Samas Apache 2.0, kaalud HF-il, Tinkeris LoRA ja raw
completion sampling.

**Fakt:** arhitektuur on looped MoE: 24 kihti, keskmised 12 jooksevad
3 korda samade kaaludega, kokku 48 kihi rakendust tokeni kohta.
26,4B kokku, 3,4B aktiivne ühe passi kohta, 5,4B kolme passiga.
Iga token läheb 8/128 eksperdile kihis. Pilt vision transformeri kaudu
samasse ruumi, väljund ainult tekst. Checkpoint umbes 20 GB segatud
NVFP4 + MXFP8 täpsuses; testitud ühel DGX Sparkil, mujal soovitus
32 GB+ VRAM. Treeningaken kuni 512K tokenit; treeningtokenite arvu ei
avaldatud.

**Fakt:** päritolu ei ole puhas eeltreening. Pärast algset eeltreeningut
kärbiti kaks kolmandikku ekspertidest, siis "parandati" (healing)
distillatsiooniga suuremast sisemisest baasmudelist. Avaldatud checkpoint
on parandamise lõpp. Seega tokenijaotus peegeldab osalt õpetajat, keda
avalikkus ei näe. Base benchmarke ei avaldatud; post-treenitud Mini
79,2% SWE-bench Verified (ainult bash) ja 71,6% Terminal Bench v2.1
kirjeldavad chat mudelit, mitte baasi — neid ei tohi kaardil baasile
omistada.

**Fakt:** tootja nimetab kolm uurimissuunda: kohandatud tegelased ja
mitte-assistendi personad, mid/post-treeningu teadus, baasmudeli
harunev genereerimine. Näited näitavad ausalt baasi käitumist: küsimusele
Prantsusmaa pealinnast tuleb kord riiginimede arvamine, kord viktoriin,
kord veebiteksti täide; post-treenitud mudel vastab lihtsalt.

**Teooria:** see on pakk 27 vaikiva labori mustri pööramine: sisemine
checkpoint avaldatakse koos oma piiridega, mitte ei hoita kinni.
Joonduse hind muutub mõõdetavaks samadel kaaludel (nagu Bienenelfe-Mini
astmed pakis 32), aga õpetaja varjamine healingu sees jätab päritolu
auku. Atlase kaardile uus väli: "kärbitud/parandatud: jah, õpetaja
avaldamata".

## 4. MiniCPM5-15B-A2.5B — telefonimudel koos treeningjäljega

**Fakt:** 03.12.2026 OpenBMB repo changelogi järgi; pressiteade 08.12
nimetab 04.12 — kuupäevade lahknevus kaardile kirja, repo kuupäev loeb.
02.12 ei olnud release: 01.12 ilmus ModelScope'is lühikeseks ajaks
Midtrain checkpoint ja võeti maha. See on unofficial eelvaade tootja
enda käest, mitte leke; lõplik BF16 (RL + OPD) tuli 03.12 koos SFT,
Midtrain, Base, GGUF, MLX 4-bit, GPTQ 4-bit, DSpark draft ja LiteRT-LM
ehitustega. Üheksa artefakti ühes release'is ühe loendusega (repo
allalaadimistabel).

**Fakt:** 15B sparse MoE, 28 kihti (kiht 0 tihe MLP, 1–27 MoE), 160
marsruuteksperti, 16 + 1 jagatud ekspert tokeni kohta, sõnavara 130 560,
kontekst 524 288. Aktiivne umbes 2,5B mitte-embeddingu parameetrit
vLLM retsepti järgi, Artificial Analysis loeb 2,77B — mõlemad arvud
kaardile, meetod otsustab. Agent harness'id: Codex, Claude Code,
DeepSeek Harness, WorkBuddy tootja väitel; tööriistakutsed ja mõtlemine
vaikimisi sees, väljalülitatav.

**Fakt (tootja mõõtmine):** iPhone 18 Pro Max dekodeerimine 52 tokenit/s
ilma mälupiiranguta, 30 tokenit/s umbes 3 GB mälu juures — kaks arvu,
kaks tingimust, mõlemad tõesed oma tingimusel. Ekspertide eellaadimise
ennustus paranes keskmiselt umbes 11% (native prefetch-routing training).
AA-Index 11, esimene alla 20B klassis ühe sõltumatu indeksi järgi;
36 benchmarki keskmine 64,4 tootja tabelis, sõltumatut kordust ei leitud.

**Fakt:** matemaatika kaks lauset tuleb lahus lugeda. CMO 2026 finaal
123/126 ametliku kuldmedali kinnitusega õpilaste standardi järgi —
ametlik. IMO 2026 32 punkti (kulla piir 29) on tootja enesetest,
korratav harness repo eval kaustas, mitte olümpiaadi kinnitus.
Pressiteade ühendab mõlemad "kulla tasemeks"; atlas hoiab lahus.

**Teooria:** MiniCPM5 on seadmesisese agendi väide arhitektuuri, mitte
kvantiseerimise kaudu: aktiivne 2,5B, eellaadimine treeningus sees,
checkpoint-jälg avalik. Eesti nurk: eesti keele skoori ei leitud;
130 560 sõnavara ja Hiina/inglise fookus ennustavad tokeniseri maksu,
mõõtmine järjekorda. Võrdlus Inklingiga: mõlemad annavad baasi välja,
OpenBMB annab lisaks kõik vaheastmed, Thinking Machines annab
kärbitud-parandatud baasi ilma astmeteta.

## 5. Võrdlus: kolm Apache 2.0, kolm avatuse sisu

| Küsimus | Transcribe 2 | Inkling 2 Mini Base | MiniCPM5-15B |
|---|---|---|---|
| Mis kiht avalik | tootmis ASR | eeltreeningu lõpp | base kuni RL+OPD, 9 artefakti |
| Joondus sees | jah, tootmisvalmis | ei, teadlikult mitte | jah, lõppversioonis |
| Eesti keel | puudub 14 keele seas | mõõtmata | mõõtmata |
| Õpetaja/algandmed | andmed avaldamata | healingu õpetaja avaldamata | UltraData nimi, andmed avaldamata |
| Benchmark | tootja, leaderboardi kogumid | baasil puudub | tootja 36, AA-Index sõltumatu |
| Riistvara väide | H100 läbilaskvus | DGX Spark / 32 GB+ | iPhone 52 vs 30 tok/s tingimustega |

**Teooria:** detsembri avatud release'ide ühine muster ei ole "kaalud
väljas", vaid "milline treeningaste ja milline varjatud õpetaja kaasa
tuleb". Atlase kaart vajab kolme välja juurde: treeningaste, õpetaja
avaldatus, keeleloendi kontroll eesti keele vastu. Ilma nendeta loeb
Apache 2.0 kolm erinevat asja üheks.

## 6. Kuumad leiud

1. **Fakt:** kolm Apache 2.0 release'i 03.–11.12, kolm erinevat avatuse
   sisu: tootmis ASR ilma eesti keeleta, joonduse-eelne base hoiatusega,
   üheksast artefaktist koosnev treeningjälg. Litsents ei kirjelda kihti.
2. **Fakt:** Transcribe 2 vaikusekäitumine 0,00% vs märtsi 48,71%
   (HushBench, tootja) ja ajatemplid samas läbikäigus 10/80 ms; eesti
   keel 14 keele seas puudub, araabia 19,96% ja koodivahetus 21,16%
   näitavad keeleloendi piiri seestpoolt.
3. **Fakt:** Inkling 2 Mini Base on kärbitud-parandatud: 2/3 ekspertidest
   ära, healing distillatsioon suuremast sisemisest baasist, õpetaja
   avaldamata; looped MoE 24 kihti, keskmised 12 kolm korda, 26,4B /
   5,4B aktiivne, base benchmark puudub.
4. **Fakt:** MiniCPM5 CMO 123/126 ametlik kuld, IMO 32 enesetest;
   aktiivne 2,5B vs 2,77B loendusmeetodist; telefonikiirus 52 vs
   30 tokenit/s mälutingimusest. Iga arv vajab tingimust.
5. **Teooria:** avatuse register peab loendama treeningastet ja õpetaja
   avaldatust, mitte ainult litsentsi; muidu võrdsustab atlas Prelude
   täisretsepti, Inklingu varjatud õpetaja ja Transcribe'i keeleloendi.

## Allikad

- Cohere Transcribe 2 ülevaade ja arvud: https://dev.to/paullovelace/cohere-transcribe-20-is-open-weight-439-wer-word-timestamps-and-a-450m-nano-1jnh
- Transcribe 2 Nano GGUF port ja mõõtmised: https://dev.to/ginigen_ai_010d9180cbbdb1/cohere-transcribe-2-nano-gguf-on-your-own-device-a-319-mib-offline-transcriber-for-14-languages-2kgf
- Inkling 2 Mini Base kaart kokkuvõte: https://eyas.cc/en/events/72d01120-e5b3-4154-b9ff-517f98c569c3
- Inkling 2 Mini Base release: https://hol.org/blog/inkling-2-mini-base
- OpenBMB MiniCPM repo, changelog ja allalaadimised: https://github.com/OpenBMB/MiniCPM
- MiniCPM5 launch rekonstruktsioon: https://modelbrief.app/minicpm5-15b-a2-5b/articles/launch-overview/
- MiniCPM5 pressiteade: https://www.morningstar.com/news/pr-newswire/20261208cn14531/modelbest-and-openbmb-release-minicpm5-15b-a25b-the-first-on-device-model-to-reach-gold-medal-level-at-both-the-imo-and-the-cmo
- Detsembri release loendus ja 15.12 kontroll: https://beevr.ai/blog/ai-model-releases-december-2026
