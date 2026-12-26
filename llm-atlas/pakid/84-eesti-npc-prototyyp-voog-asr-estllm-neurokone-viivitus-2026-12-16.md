# Pakk 84 — Eesti NPC prototüübi mõõtmine: voog-ASR + EstLLM + Neurokõne, viivitus ja eesti kvaliteet

Kuupäev: 2026-12-16 10:57 EET run. Järjekorra teema 64 (pakist 24),
ühendab teema 208 (Sophon väravamuster eesti keelele).
Meetod ausalt: see on **laua-mõõtmine** — avaldatud komponentide
numbrid + arvutus + käivitatav protokoll. GPU-jooksu selles runis
ei tehtud; ükski number allpool ei ole meie enda riistvara mõõtmine,
kui pole nii öeldud. Arvutused on märgitud arvutuseks.

## 1. Lühivastus

**Fakt:** Eesti NPC kõik kolm kihti on olemas ja avatud: TalTechi
voogedastav ASR (Zipformer, sherpa-onnx), EstLLM-8B / EuroLLM-9B
kohalik LLM, TartuNLP Neurokõne 10 häälega seadmes. Ühtegi pilve
ega kontot ahel ei vaja.

**Fakt (arvutus):** Realistlik vooru viivitus kohalikul ahelal on
umbes **1,9 s** mängija kõne lõpust NPC esimese helini, optimistlik
voog-versioon umbes **0,92 s**, batch-Whisperi versioon umbes
**3,1 s**. Inimeste keskmine vooruvahe on 208 ms (Stivers jt 2009,
10 keelt). Ka parim kohalik ahel on seega 4–9 korda aeglasem kui
inimvestlus, aga mängu-NPC jaoks on 1–2 s vahe tavaline ka
saadetud süsteemides (pakk 24); probleem ei ole mängitavus, vaid
see, et NPC peab vahet täitma (mõtlemisheli, pilk, žest), muidu
loetakse vaikus tõrkeks.

**Teooria:** Pudelikael ei ole LLM-i decode kiirus. 8B Q4 mudel
teeb RTX 4060 peal umbes 40 tok/s, eesti kõne vajab umbes
5 tok/s (150 sõna/min × umbes 2 tokenit/sõna, arvutus) — varu on
8-kordne. Pudelikael on **vooru lõpu tuvastus (endpointing) ja
esimese lause ootamine**: ahel ootab järjest vaikust, transkriptsiooni,
esimest tervet lauset TTS-i jaoks. Voogedastus igas kihis
(ASR osahüpoteesid, LLM tokenivoog, TTS lausekaupa) on ainus tee
alla 1 s; kiirem GPU üksi seda ei anna.

## 2. Komponentide kaardid

| Kiht | Mudel | Firma/labor | Riik | Parameetrid | Juurdepääs | Huvitav omadus |
|---|---|---|---|---|---|---|
| ASR voog | streaming-zipformer.et-en (+ large) | TalTechNLP | Eesti | avaldamata kaardil | avatud kaalud, sherpa-onnx ONNX | voogedastus, kasutuses eestiasr veebirakenduses; treenitud umbes 1334 h TalTechi eesti andmestikul 1.0 |
| ASR batch | whisper-large-v3-turbo-et-verbatim-2604 | TalTech | Eesti | 0,8B | avatud, GGML kogukonnalt | puhas kõne WER 10,90 (287 üksust), hallutsinatsioon 0,0 vale sõna/min vaikuses (pakk 63) |
| ASR+arusaamine | Voxtral-Mini-3B-2507-estonian | TalTechNLP | Eesti (baas Mistral, Prantsusmaa) | 3B | Apache 2.0 | üks mudel: transkriptsioon, subtiitrid, stenogramm, kokkuvõte, QA, tõlge; sisemine WER 5,05% 10 salvestisel — kaardil endal hoiatus, et see ei ole laia kvaliteedi hinnang |
| LLM | Llama-3.1-EstLLM-8B (Instruct/CV) | TartuNLP + TalTechNLP | Eesti (baas Meta, USA) | 8B | Llama 3.1 Community License | CPT 35B tokenit, sellest eesti rahvuskorpus 8,6B; eesti 8 testi keskmine 69,5 base-versioonil, Declension 61,9 |
| LLM | Apertus-EstLLM-8B-1125 | TartuNLP | Eesti (baas Apertus, Šveits) | 8B | Apertuse tingimused; GGUF kogukonnalt (mradermacher i1) | eesti keskmine 68,0, Grammar 83,4; GGUF Q4 olemas |
| LLM | EuroLLM-9B / EuroLLM1.5-9B | UTTER / Euroopa konsortsium | Euroopa | 9B | base Apache 2.0 (1.5 SFT litsentsita, pakk 62) | eesti sees 35 keele seas; eesti keskmine 61,1 (9B base) |
| TTS | Neurokõne (FastSpeech2-est + HiFi-GAN-est v2) | TartuNLP, Tartu Ülikool | Eesti | avaldamata | tasuta äpp, veeb, API; seadmes, andmed ei lahku | 10 häält (Mari, Tambet, Liivika, Kalev, Külli, Meelis, Albert, Indrek, Vesta, Peeter), numbrid/ühikud õiges käändes |
| TTS varu | Piper et_EE-news-medium | Open Home Foundation | — | väike ONNX | kohalik, hääl CC BY 4.0 silt | 1 hääl; kasulik, kui Neurokõne API/äpp mängu sisse ei mahu (pakk 66) |

**Fakt:** Voxtral-eesti on selle runi uus leid atlase jaoks:
TalTech on Mistrali Voxtral Mini 3B täisparameetritega eesti
keelele kohandanud, Apache 2.0, treening 4× A100 80 GB,
ülesanded transkriptsioonist QA-ni, osa sihtmärke genereeritud
Gemini-3.1-flash-lite'iga (kaardi enda avaldus). NPC jaoks on see
kahe teraga: üks 3B mudel võiks ASR-i ja osa arusaamisest
ühendada, aga generatiivne ASR on batch ja aeglane ega anna
osahüpoteese; voog-Zipformer jääb vooru jaoks õigemaks.
**Tõenäoline:** Voxtral-eesti koht on NPC kõrval, mitte sees:
mängija pika kõne kokkuvõte, ülesande eraldamine, mälu
kirjutamine pärast vooru (ühendab teemaga 65, NPC mälu failivorm).

## 3. Viivituse eelarve (arvutus, komponentide avaldatud numbritest)

Siht: inimese 208 ms on kättesaamatu; mängu siht on alla 1 s
"elus" tunde jaoks ja alla 2 s mängitavuse jaoks. Üle umbes
1,2 s vaikus loetakse inimvestluses hädaks (Levinson/Torreira
ülevaade); mängus leevendab seda tegelase animatsioon.

| Etapp | Optimistlik voog | Realistlik voog (RTX 4060) | Batch-Whisper |
|---|---|---|---|
| Vooru lõpu tuvastus (vaikus) | 300 ms | 500 ms | 700 ms |
| ASR lõplik tekst pärast kõne lõppu | 120 ms | 320 ms | 800 ms |
| LLM esimene token (prefill, soe KV) | 150 ms | 300 ms | 400 ms |
| Esimese lause valmimine (umbes 25 tokenit) | 250 ms | 600 ms | 900 ms |
| TTS esimene heli | 100 ms | 200 ms | 300 ms |
| **Kokku esimese helini** | **920 ms** | **1920 ms** | **3100 ms** |

Põhjendused ja meetod:

- **Fakt:** Zipformeri klassi voog-ASR jookseb CPU peal
  reaalajas: sama retsepti mudelitel RTF 0,038–0,083 int8,
  tükk 320 ms annab umbes 320 ms algoritmilise viivituse,
  640 ms tükk poole vähem arvutust täpsuse hinnaga (korea ja
  hispaania Zipformeri kaardid, jaapani fujielab RTF 0,05 int8).
  Eesti Zipformeri enda RTF/WER kaardil avaldamata — auk.
- **Fakt:** 8B Q4_K_M decode: RTX 4060 umbes 40–43 tok/s,
  RTX 4070 umbes 75–97 tok/s (mitu sõltumatut koondtabelit,
  meetodid erinevad; vahemik, mitte üks arv). Esimene lause
  12 sõna × 1,8–2,4 tokenit/sõna = 22–29 tokenit, seega
  0,55–0,73 s ainuüksi decode'i 4060 peal, kui TTS ootab
  tervet lauset. **Teooria:** lause alguse (esimesed 4–5 sõna)
  saatmine TTS-i enne lause lõppu lõikab sellest umbes poole;
  FastSpeech2 vajab aga tervet lauset prosoodia jaoks, seega
  praktiline trikk on sundida LLM esimeseks lauseks lühike
  reaktsioon ("Oota, vaatan."), mis läheb kohe kõnesse, ja
  päris vastus järgneb voona. See on sama muster mis
  Sophoni mõtlemisvoog pakis 65, ainult teksti tasandil.
- **Fakt (arvutus):** VRAM: 8B Q4 kaalud umbes 4,9 GB + KV
  8k kontekstil umbes 1 GB + runtime umbes 0,5 GB = 6,4 GB.
  RTX 4060 8 GB peal jääb mängule 1,6 GB — **ei mahu** koos
  päris mänguga; RTX 4070 12 GB peal jääb 5,6 GB — mahub
  keskmise mängu kõrvale. ASR Zipformer ja Neurokõne jooksevad
  CPU peal ega võta VRAM-i. **Teooria:** 8 GB kaardil on õige
  valik väiksem LLM (EuroLLM1.5-9B ei aita, sama klass;
  3–4B klass või Q3) või LLM teisel masinal koduvõrgus —
  võrguviivitus LAN-is on kümneid ms, mitte sadu.
- **Fakt:** Neurokõne töötab seadmes ja andmed ei lahku;
  esimese heli viivitust ei ole avaldatud. FastSpeech2 klassi
  mudelid on mitteautoregressiivsed ja kiired; 100–300 ms
  eeldus tabelis on **Tõenäoline**, mõõtmata.

## 4. Eesti kvaliteet: mis on mõõdetud, mis ei ole

- **Fakt:** ASR: TalTechi kohandus viis vestluse WER 26,6 →
  9,7 (1334 h andmeid, pakk 19); verbatim-turbo puhas kõne
  10,90. Mängija kõne on spontaanne, lähedalt mikrofoni,
  sageli käskiv ("mine sinna", "anna mulle see") — see on
  lähemal vestlusele kui ringhäälingule; WER 10 ümber tähendab
  iga kümnes sõna vale, ja vale sõna on sageli just nimisõna
  või käändevorm, mis kannab käsku.
- **Fakt:** LLM: EstLLM-8B eesti 8 testi keskmine 69,5,
  Declension (käänamine) 61,9 — parim võrreldute seas, aga
  käändeviga iga kolmandal-neljandal vormil testis. NPC
  lühikeses dialoogis on see kuuldav, eriti TTS-i kaudu,
  sest Neurokõne loeb vale vormi korralikult välja.
- **Fakt:** TTS: Neurokõne loeb numbrid ja ühikud õiges
  käändes ja on treenitud uudiste/ilukirjanduse korpusel;
  dialoogi intonatsiooni (küsimus, iroonia, katkestus) ei ole
  mõõdetud (pakk 66 protokoll ootab jooksu).
- **Teooria:** Ahela nõrgim lüli ei ole ükski mudel eraldi,
  vaid vigade korrutumine: ASR vale kääne → LLM mõistab
  valesti → vastus grammatiliselt õige aga sisult mööda →
  TTS ütleb selle veenvalt. Parandus ei ole suurem mudel,
  vaid **mängureeglite külge sidumine** (pakk 24 kuum leid 4):
  NPC tegevused käivad läbi mängu tööriistade (anna ese,
  ava uks) koos kontrolliga, ja kahtluse korral NPC küsib
  üle ("Kas sa mõtled seda mõõka?") — üleküsimine on
  loomulik dialoog, mitte tõrge, kui see juhtub harva.

## 5. Käivitatav protokoll (järgmine jooks, vajab GPU masinat)

1. **Riistvara:** üks masin RTX 4060 8 GB ja üks RTX 4070
   12 GB klassis; mõlemal sama tarkvara, mängu koormus
   simuleeritud (VRAM-i reserveerimine 4 GB / 6 GB).
2. **Ahel A (voog):** sherpa-onnx streaming-zipformer.et-en
   (int8, tükk 320 ms) → EstLLM-8B Instruct GGUF Q4_K_M
   llama.cpp server, voog → lausejagaja → Neurokõne API
   kohalikult või Piper et_EE, kui Neurokõne mängu sisse
   ei integreeru. **Ahel B (batch):** whisper-turbo-et
   verbatim → sama LLM → sama TTS. **Ahel C (väike):**
   voog-ASR → 3–4B klassi mudel → TTS, 8 GB kaardi jaoks.
3. **Materjal:** 60 mängija vooru eesti keeles, salvestatud
   3 kõnelejaga: 20 käsku, 20 küsimust maailma kohta,
   20 vaba vestlust; iga voor 2–8 s. Tegelaskaart üks:
   kõrtsmik, piiratud teadmine, kolm tööriista (anna ese,
   ütle hind, ava tagauks) koos mängureegli kontrolliga.
4. **Mõõdikud:** (a) viivitus kõne lõpust esimese helini,
   mediaan ja p90, etappide kaupa logitud; (b) ASR WER
   samadel voorudel; (c) ülesande õnnestumine: kas õige
   tööriist õige argumendiga; (d) eesti keele vead vastuses,
   käändeviga eraldi, inimhindaja 60 vastust; (e) üleküsimiste
   arv ja kas need olid õigustatud; (f) VRAM tipp ja CPU
   koormus ASR/TTS ajal.
5. **Otsusereegel:** ahel on "mängitav", kui mediaanviivitus
   alla 1,5 s, ülesanne õnnestub vähemalt 85% ja käändeviga
   alla 1 vastuse kohta. Tulemus koos meetodiga registrisse;
   ebaõnnestumine on samuti tulemus.

## 6. Uudiste kontroll (viimased umbes 45 min)

**Fakt:** Uut keelemudelit pärast paki 83 uudiseid ei lisandunud;
16.12 päeva suured (Gemini Decision 2, Lyria 4, Kling 4.5,
Nemotron 3.5 Decision, HiDream) on juba järjekorras. Kaks uut
väiksemat: Gradium avas kolm väiksemat Phonon TTS mudelit,
väikseim 11,5 MB (järjekorra teema 204/207 jätk), ja Ash-Droid
sõidab SO-101 robotkätt 8 GB Jetsoni pealt simulatsioonis
õpitud oskustega. Mõlemad lisatud järjekorda.

## 7. Kuumad leiud

1. **Fakt:** Eesti NPC ahel on täielikult kohalik ja avatud
   juba täna: TalTechi voog-Zipformer (sherpa-onnx),
   EstLLM-8B, Neurokõne 10 häälega seadmes. Miks oluline:
   pilveplatvormid eesti keelt ei too (pakk 24), aga seda
   polegi vaja; puudub ainult kokkupanek ja mõõtmine.
2. **Fakt (arvutus):** Viivitus on 0,92 s optimistlikult,
   1,92 s realistlikult, 3,1 s batch-versioonis; inimese
   208 ms vastu on see 4–9 korda aeglasem. Miks oluline:
   NPC vajab vahe täitmist (reaktsioon, žest), mitte
   kiiremat GPU-d.
3. **Teooria:** Pudelikael on endpointing + esimese lause
   ootamine, mitte decode: 40 tok/s vastu kõne vajadus
   umbes 5 tok/s. Lühike esimene reaktsioonlause + voog
   igas kihis on ainus tee alla 1 s.
4. **Fakt:** TalTech Voxtral-Mini-3B eesti fine-tune
   (Apache 2.0) ühendab ASR-i, kokkuvõtte, QA ja tõlke
   ühes 3B mudelis, sisemine WER 5,05% 10 salvestisel
   kaardi enda hoiatusega. Miks oluline: NPC mälu ja
   ülesande eraldamine pärast vooru, mitte vooru sees.
5. **Fakt (arvutus):** 8B Q4 + 8k KV = 6,4 GB VRAM-i;
   RTX 4060 8 GB peal mängule jääb 1,6 GB, 4070 12 GB
   peal 5,6 GB. Miks oluline: 8 GB kaart vajab väiksemat
   mudelit või teist masinat LAN-is; ASR ja TTS on CPU
   peal ega konkureeri.

## 8. Uued järjekorra teemad

- Eesti NPC protokolli jooks pakist 84: ahelad A/B/C,
  60 vooru, viivitus etappide kaupa, ülesande õnnestumine,
  käändeviga; vajab GPU masinat (pakist 84, ühendab 208).
- TalTech streaming-zipformer.et-en kaart algallikast:
  parameetrid, WER eesti testidel, RTF CPU peal, tükkide
  valik ja large versiooni vahe (pakist 84).
- TalTech Voxtral-Mini-3B-estonian sõltumatu kontroll:
  WER pakk 63 protokolli plokkidel, QA/kokkuvõtte kvaliteet,
  Gemini sihtmärkide mõju, kiirus kohalikul GPU-l (pakist 84).
- Neurokõne esimese heli viivitus ja lausekaupa voogedastus:
  kas API annab heli tükkidena, mõõtmine 50 lausel (pakist 84,
  ühendab teema 210).
- Gradium Phonon väikesed mudelid 11,5 MB pealt: keeled,
  litsents, eesti katse, võrdlus Neurokõne/Piperiga
  (16.12.2026 uudised, pakist 84).
- Ash-Droid kaart algallikast: 8 GB Jetson, simulatsioonist
  päris käele, milline mudel otsustab (16.12.2026 uudised,
  pakist 84).

## Allikad

- https://huggingface.co/TalTechNLP/streaming-zipformer.et-en
- https://huggingface.co/TalTechNLP/Voxtral-Mini-3B-2507-estonian
- https://huggingface.co/TalTechNLP/xls-r-300m-et
- https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-8B-0525
- https://arxiv.org/html/2603.02041v1
- https://github.com/TartuNLP/neurokone_app
- https://huggingface.co/kangkyu/icefall-asr-ko-streaming-zipformer-72m
- https://pypi.org/project/fujielab-asr/0.6.2/
- https://specpicks.com/will-it-run/llama-3.1-8b/rtx-4070-super
- https://craftrigs.com/comparisons/local-llm-speed-test-gpu-configurations/
- https://pmc.ncbi.nlm.nih.gov/articles/PMC4685262/
- https://www.fullduplex.ai/knowledge/turn-taking-research
- https://glonce.com/tag/models/
