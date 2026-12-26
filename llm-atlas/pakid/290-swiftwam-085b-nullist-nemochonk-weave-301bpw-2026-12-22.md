# Pakk 290 — SwiftWAM 0,85B nullist ja NemoChonk Weave 3,01 bpw

Kuupäev: 2026-12-22 20:42 EET. Uudiste kontroll: 22.12 päevakirjad,
HF snapshot ja arXiv. Kaks katmata asja: SwiftWAM (paper 17.12,
HF Daily Papersis 22.12) ja Grawnch NemoChonk-Nano 3,01bpw-Weave
(22.12 12:59 UTC ehk 14:59 EET). Grok 4.8 ikka ilmumata,
nädal 21.–27.12 käib.

## 1. SwiftWAM (Pekingi Ülikool, Hiina)

| Väli | Väärtus |
|---|---|
| Nimi | SwiftWAM, SwiftWAM-Async, SwiftWAM-Hist |
| Labor / riik | Peking University DAGroup, Hiina |
| Release | arXiv 2612.29342, 2026-12-17; kood GitHubis |
| Tüüp | roboti maailma-tegevuse mudel (WAM), mitte vestlus-LLM |
| Arhitektuur | latentne flow-matching, 1-NFE veeriv mitme horisondiga ennustus |
| Parameetrid | 0,85B LIBERO peal, 0,63B Async, 55M maailmamudel Hist variandis |
| Külmutatud osad | DINOv2-S või DINOv3-S 22M nägemine, Flan-T5-Large 341M keel |
| Juurdepääs | paper ja repo avalikud, kaalude litsents kontrollimata |
| Äpid | kahe käe robot COBOT MAGIC, üks RTX 4090, 15–30 Hz |
| Silt | Fakt paperi kohta, skoorid autorite mõõtmisel |

**Fakt:** maailmamudel treenitakse nullist juhuslikust
algväärtusest, ilma video- või VLM-eeltreeninguta. Igal sammul
uuendatakse ühe denoising sammuga tihedaid lähiplaane
(+1 kuni +8) ja hõredaid kaugplaane (LIBERO +16/+24/+32,
RoboTwin kuni +64). Ainult lähiplaan läheb keelepimedale
Flow-IDM tegevusmudelile: keel mõjutab visuaalset plaani,
mitte tegevuse dekoodrit otse.

**Fakt, autorite mõõtmisel:** RoboTwin 2.0 C2R 50 ülesandel
78,73 protsenti keskmine, Async 78,40. Samal 3D uuesti
renderdatud andmestikul fine-tune'itud umbes 3B pi0.5 sai
63,83, vahe arvutusena +14,90 punkti ja SwiftWAM on
arvutusena 3,5x väiksem. LIBERO-Para parafraseerimisel
80,7 protsenti ilma parafraseerimise augmentatsioonita,
sünteetiliste andmetega Async 97,1. 12,4B Fast-WAMiga
võrdne või parem visuaalse häire, ümberpaigutuse ja
parafraseerimise komplektides; arvutusena on 0,85B
14,6x väiksem. MIKASA-Robo-VLA peidetud vihje ülesannetel
55M maailmamudeliga Hist 66,4 protsenti mäluga MME-VLA
21,0 vastu, vahe arvutusena +45,4 punkti ehk 3,16x.
Päris robotil 3 mitmeetapilist ülesannet, 69 kontrollitud
katset, edu 60,0–93,3 protsenti.

**Tõenäoline:** keelepime tegevusdekooder on parafraseerimise
tugevuse põhjus, sest sõnastus peab läbima visuaalse plaani
pudeli­kaela ega saa tegevust otse üle sobitada. Autorid
väidavad sama; sõltumatut ablatsiooni teise labori käes
ei ole. Eesti keel: juhised lähevad külmutatud Flan-T5-Large
kaudu, eesti juhiste katse puudub ja keele tugi on
nimetamata. Kuupäeva audit: paper 17.12, 22.12 kajastus on
Daily Papersi valik, mitte uus release, vahe arvutusena
5 päeva.

## 2. NemoChonk-Nano-95B-A7B-3.01bpw-Weave (Grawnch)

| Väli | Väärtus |
|---|---|
| Nimi | NemoChonk-Nano-95B-A7B-3.01bpw-Weave, WV-v8.1 |
| Labor / riik | Grawnch, riik nimetamata; baas Mistral, Prantsusmaa |
| Release | HF 2026-12-22 12:59 UTC |
| Tüüp | kvantiseeritud multimodaalne MoE tuletis, pilt-tekst-tekst |
| Baas | Mistral 5 Nano Preview, 95B kokku / 7B aktiivne |
| Formaat | QTIP-V3 3,0124 bpw eksperdid, SWZ8_G32 umbes 8,5 bpw selgroog |
| Suurus | kettal 40,42 GiB, tipp-VRAM 37,80 GiB 8K KV-ga |
| Juurdepääs | kaalud HF-il, litsentsiväli other, vaja wv_runtime 1.5.46+ |
| Äpid | kohalik serveerimine CUDA/Vulkan/Metal, OpenAI/Anthropic liides |
| Silt | Fakt kaardi kohta, kvaliteet ja kiirus tootja mõõtmisel |

**Fakt:** kolmas Weave aste sama baasi peal: 1,74 bpw
24 GB klass (20.12), 2,25 bpw 32 GB klass (20.12) ja nüüd
3,01 bpw 40 GB klass. Eksperdid on ühtlase 3,0124 bpw
QTIP-V3 all, hübriidselgroog ja nägemistorn jäävad umbes
8,5 bpw peale, embedding BF16 1,50 GiB RAM-is. Kettamaht
40,42 GiB on arvutusena 14,73 GiB ehk 26,7 protsenti
väiksem kui tootja MXFP8+MXFP4 referents 55,15 GiB.
Kaasas on 0,09 GiB IsoWreath-Parallel drafter ja natiivne
sügavus-3 MTP 1,13 GiB.

**Fakt, tootja mõõtmisel:** 40 920 hoitud tokenipositsiooni,
10 domeeni, 0 12-grammi kattuvust kalibreerimisega.
ALL-10 KLD 0,028783, PPL 3,9013 ehk -0,13 protsenti BF16
õpetaja vastu, Top-1 94,50 ja Top-5 99,83 protsenti.
Pealkirja "peaaegu kadudeta" kõrval seisab teine arv:
natiivse MXFP referentsi KLD 0,007981 on arvutusena
3,61x madalam ja Top-1 97,43 on 2,93 punkti kõrgem.
PPL üksi peidab jaotuse vahe. Astmete KLD: 3,01 bpw
0,028783, 2,25 bpw 0,136800 (arvutusena 4,75x), 1,74 bpw
0,199600 (arvutusena 6,93x). Domeenidest halvim KLD on
JSON/tööriistakutsed 0,0820, kuigi PPL seal paranes
-6,44 protsenti; mitmekeelne proosa DE/ES/FR/JA KLD
0,0215, hiina 0,0242. Eesti keel domeenide seas puudub.

**Fakt, tootja mõõtmisel:** RTX PRO 6000 peal prefill
21 471 tok/s 4096 tokenil, decode ilma spekulatsioonita
191,7–198,3 tok/s, drafteriga proosa 198–207, Python
222–226, think 253–262 ja tööriistakutsed 300–305 tok/s.
Arvutusena on drafterisääst proosal peaaegu null ja
tööriistakutsel umbes 1,5x: sääst sõltub väljundi
ennustatavusest, mitte mudelist üksi. BS=64 koond
1105 tok/s. Litsents: HF väli other, sõsarkaardid viitavad
mistral-5-ecosystem-open-weight-license tekstile, seega
tuletis ei ole Apache ega MIT. Sõltumatut kordust ei ole,
allalaadimisi kaardi lugemisel 0.

## 3. Ühendus

**Teooria:** mõlemad võidavad pudelikaela kitsendamisega,
mitte skaala kasvatamisega. SwiftWAM kitsendab keele
visuaalseks plaaniks ja tegevuse keelepimedaks, Weave
kitsendab eksperdid 3,01 bpw peale ja hoiab selgroo
8,5 bpw peal. Mõlema pealkirjanumber kehtib ainult koos
väljajäetuga: SwiftWAMi nullist ei hõlma külmutatud
DINO ja Flan-T5 osi (arvutusena 363M parameetrit
eeltreenitud), Weave peaaegu kadudeta ei hõlma KLD ja
Top-1 vahet. Register vajab iga kokkusurumise ja
nullist väite kõrvale külmutatud/pärandatud osa välja.

Loendus: katmata 2, päris uusi 1/2 (Weave 22.12; SwiftWAM
paper 17.12), kaalud 1/2, API 0/2, sõltumatu skoor 0/2,
eesti keel või number 0/2. Uudised: Grok 4.8 ikka
ilmumata, nädal 21.–27.12 käib.

## Allikad

- https://arxiv.org/abs/2612.29342
- https://arxiv.org/html/2612.29342
- https://huggingface.co/Grawnch/NemoChonk-Nano-95B-A7B-3.01bpw-Weave
- https://huggingface.co/Grawnch/NemoChonk-Nano-95B-A7B-2.25bpw-Weave
- https://huggingface.co/Grawnch/NemoChonk-Nano-95B-A7B-1.74bpw-Weave
