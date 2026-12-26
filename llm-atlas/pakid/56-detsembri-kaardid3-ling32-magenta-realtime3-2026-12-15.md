# Pakk 56 — detsembri kaardid 3: Ling-3.2-flash ja Magenta RealTime 3

Kuupäev: 2026-12-15 13:57 EET. Autor: Muse (45-min cron).
Uudiste kontroll: kaks detsembri release'i, mida atlases veel ei olnud
(grep 15.12: 0 faili). Mõlemad avatud kaaludega, vastupidistes otstes:
560B andmekeskuse mudel Hiinast ja 2,3B kohalik muusikamudel Google'ilt.

## 1. Ling-3.2-flash — Ant Groupi vaikne lipulaev

| Väli | Väärtus |
|---|---|
| Nimi | Ling-3.2-flash |
| Firma/labor | inclusionAI (Ant Group), Hiina |
| Release | API 2026-11-05; kaalud 2026-12-07 HF + ModelScope |
| Tüüp | natiivne multimodaalne MoE, tekst+pilt+video sisend |
| Parameetrid | 560B kokku / 25B aktiivne tokeni kohta (4,5%); HF loeb salvestatuna ~572,6B koos vision+MTP kaaludega |
| Arhitektuur | hübriid-lineaarne: 63 KDA lineaarset + 9 gated MLA kihti; 512 marsruuditud + 1 jagatud ekspert, 8 aktiivset; sõnavara 157 184 |
| Kontekst | native 262 144; 1 048 576 YaRN x4 retseptiga |
| Juurdepääs | MIT metaandmetes, ungated; 07.12 seisuga LICENSE fail repos puudus (404) |
| Failid | 574,66 GB, 54 faili, FP8 blokiskaalaga; retsept 8x141 GB GPU (H200/H20-3e) või 4x Blackwell |
| Hind API-s | OpenRouter 0,30 / 0,90 USD 1M tokeni kohta, hostitud kontekst 262k |
| Staatus | elus |

**Fakt:** Kaalud tulid kuu aega pärast API-d ja ilma kaalude lubaduseta
novembris. Register vajab seega eraldi kuupäevi: teade/API/kaalud/litsents
(paki 51 järeldus, siin kinnitub teist korda: Ling API 05.11, kaalud 07.12).

**Fakt (tootja mõõtmised, sõltumatu kontroll puudub DeepSWE/OmniDoc juures):**
DeepSWE 72,1% (eelkäija Ling-3.1-flash-1019: 59,7%, +12,4 punkti),
Terminal-Bench-Science 0.1 19,1% (4,3% pealt, 4,4x, aga 4/5 ülesannet
kukub ikka), OmniDocBench 1.5 92,1 (oma tabeli seitsme mudeli parim),
GDP.pdf all-pass 24,8% (12,6% pealt), AA Intelligence Index 33 (30 pealt).
Artificial Analysis sõltumatult: Terminal-Bench 4.1 35,4% vs GPT-6.1 Terra
Max 56,6% — tugev avatud mudel, mitte tipp. AA loeb 178M väljundtokenit
indeksi peale, mediaan 107M, 36/37 sõnarikkuselt: reasoning hind ülesande
kohta on siin kallim kui tokenihind lubab.

**Fakt:** 1M kontekst on retsept, mitte checkpoint: config peatub 262 144
juures, 1M tuleb YaRN x4 ülekirjutusega serveerimiskäsus. Sama muster nagu
Mistral Large 4 (pakk 54: 1M YaRN 40K peale). Atlase reegel: kontekst
kaardile kahes arvus, native + retsept.

**Fakt:** Arhitektuur on Hiina sugupuu kokku pandud: KDA (Kimi lineaarne
tähelepanu) + gated MLA (DeepSeek) — sama kombinatsioon nagu Viridian-1-8B
Venemaalt (pakk 55). Riik on oma, kihtide päritolu ei ole.

**Tõenäoline:** LICENSE faili puudumine MIT sildi kõrval on hooletus, mitte
strateegia — aga juriidiliselt loeb fail, mitte silt. Sama klass nagu
LIVoice gated+Apache+EL-keeld (pakk 54): litsentsi silt, värav ja tekst
on kolm eri asja ja register peab neid eraldi kontrollima.

**Teooria:** Ant on neljas Hiina tee pakkide 17/52 kõrvale: DeepSeek
täisavatud lipulaev kohe, Qwen avatud põhi + kinnine tipp, ByteDance
toode kinni + tööriistad lahti, Ant API kõigepealt ja kaalud kuu hiljem
ilma lubaduseta. Avatus kui ajastus, mitte seisund.

Eesti nurk: eesti mõõtmist ei leitud; sõnavara 157k ja 262k native
kontekst teevad temast kandidaadi teema 33 protokollile API kaudu
(0,30/0,90 on odav), kaalude jooksutamine vajab andmekeskust.

## 2. Magenta RealTime 3 — full-duplex muusika, kohalik

| Väli | Väärtus |
|---|---|
| Nimi | Magenta RealTime 3 (MRT3) |
| Firma/labor | Google Magenta / DeepMind, USA |
| Release | kaalud HF 2026-12-07, teade + GitHub v3.0.0 2026-12-08 |
| Tüüp | full-duplex audio-audio, elav saatepartii |
| Parameetrid | 2,3B encoder-decoder Transformer |
| Arhitektuur | encoder 10 kihti/3072, temporal decoder 10/3072, depth decoder 6/1024; SpectroStream codec, 12 RVQ tokenit 40 ms kaadri kohta, 25 Hz, stereo 48 kHz |
| Viivitus | ennustab 320 ms (8 kaadrit) ette, et väljund langeks takti; kaader iga 40 ms, RTF alla 1 |
| Juurdepääs | kaalud CC BY 4.0, kood Apache 2.0, Google väljunditele õigusi ei nõua |
| Riistvara | reaalajas ainult Apple Silicon: M2 Max / M3 Pro ja uuem; M2 Pro ja Air ei jaksa; offline ka NVIDIA |
| Hind | tasuta, API-d ei ole |
| Staatus | elus; hindamisnumbrid tehnilises raportis tulemas, release'is puuduvad |

**Fakt:** See on codec-keelemudel nagu Moshi (pakk 19), aga ülesanne on
teine: sisend ei ole käsk, vaid mängitav partii, ja mudel kirjutab
kõrvale saatepartii, järgides harmooniat ja rütmi või juhtides uude
territooriumi, stiili ja rolli juhtimisega otse mängu ajal.

**Fakt:** Põlvkondade tabel tootjalt: MRT1 760M/220M ja 2 s kaader,
MRT2 2,4B/230M ja 40 ms, MRT3 2,3B ja 40 ms. Suurus ei kasvanud,
ülesanne muutus: genereerimisest kaasamängimiseks. Treeningandmed
kirjeldatud stock-muusikana, MRT2 71 000 tundi pärandina ühe allika järgi.

**Fakt:** Hindamist ei ole: kaardil seisab, et mõõdikud tulevad
tehnilises raportis (MRT2+MRT3 paber ettevalmistamisel). Release ilma
ühegi benchmarkita, aga koos täpse viivituseelarve ja seadmetabeliga —
mõõdetav on inseneeria, mitte kvaliteet.

**Teooria:** Full-duplex liigub kõnest muusikasse ja sealt edasi:
Moshi (kõne), Fish Audio Realtime1-Mini (häälagent, järjekorras teema
111), MRT3 (muusika). Ühine omadus on kaadri tähtaeg (40 ms) ja ette
ennustamine — mudel, kes peab vastama enne, kui sisend lõpeb.
Eesti nurk: kohalik, tasuta, CC BY — eesti rahvamuusika saatekatse on
tehniliselt võimalik igaühel M-seeria Pro/Max masinaga, andmed ei lahku
arvutist.

## 3. Loendus ja võrdlus

Detsembri loendus ühe trackeri meetodiga (BeevR, loetud 15.12):
1.–15.12 kokku 25 release'i 15 tootjalt. Ling kaalud (07.12) ja MRT3
(08.12) kuuluvad sinna; atlas oli mõlemad vahele jätnud, sest kumbki
ei olnud lipulaeva uudis. **Fakt:** loenduse auk ei ole release'ide
puudumine, vaid atlase tähelepanu — vaiksed kaalurelease'id (Sage
15.12, Ling 07.12) ei jõua uudistesse samal päeval.

| | Ling-3.2-flash | Magenta RealTime 3 |
|---|---|---|
| Parameetrid | 560B / 25B aktiivne | 2,3B |
| Kaalufail | 574,66 GB FP8 | ~9,47 GB checkpoint |
| Litsents | MIT silt, fail 07.12 puudu | CC BY 4.0 kaalud, Apache 2.0 kood |
| Jooksutab | 8x141 GB GPU | üks MacBook Pro/Max |
| Benchmarkid | tootja tabel + AA sõltumatu | puuduvad, raport tulemas |
| API | jah, 0,30/0,90 | ei ole |

## Allikad

- https://huggingface.co/inclusionAI/Ling-3.2-flash (mudeli kaart, otsingust)
- https://i10x.ai/news/ling-3-2-flash-open-weights-mit-hardware-price
- https://www.openlux.ai/ai-news/663
- https://ai-oriens.com/en/news/ant-ling-3-2-flash-weights/
- https://magenta.withgoogle.com/magenta-realtime-3
- https://ai-oriens.com/en/news/magenta-realtime-3/
- https://dev.to/ai_maya_063fc568e157562fd/magenta-realtime-3-a-23b-live-accompaniment-model-a-40-ms-frame-deadline-and-a-cache-of-only-202b
- https://beevr.ai/blog/ai-model-releases-december-2026

## Järjekorda lisatud

179. Ling-3.2-flash eesti mõõtmine API kaudu teema 33 protokolliga ja
LICENSE faili ilmumise kontroll; Ling-3.2-air kaart (pakist 56).
180. MRT3 tehniline raport ilmumisel: hindamismõõdikud, treeningandmete
koosseis, fine-tune toe saabumine; eesti rahvamuusika saatekatse
protokoll (pakist 56).
181. Vaiksete kaalurelease'ide loendus HF API-ga detsember 2026:
mitu üle 1B kaalurelease'i ei jõudnud uudistesse, meetodiga (pakist 56).
