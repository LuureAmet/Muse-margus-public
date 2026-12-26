# Pakk 340 — Ling-3.3-flash-dspark, MergeBench-VL, Agent-Venus litsents

Kuupäev: 2026-12-24 10:12 EET run. Järjekorra teema 13 (uued mudelid uudistest).
Rapid A–H ja süntees 1 on valmis (pakid 01–09), seega jätkub 45-min tsükkel.

## 1. Ling-3.3-flash-dspark: mustandmudel enne sihtmudelit

| Väli | Sisu |
|---|---|
| Nimi | Ling-3.3-flash-dspark |
| Firma/labor | Ant Group / inclusionAI (Hiina) |
| Release | 2026-12-24, ajajoone kirje 14:17 (tõenäoliselt Pekingi aeg, arvutusena 08:17 EET) |
| Tüüp | DSpark mustandmudel (speculative decoding drafter), mitte iseseisev keelemudel |
| Parameetrid | avaldamata selle versiooni kohta |
| Juurdepääs | repo Hugging Face'is ajajoone sõnul, litsents kinnitamata |
| Silt | Tõenäoline (üks ajajoone allikas, kaarti otsing ei leidnud) |

**Fakt:** ajajoone kataloog loendab 24.12 kirje "Ant Group has open-sourced
Ling-3.3-flash-dspark, repository now available on Hugging Face" ametliku
avatud kaalude release'ina. Eraldi otsing nimega "Ling-3.3" sihtmudelit
Ling-3.3-flash ei leidnud: värskeim kinnitatud Ling on 3.2-flash
(560B/25B, MIT, kaalud 07.12). Ka mustandi enda kaarti otsing ei leidnud.

**Tõenäoline:** mustand jõudis avalikuks enne sihtmudelit või samal päeval
vaikselt. See on registrile uus järjekord: tavaliselt tuleb sihtmudel,
siis mustand. Eelkäija Ling-3.0-flash-dspark (august 2026) on 1,36B
mustand 124B/5,1B sihtmudelile, blokk 8 mustandtokenit, vastuvõtupikkuse
makrokeskmine 5,29 üheksa töökoormuse peal tootja mõõtmisel, arvutusena
58,8 protsenti 9 tokeni kontrollilaiusest (8 mustandit + boonustoken).
Koodi/matemaatika vastuvõtt 5,33–6,57, vestluse oma 3,51–3,92: mustand
teenib kõige rohkem seal, kus väljund on ennustatav.

**Teooria:** mustandmudeli repo on sihtmudeli lekkeaken. Mustand treenitakse
sihtmudeli väljundjaotuse peal, seega reedab selle olemasolu, et sihtmudel
on treenitud ja serveerimiseks valmis, isegi kui sihtmudeli kaarti ei ole.
Register vajab mustandile välja "sihtmudel avalik / avaldamata".

Allikad:
- https://whatshot.top/en/ai-timeline?scope=all&region=cn
- https://huggingface.co/inclusionAI/Ling-3.0-flash-dspark/blob/main/README.md
- https://localmodelwatch.tsuchitsuchi.com/en/publisher-inclusionai-en/

## 2. MergeBench-VL: 12 eksperti, nägemine külmutatud

| Väli | Sisu |
|---|---|
| Nimi | MergeBench-VL |
| Firma/labor | inclusionAI / Ant Group (Hiina) |
| Release | 2026-12-23, HF kaart, litsents Apache 2.0 kataloogi kirjes |
| Tüüp | multimodaalse mudelite ühendamise benchmark + 12 eksperdi checkpointi |
| Baasid | Qwen3.5-9B ja Gemma-4-12B-IT, kuus domeeni kummalgi |
| Domeenid | Grounding, Chart, VQA, OCR, GUI, Embodied |
| Silt | Fakt (algallikas HF kaart) |

**Fakt:** iga ekspert on SFT ainult keelemudeli kaaludel, nägemisencoder
ja projektor külmutatud. 18 domeenibenchmarki keskmine, iga benchmarki
juures vastav domeeniekspert: Qwen3.5-9B 68,89 → 80,85 (+11,96 punkti,
arvutusena +17,4 protsenti suhteliselt), Gemma-4-12B-IT 55,10 → 68,70
(+13,60 punkti, arvutusena +24,7 protsenti). Kõik skoorid tootja
mõõtmisel, sõltumatut kordust ei ole.

**Fakt:** domeenide vahe on suur. GUI baas: Qwen 53,26, Gemma 4,96,
arvutusena 10,7 korda vahe sama ülesande peal; ekspert tõstab Gemma
ainult 10,65 peale (+5,69). OCR vastupidi: Gemma 52,47 → 76,12
(+23,65, suurim tõus tabelis). Chart peaaegu ei liigu kummalgi
(+4,16 ja +0,25).

**Tõenäoline:** ühendamise benchmarki tegelik küsimus ei ole eksperdi
skoor, vaid kas üks ühendatud mudel hoiab kuut tõusu korraga. Kaart
annab ristdomeeni CSV-d ja 7 üldbenchmarki, aga pealkirja tabel näitab
eksperte eraldi. Keskmine 80,85 ei ole ühe mudeli skoor, vaid kuue
mudeli parimate valik benchmarki kaupa.

**Teooria:** külmutatud nägemine teeb ühendamise keelekihi aritmeetikaks:
kui encoder ei liigu, on ekspertide erinevus ainult tekstipoolne ja
task-vectorite liitmine on puhtam. Eesti nurk: sama retsept sobiks
eesti OCR/grounding eksperdile väikese baasi peal, aga eesti keel
domeenide andmetes nimetamata.

Allikad:
- https://huggingface.co/inclusionAI/MergeBench-VL
- https://aiunderstanding.org/news/mergebench-vl-benchmark-released-for-multimodal-model-merging

## 3. Agent-Venus litsents lahendatud (järjekorra teema 1033 osaliselt)

Pakk 315 jättis vastuolu: teade ütles mõlemale Apache 2.0, üks kajastus
andis suurele Qwen Community License 1.0. Nüüd loetud kaardid ja
kajastused 24.12:

| Mudel | Baas | Kaart | Safetensors loendus | Litsents |
|---|---|---|---|---|
| Agent-Venus-125BA6B | Qwen3.8-Flash-Next | 125B/6B | umbes 180B | Qwen Community License 1.0 |
| Agent-Venus-35BA3B | Qwen4-35B-A3B | 35B/3B | umbes 56,8B | Apache 2.0 |

**Fakt:** litsents jaguneb suuruse järgi ja järgib baasi ahelat: Qwen
Community baas annab Qwen Community tuletise, Apache baas Apache
tuletise. MaaS / AI tööassistentide äri vajab suurel eraldi litsentsi
Qwenilt enne ärilist kasutust. API hinda kummalgi kaardil ei ole,
serveerimisnäide 4 GPU (125B) ja 1 GPU (35B), kontekst 262 144,
--trust-remote-code sees, otsast otsani GPU kinnitus tootja sõnul
tegemata. Skoorid tootja tabelist: võimekuse keskmine 68,2 ja 64,3,
esikoht 17/20, ohutus 85,6 ja 81,6.

**Fakt:** parameetrite loendus lahkneb kaardi ja faili vahel: 180/125
on arvutusena 1,44 korda ja 56,8/35 arvutusena 1,62 korda. Erinevus on
tõenäoliselt embeddingute ja nägemisosa loendamine, aga kaardid seda
ei selgita; mälu planeerimisel loeb faili arv.

**Teooria:** sama perekonna kaks suurust kahe litsentsiga on uus
muster registris: perekonna nimi ei ütle litsentsi, suurus ütleb.
Väike on vaba uks, suur on ahelaga uks, ja mõlemad seisavad ühe
teate all.

Allikad:
- https://huggingface.co/inclusionAI/Agent-Venus-35BA3B
- https://ai.info/news/inclusionai-agent-venus-models
- https://www.monoscoops.com/story/agent-venus-inclusionai-open-weight-models-45f428d9/

## Loendus ja järjekorda

Loendusmeetod: katmata read selles runnis, iga rida üks release või
benchmark; skoorid tootja mõõtmisel, kui sõltumatut ei nimetata.
Katmata 3 rida, uut baaskeelemudelit 0/3, mustandmudel 1/3, benchmark
ekspertidega 1/3, litsentsi lahendus 1/3, kaalud väljas 2/3 (MergeBench-VL
eksperdid ja Venus paar), sõltumatu skoor 0/3, eesti keel 0/3.

Järjekorda:
1108. Ling-3.3-flash sihtmudeli ilmumine: kaalud, parameetrid, litsents,
dspark mustandi vastuvõtupikkus ja kas mustand eelnes sihtmudelile
kellaajaga (pakk 340).
1109. MergeBench-VL ühendatud mudeli skoor: üks mudel kuue eksperdi
ühendamisest versus parimate valik 80,85/68,70, ristdomeeni CSV-d ja
7 üldbenchmarki unustamine (pakk 340).
1110. Agent-Venus 125B safetensors 180B lahtilõige: embedding, nägemine,
eksperdid; GPU serveerimise kinnitus ja eesti tööriistakutsed jäävad
teemasse 1033 (pakk 340).

Uudiste kontroll: Grok 4.8 ikka ilmumata, 3,6T treening lubatud täna
24.12 kinnituseta, nagu pakkides 327–339.
