# Pakk 197 — Inworld Realtime STT-1.5 ja SAVA: turn detector avatud, äratundja kinni, eesti keel STT-s puudu

Kuupäev: 2026-12-19 22:57 EET. Uudiste kontrolli leid: mudel ilmus
17.12.2026, uudisteportaalid 19.12. Järjekorra ülemine teema 13 on
uudiste kontroll; teema 112 (Epoch jaanuaris) ei ole veel aeg.

## Kaart

| Väli | Realtime STT-1.5 | SAVA |
|---|---|---|
| Firma / riik | Inworld AI, USA | Inworld AI, USA |
| Release | 17.12.2026 (blogi Published) | 18.11.2026 |
| Tüüp | voogedastav kõnetuvastus (ASR) | kõne- ja voorulõpu detektor |
| Parameetrid | avaldamata | 25,5M |
| Arhitektuur | avaldamata | Mamba-2 + libiseva akna attention, 4 horisonti (0/200/400/800 ms) |
| Juurdepääs | ainult pilve API, mudeli ID `inworld/inworld-stt-1.5` | kaalud ja kood Apache 2.0, HF `inworld/sava`, PyPI `inworld-sava` |
| Hind | 0,10 USD heli-tund kõigil plaanidel | tasuta, 1 CPU lõim, alla 3 ms 40 ms kaadri kohta (M3 Max, tootja mõõtmine) |
| Keeled | 30, eesti keelt nimekirjas ei ole | keeleloendit ei ole, treenitud umbes 5000 h unikaalset heli |
| Äpid | hääleagendid, subtiitrid, podcasti diariseerimine | sama ahel API sees; kogukonna GGUF/ONNX/TensorRT teisendused |

Allikad: https://inworld.ai/blog/introducing-realtime-stt-1-5 ,
https://inworld.ai/blog/introducing-sava ,
https://docs.inworld.ai/stt/languages ,
https://benchmarks.coval.ai/models/inworld-stt-1.5 ,
https://www.marktechpost.com/2026/12/19/inworld-realtime-stt-1-5-speech-to-text/

## 1. Mis muutus

**Fakt:** STT-1.5 asendab eelmise kõneaktiivsuse ja vooru tuvastuse
SAVA-ga. Vahetus on üks rida: mudeli ID. Voog WebSocketi kaudu,
fail kuni umbes 16 MB REST-iga, async kuni 6 h. Lisad eraldi hinnaga:
kõnelejate diariseerimine ja Voice Profile (emotsioon, stiil, vanus,
sugu, aktsent, 18 keelt). Kuni 100 võtmeterminit kallutavad
äratundmist, keelevihje on vihje, mitte lukk.

**Fakt:** hind langes nõudmisel 0,15 pealt 0,10 USD peale tunnis ja
sama hind kehtib voole, failile ja batchile. Võrdlus nimekirjahindadega
(MarkTechPosti tabel): Soniox stt-rt-v6 0,12, Deepgram Flux inglise
0,39, AssemblyAI Universal-3.6 Pro RT 0,45 USD/h. Arvutusena on
STT-1.5 Deepgramist 3,9x ja AssemblyAI-st 4,5x odavam tunnis;
lisad ei ole sees.

## 2. Täpsus: tootja arvud ja üks sõltumatu mõõtmine

**Fakt (tootja mõõtmine, sisemine):** vestlus-inglise WER 3,85 → 2,53
protsenti (-34 protsenti), kõik 8 inglise tingimust paranesid
(WildASR, Pipecat, VoxPopuli, voog, 5 jooksu keskmine). FLEURS-is
langes viga 28 keeles 30-st: makedoonia -54 (31,97 → 14,79),
kantoni -45, poola -41; suured keeled vähe: prantsuse -2,
vene -3, hispaania -7 protsenti. Avalikku edetabelit lubatakse
kuupäevata.

**Fakt (sõltumatu):** Coval mõõdab 19.12 seisuga keskmiselt 57 ms
lõpusektsioonini (8./35) ja WER 2,5 protsenti (13./36), 1438
viivitus- ja 3106 WER-näidist 09.–19.12. TTFT on 1044 ms.

**Teooria:** 58 ms pealkiri mõõdab aega pärast kõne lõppu Coval-i
seadistusel, mitte vooru lõpu otsust. Tootja enda demos tuleb final
0,8 s pärast viimast sõna, kui SAVA on sees. Kaks arvu mõõdavad eri
asja: äratundja kiirus vs vooru lõpu ootamine. Register vajab STT
kaardile kahte viivitusvälja eraldi, muidu võidab alati see, kes
voorulõpu välja jätab.

## 3. Hallutsinatsioon oma mõõdikuna

**Fakt (tootja mõõtmine):** 400 kõneta klippi (8 s, 100 rühma kohta):
STT-1.5 tagastas sõnu 6 protsendil, Whisper large-v3 26 ja turbo 33
protsendil. Puhas vaikus: 0 vs 50/50 protsenti. Naer, köha, hingamine
on raskeim: 21 vs 38/54 protsenti. Meetod: üks kord failina API
kaudu, klipp loeb, kui transkriptis on sõna, mis ei ole heli
kirjaviis.

See kinnitab paki 63 joont: vaikuse hallutsinatsioon on eraldi
mõõdik, mitte WER-i kõrvalnäht. Siin on see müügiargument, sest
hääleagent, kes kuuleb sõnu vaikuses, vastab olematule.

## 4. SAVA: avatud osa on detektor, mitte äratundja

**Fakt:** SAVA annab iga 40 ms tagant kaks tõenäosust: kas kaadris
on kõne ja kas voor on lõppenud (4 horisonti). AMI koosolekutel
püüab vaikimisi seadistus umbes 48 protsenti voorulõppudest 500 ms
sees (726 voorulõppu, 8054 pausi), 1,6 s varutaimeri toel; sama
pauside katkestamisega vaikusetaimer püüab peaaegu null. SAVA enda
blogis: 85,5 protsenti 200 ms sees vs smart-turn 30,8, mediaanviivitus
71 vs 210 ms (tootja mõõtmine, smart-turn andmestik).

**Fakt:** kogukond on SAVA juba teisendanud: GGUF (Q8_0 26,4 MiB),
ONNX int8 26,5 MB, TensorRT. Avatud detektor levib, kinnine
äratundja mitte.

**Teooria:** see on sama muster mis pakis 196 adapteriga, peegelpildis:
avatakse kiht, mis ei ole äriline tuum, ja tuum jääb API taha.
Detektori avamine ostab usaldust ja integratsioone; äratundja hind
0,10 USD/h on see, mida müüakse. Registrisse kuulub väli, milline
kiht on avatud: detektor / adapter / kaalud / andmed / retsept.

## 5. Eesti nurk: asümmeetria ühe firma sees

**Fakt:** STT 30 keele nimekiri dokumentatsioonis (loendusmeetod:
nimekirja read): ar, yue, zh, cs, da, nl, en, fil, fi, fr, de, el,
hi, hu, id, it, ja, ko, mk, ms, fa, pl, pt, ro, ru, es, sv, th, tr,
vi. Eesti keelt ei ole. Soome, rootsi, taani on sees, läti ja leedu
samuti puudu.

**Fakt:** sama firma Realtime TTS-2 räägib eesti keelt (Tier 2,
`et-EE`, 470 keele seas dokumentatsiooni järgi). Firma suu oskab
eesti keelt, kõrv mitte.

**Teooria:** eesti NPC ahelast pakist 84 jääb Inworld välja
äratundja kohalt, aga SAVA sobib sinna detektorina ka ilma eesti
äratundjata, sest voorulõpp on akustiline, mitte keeleline otsus.
See on testitav: SAVA eesti kõnel TalTechi ASR-i ees, voorulõpu
püüd 500 ms sees versus vaikusetaimer, protokoll pakist 63 plokkidega.
Järjekorda 669.

## 6. Loendus ja staatus

- Mudelid selles pakis: 2 (STT-1.5 kinnine, SAVA avatud), meetod:
  tootja release'id 17.12 ja 18.11.
- Keeled: STT 30 nimekirja loendusega, eesti 0; Voice Profile 18;
  TTS-2 470 dokumentatsiooni väitena.
- Sõltumatud mõõtmised: 1 (Coval), tootja sisemised: inglise 8
  tingimust + FLEURS 30 keelt, 5 jooksu keskmised.
- Staatus: elus, API-s; eelmine STT-1 jääb ID-na alles, pensioni
  kuupäeva ei ole.

## Järjekorda lisatud

669. SAVA eesti kõnel: voorulõpu püüd ja pauside katkestamine
eesti vestlushelil versus vaikusetaimer ja Silero, TalTechi ASR-i
ees, paki 63 protokoll (pakist 197).
670. STT viivitus kahe väljana registrisse: äratundja lõpusektsioon
versus voorulõpu otsus, detsembri STT mudelite loendus meetodiga
(pakist 197).
671. Inworld STT eesti keele lisandumine ja avalik edetabel:
kas et tuleb 30 keele hulka ja kas tootja WER peab sõltumatul
mõõtmisel (pakist 197).
