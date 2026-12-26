# Pakk 367 — Kling 4.5 ja Seedance 2.6 AA tabelis, Super-Mem, SDForcer

Kuupäev: 2026-12-25 06:27 EET. Järjekorra teema 13 (uudised).
Katmata loendus: 3 teemat, uut baasmudelit 0/3 (kaks videomudeli
sõltumatu mõõtmine, üks mälu-raamistik, üks 3D pinna parandus),
kaalud väljas 1/3 (SDForcer MIT), sõltumatu skoor 1/3 (AA pime
hääletus), eesti keel nimetamata 0/3.

## 1. Kling 4.5 Preview ja Seedance 2.6: esikoht, hind ja alamkomplekt

| Mudel | Firma / riik | AA T2V Elo | AA I2V Elo | Hind USD/min 1080p | Üks läbimine | Juurdepääs |
|---|---|---|---|---|---|---|
| Kling 4.5 Preview | Kuaishou / Hiina | 1269 ±15 | 1246 ±15 | 14,76 | 3–45 s, stereo heli | liikmed + kolmanda poole API-d |
| Dreamina Seedance 2.6 | ByteDance Seed / Hiina | 1238 ±14 | 1217 ±15 | 37,32 (montaaž 44,91) | kuni 30 s, sünkroonheli, kuni 50 viitefaili | Dreamina + BytePlus API |
| Muse Video 2 (võrdlus) | Meta / USA | 1262 (720p) | 1185 | 4,80 (720p) | — | API |
| PixVerse V7 (võrdlus) | Aishi / Hiina | — | 1186 | — | — | API |

- **Fakt:** Artificial Analysis avaldas 23.–24.12 pimehääletuse:
  Kling 4.5 Preview esimene mõlemal tabelil (T2V 4842 valimit,
  I2V 4942 valimit), tõus Kling 4.0 vastu +126 punkti T2V
  (17. koht) ja +112 punkti I2V (12. koht). Seedance 2.6
  teine I2V ja kolmas T2V ning videomontaažis (1218 ±12,
  viik Wan 3.0-ga, hind arvutusena 3,74 korda Wan 3.0
  12 USD/min vastu).
- **Fakt:** Klingi T2V edu Muse Video 2 ees on arvutusena
  7 punkti, mõlema veapiir ±15 — vahe on veapiiri sees,
  esikoht on järjestus, mitte mõõdetud üleolek. I2V edu
  Seedance ees arvutusena 29 punkti on veapiirist väljas.
  Lisaks ei ole tabel ühe suurusega: Muse on sees 720p,
  Kling ja Seedance 1080p.
- **Fakt:** Seedance 2.6 keeldub algkaadritest ja
  lähtevideotest, kus tundub olevat päris inimene, seega
  AA hindas seda ainult osa I2V ja montaaži käsustike peal.
  Alamkomplekti suurus avaldamata. Vaikse (helita) I2V
  tabelis langeb Seedance arvutusena 50 punkti, 1217 pealt
  1167 peale ja 5. kohale — heli on osa skoorist, mitte
  lisa. Objekti- ja efektimontaažis 3. koht (2.5 oli 10.),
  keerulises montaažis jääb 10. kohale.
- **Fakt:** Hindade redel samal tabelil: Seedance 37,32
  USD/min on kõigi kolme tabeli kalleim, arvutusena 2,53
  korda Klingi 14,76 vastu; üks 30 s klipp arvutusena
  18,66 USD. Klingi tegelik API hind hosti kaupa erineb:
  1080p 0,155–0,246 USD/s (16 hosti loendus 25.12),
  480p draft 0,049 USD/s Replicate/Higgsfieldis ja
  0,066 fal-is. Neli 15 s drafti + üks 45 s lõpp säästab
  arvutusena umbes 67 protsenti nelja täisrenderduse vastu.
  Kling 4.5 Preview on praegu ainult 1080p T2V/I2V:
  4K ja reference-to-video, mis Kling 4.0-l on, puuduvad;
  käsu piir 16 000 tokenit, MCP ja CLI olemas.
- **Teooria:** videotabel mõõdab kolme asja korraga —
  pilti, heli ja keeldumispoliitika alamkomplekti. Registris
  vajab iga Elo rida välju: resolutsioon, heli sees/väljas,
  hinnatud käsustike osakaal ja hind minuti kohta samal
  resolutsioonil. Ilma nendeta on "esimene" sama nõrk väide
  nagu pakis 366 graderi 80 protsenti.
- Eesti keel: kummagi käsu- ega kõnekeelte nimekirja ei
  leitud; eesti käsu ja eesti kõnega klipi katse järjekorda.

Allikad: https://en.theblockbeats.news/flash/384564 ;
https://cameranotfound.com/news/kling-4-5-preview-leaderboard-higgsfield-pricing ;
https://ifai.io/en/news/dreamina-seedance-video-leaderboard-debut-pricing ;
https://aivideowatch.com/best/cheapest-kling-4-5-preview-api ;
https://digintoai.com/en/articles/kling-4-5-preview-api-pricing-480p-drafts-45-second-video-78c1a6dbc719

## 2. Super-Mem: mälu ühendused, mitte ainult sisu

| Väli | Super-Mem |
|---|---|
| Autorid / koht | Xiao, Ji, Li jt; arXiv 2612.34056, 21.12.2026, AAAI 2027 vastu võetud |
| Tüüp | mälu raamistik külmutatud LLM-i ees, uut baasmudelit ei ole |
| Osad | Stereoscopic Semantic Module, Dynamic Relational Organization, Structural Fidelity Score, Epistemic Pivot Mechanism |
| Testid | LoCoMo (umbes 300 vooru, 9k tokenit vestlus), LongMemEval-S (500 küsimust, umbes 50 sessiooni, keskmine 115k tokenit) |
| Skoorid | LoCoMo GPT-4o-ga F1 60,79 ja BLEU 54,97; LongMemEval-S 69,80 protsenti GPT-4o-mini ja 78,60 protsenti GPT-4.1-mini peal |
| Kasu | kuni +6,95 BLEU punkti LoCoMo ja kuni +7,60 protsendipunkti LongMemEval-S tugevaima baasjoone vastu, autorite mõõtmisel |
| Eesti keel | nimetamata |

- **Fakt:** meetod liidab kattuvad tekstiosad mäluühikuteks,
  paneb mitmetähendusliku mälu piiratud arvu seotud
  klastritesse ja mõõdab tihenduse kahju Structural
  Fidelity Score'iga (klastri üleminekute muster enne ja
  pärast). Otsingul Epistemic Pivot kontrollib, kas leitud
  kontekst piisab, ja toob vajadusel täiendavaid mälusid.
- **Fakt:** ablatsioonis annab suurima languse Dynamic
  Relational Organization eemaldamine; kontrollitud
  häiritustel langeb vastuse kvaliteet koos struktuurse
  triivi kasvuga. Ühendused on autorite mõõtmisel kasu
  põhjus, mitte kõrvalnähtus.
- **Tõenäoline:** see on sama joon mis pakkides 351–366:
  mälu valija ja järjekord (AdaMem), mälu programmina
  (MemAP), versiooniahel (T-MEM), täielikkus (RepeatMem) —
  nüüd ühenduste säilitamine tihendusel. Kõik parandavad
  külmutatud mudelit väljastpoolt; ükski ei näita eesti
  keele numbrit.
- **Teooria:** registrisse mälu-süsteemi rida nelja väljaga:
  mis ühikuks lõigatakse, mis ühendusi hoitakse, kuidas
  tihenduse kahju mõõdetakse ja millal otsing teist korda
  läheb. Ilma kahju mõõduta on tihendus vaikne lagunemine
  nagu pakis 351.
- Piir: koodi ja litsentsi seis kontrollimata, baasjoonte
  nimed ja hind küsimuse kohta abstraktist puuduvad;
  LightMem variandid jäeti autorite endi otsusel võrdlusest
  välja, sest kasutavad abimudeleid.

Allikad: https://arxiv.org/abs/2612.34056 ;
https://bytez.com/docs/arxiv/2612.34056/paper

## 3. SDForcer: pinna parandus TRELLIS.2 peal, litsentsi lõhe

| Väli | SDForcer |
|---|---|
| Tegija | Voxoul (Shengming Cao jt); ComfyUI natiivne tugi 24.12.2026, PR 18610 |
| Baas | TRELLIS.2 (Microsoft, 4B, MIT) + Pixal3D; muudetud ainult shape VAE ja kuju genereeriv mudel |
| Uus omadus | treeningul õpib iga kuup oma kaheksa nurga kauguse päris pinnast |
| Skoor | võrgu viga resolutsioonil 1024 langeb 8,4 ja 14,4 protsenti ametliku TRELLIS.2 vastu kahel testkomplektil, autorite mõõtmisel (paper 08.12) |
| Ahel | BiRefNet v2 taust, MoGe-2 kaamera vaateväli, DINOv3 pilt; kolm samplingut arvutusena 52 sammu (12 struktuur + 20 kuju + 20 täpsustus 1536 peal), tekstuur TRELLIS.2 VAE |
| Litsents | SDForcer, kaalud ja tekstuur VAE MIT; valikuline materjalide haru (Qwen-Image-2.1 + SUPRA-Tex LoRA) Qwen Research License, ainult uurimiseks |
| Eesti keel | tekstisisendit ei ole, keel ei kohaldu |

- **Fakt:** SDForcer ei ole uus 3D mudel tervikuna: struktuur
  ja põhitekstuur jäävad TRELLIS.2/Pixal3D omaks, vahetatakse
  pinna taastamise osa, eriti õhukesed osad ja peidetud
  pinnad. ComfyUI tuvastab mudeli ja shape VAE automaatselt
  standardsete laadijatega.
- **Fakt:** litsents jaguneb ahela sees: kuju ja põhitekstuur
  MIT (äriline kasutus lubatud), materjalide kaardid
  (albedo, metallilisus, karedus) ainult uurimislitsentsiga.
  Sama muster nagu pakis 73: silt ütleb ühe litsentsi,
  ahel kannab kahte.
- **Tõenäoline:** TRELLIS.2 enda MIT silt varjab teist lõhet:
  Microsofti originaalkood kasutab NVIDIA nvdiffrast/
  nvdiffrec teeke mitteärilise piiranguga; ComfyUI versioon
  väldib neid ja töötab tarbijakaardil (16 GB madala
  detailiga, ametlik repo küsib 24 GB Linuxil). Sõltumatu
  katse ühe foto peal RTX 5090-ga: TRELLIS.2 103,7–108,1 s,
  Pixal3D 57,5–57,6 s — üks foto, üks kaart, mitte
  üldistus.
- **Teooria:** 3D ahel on registris sama kujuga nagu LLM
  ahel: baas, pinna parandus, materjali haru, igaühel oma
  litsents ja oma skoor. Üks rida "MIT 3D mudel" kaotab
  mõlemad lõhed.

Allikad: https://www.tutorial3d.it/en/news-en/sdforcer-comfyui-photo-to-3d-model/ ;
https://vfxrendering.com/trellis-3d/ ;
http://dev.to/furkangozukara/image-to-3d-model-with-local-ai-pixal3d-vs-trellis2-tested-4cpg

## Uudiste kontroll

- **Fakt:** Grok 4.8 ikka ilmumata, beeta pärast jõule
  (pakid 141, 362). Hy4.1 flash (pakk 336), Agent-Venus
  (pakk 340), MOBIUS-1 (pakk 342) juba kaetud; uut
  keelemudelit 24.–25.12 hommikul ei leitud.
- Järjekorda: 1190 Kling/Seedance eesti klipp ja
  alamkomplekti osakaal; 1191 Super-Mem kood, hind ja
  eesti vestlusmälu; 1192 SDForcer sõltumatu kordus ja
  materjalide haru asendus MIT teega.
