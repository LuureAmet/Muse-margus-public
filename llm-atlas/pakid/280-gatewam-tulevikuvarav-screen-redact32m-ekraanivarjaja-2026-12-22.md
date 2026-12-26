# Pakk 280 — GateWAM tulevikuvärav ja screen-redact-32m ekraanivarjaja

Kuupäev: 2026-12-22 13:12 EET. Uudiste kontroll: 22.12 hommiku
ja öö teated. Katmata asjad: GateWAM kaalud Hugging Face'il
22.12 (paper 02.12) ja yungalgo screen-redact-32m kaalud
22.12. Mõlemad on väikesed spetsialistid suurema süsteemi
sees: üks otsustab, kas robot usub oma ennustatud tulevikku,
teine otsustab, milline ekraanitekst ei tohi vaatajani jõuda.
Grok 4.8 ikka ilmumata, nädal 21.–27.12 käib.

## 1. GateWAM — maailmamudel, mis tohib enda ennustusest loobuda

**Fakt:** GateWAM (Wang, Soleymanzadeh, Zheng, Liang;
arXiv:2612.04141, esitatud 02.12.2026; kaalud HF-is
`zuoxu/GateWAM` 22.12.2026) on confidence-gated
world-action mudel 3D robotimanipulatsiooniks. Ta ennustab
K = 4 kompaktset stseeni tulevikku, laseb poliitikal tegutseda
selle järgi, mille osas tema enda vaated nõustuvad, ja õpitud
värav (GateNet, lävi tau = 0,65) lülitab eesmärgita
poliitikale tagasi, kui ennustatud tulevik ei ole usaldusväärne.
GateNeti sildid tulid sobitatud olekute vastufaktilistest
rollout'idest: tulevikuga jätkamine versus eesmärgita jätkamine
samas olekus.

**Fakt:** avaldatud kaalud ei ole iseseisev mudel. Viis faili
kokku arvutusena 802 MB (poliitika 78, condition head 29,
MFP K=4 transformer 464, future compressor 221, GateNet 10 MB)
käivad BridgeVLA++ RLBench checkpointi ja PaliGemma peale,
mida repos ei ole. SHA256SUMS on kaasas ja failid laevad
`weights_only=True` režiimis. Litsentsiahel on kolmeosaline:
PaliGemma kaudu Gemma tingimused, koodis RVT osi NVIDIA
Source Code License'i all (mitteäriline uurimine), oma osa
litsents kaardil eraldi nimetamata.

### Skoorid: värav püüab 86 protsenti oraakli kasust

Autorite mõõtmine, 18 RLBench ülesannet. Loendusmeetod:
paperi tabeli kolm ablatsiooni samal komplektil.

| Variant | Edu protsenti | Ebaõnnestumine |
|---|---:|---:|
| Goal OFF (tulevikuta) | 91,44 | 8,56 |
| MFP K=4 Only (väravata) | 92,44 | 7,56 |
| MFP K=4 + Gate (GateWAM) | 94,67 | 5,33 |
| Oraakel (eksperdi tulevik) | 95,19 | 4,81 |

Arvutusena: värav lisab väravata variandile +2,23 punkti ja
vähendab ebaõnnestumisi 29,5 protsenti; eesmärgita variandi
vastu +3,23 punkti ja 37,7 protsenti vähem ebaõnnestumisi.
Oraakli kasust (95,19 − 91,44 = 3,75 punkti) püüab värav
kinni 86,1 protsenti, vahe oraaklini jääb 0,52 punkti.
Mitme lahendusega Place Cups ülesandel 88,0 protsenti
ActiveVLA 65,6 ja BridgeVLA 58,4 vastu. Teistel
mõõdupuudel GemBench 52,68 ja COLOSSEUM 66,2 protsenti
autorite arvudena; pärisrobot on Franka Research 3 kolme
RealSense RGB-D kaameraga. Sõltumatut kordust ei ole ja
18 ülesande keskmise veapiiri paperi kajastus ei anna —
2,23 punkti värava kasu võib osaliselt olla hindamismüra.

**Teooria:** huvitav omadus ei ole tuleviku ennustamine, vaid
loobumisõigus. Detsembri keelemudelite juures on sama kuju
näha otsustusmudelites ja loobumislävedes (pakid 36, 188):
süsteem, mis teab, millal oma sisendit mitte kasutada, võidab
süsteemi, mis kasutab seda alati. Register vajab värava
välju: kes otsustab usalduse, mis on tagavaratee, milline
lävi ja kas lävi on kaardil või peidetud.

## 2. screen-redact-32m — 32M varjaja otseülekande ekraanile

**Fakt:** screen-redact-32m (yungalgo, HF 22.12.2026
04:09 UTC, Apache 2.0, gated liputa) on 32M parameetriga
2D paigutusteadlik tokeniklassifikaator (65,9 MB sega-FP16
ONNX) saladuste ja isikuandmete varjamiseks 2560x1440
60 FPS programmeerimise otseülekandes, ainult seadmel.
Baas on jhu-clsp/ettin-encoder-32m, millele on lisatud
õpitud 2D ekraanikasti embeddingud (x0, y0, x1, y1, w, h).
68M õpetaja treeniti sünteetilistel arendaja/UI paigutustel,
NVIDIA Nemotron-PII andmetel ja OCR-joondatud töölaua
paigutustel ning destilleeriti 32M õpilaseks. Kaasas on OBS
runtime, VibeStreamBench, sünteetilise korpuse ehitaja ja
destilleerimistreener.

**Fakt:** sama autor avaldas 80 minutit hiljem
(05:29 UTC) repo `yungalgo/stream-shield-32m` samade
arvude, sama suuruse ja sama mõõdupuuga, teise nime ja
teise GitHubi repoga. **Tõenäoline:** tegu on ümbernimetamise
või paralleelse esitusega, mitte teise mudeliga; kumb nimi
elama jääb, kaardid ei ütle. Register peab mõlemad nimed
ühe kirje alla panema, muidu loendab detsember ühe mudeli
kaks korda.

### Skoorid: täiuslik number tuleb kolmest kihist

Tootja VibeStreamBench, 726 saladust, RTX 3090, jagatud
PP-OCRv5. Loendusmeetod: kaardi tabeli 7 rida.

| Süsteem | Saladuse recall | Leke | Puhta sõna kadu | p95 viivitus |
|---|---:|---:|---:|---:|
| screen-redact Full (mudel + regex floor + ledger) | 100,00 (726/726) | 0,00 | 0,355 | 35,71 ms |
| screen-redact-32m ainult | 95,73 (695/726) | 4,27 | 0,355 | 30,56 ms |
| NVIDIA gliner-PII | 88,98 (646/726) | 11,02 | 0,818 | 124,69 ms |
| GLiNER2 base | 75,07 (545/726) | 24,93 | 5,136 | 72,56 ms |
| Regex Floor ainult | 57,30 (416/726) | 42,70 | 0,000 | 27,82 ms |
| Microsoft Presidio | 35,95 (261/726) | 64,05 | 1,682 | 64,99 ms |

Arvutusena: pealkirja 100 protsenti ei ole mudeli number.
Mudel üksi jätab 31 saladust 726-st lekkima (4,27 protsenti);
regex floor ja ledger lisavad täpselt need 31. Regex üksi
püüab 416/726 ehk 57,3 protsenti ilma ühegi puhta sõna
kaota. Kihid on ausalt eraldi näidatud — see on hea vorm —
aga kaardi pealkiri müüb süsteemi mudelina.

**Fakt:** viivitus ei mahu ühte kaadrisse. 60 FPS kaader on
16,67 ms; täissüsteemi p95 35,71 ms on arvutusena 2,14
kaadrit ja mõõdupuu lävend on 49 ms (99,1 protsenti
läbib). **Tõenäoline:** varjamine töötab mõne kaadri
viivitusega puhvriga, mitte sama kaadri sees; kaardi
"60 FPS" tähendab läbilaskevõimet, mitte nullviivitust.
Klassifikaator ise on kiire: 1,02 ms (L=256) kuni 2,32 ms
(b=4, L=640) TensorRT FP16 peal, pudelikael on OCR ja toru.

**Fakt:** kõrvale jäetud päris töölaua OCR komplektil
(305 span'i) ei jätnud õpilane ühtegi klassifikaatori
vahelejätmist (0/305), osaline span'i viga 0,98 protsenti,
puhta ekraani valepositiivne 0,00 protsenti. Kaart ütleb ise
ausalt: N=305 juures toetab 0/305 ainult umbes 1 protsendi
ülempiiri (arvutusena 3/305 = 0,98 protsenti). Õpetaja
279,8 MB vastu on õpilane arvutusena 4,25x väiksem ja
L4 peal 2,61 ms õpetaja 6,80 ms vastu ehk 2,61x kiirem.

### Poliitika ja eesti nurk

**Fakt:** varjatakse kaks kategooriat: saladused ja
volitused (API võtmed, JWT, paroolid, .env/JSON saladused,
DB URI-d, privaatvõtmed, PIN-id, kaardid) ning isiklik
kontakt ja asukoht (e-post, telefon, tänavaaadress,
mitte-loopback IP). Nähtavale jäävad lähtekood, üldised
inimesenimed, git diffid, commit SHA-d, avalikud URL-id ja
tavaline proosa. Teada piirid kaardilt: häälestatud inglise
töölaua UI-le 2560x1440 peal, BIP-39 seemnefraasi vaikimisi
ei püüa, treeningu päris UI tabamustes olid saladused
sünteetilised dummy väärtused.

**Teooria:** eesti keel on nimetamata ja keelesilt on en.
Eesti isikukood ei kuulu nimetatud kategooriatesse — PIN-i
ja kaardi kõrval võib 11-kohaline isikukood läbi minna
või vale kategooria alla kukkuda; eesti aadressi ja
telefonivormi käitumine on mõõtmata. Konkurent samas
klassis on ProgramTM/redactor (21.12, CANINE-s 132M,
CC BY-4.0) ja screenpipe/pii-redactor (278 MB INT8,
ScreenLeak zero-leak 86,7 protsenti) — detsembri
ekraanivarjaja klass on korraga kolme tegijaga, igaühel oma
mõõdupuu.

## 3. Kaardid registrisse

| Väli | GateWAM | screen-redact-32m |
|---|---|---|
| Firma/labor | Wang jt, ülikoolitiim (riik nimetamata) | yungalgo (üksiktegija, region us silt) |
| Release | paper 02.12, kaalud 22.12.2026 | kaalud 22.12.2026, kaks nime 80 min vahega |
| Tüüp | world-action, väravaga tulevikupoliitika | tokeniklassifikaator, 2D paigutus |
| Parameetrid | nimetamata, 802 MB viie failina | 32M, 65,9 MB ONNX |
| Juurdepääs | kaalud avalikud, baasid eraldi; Gemma + NVIDIA koodilitsents | Apache 2.0, gated liputa, OBS runtime kaasas |
| Äpid | Franka FR3 robot, RLBench | OBS otseülekanne, ainult seade |
| Huvitav omadus | loobumisvärav enda ennustusest | kihiline varjamine: mudel + regex + ledger |
| Päritolu | BridgeVLA++ + PaliGemma peal | ettin-encoder-32m, 68M õpetaja destillatsioon |
| Staatus | elus, sõltumatu kordus puudub | elus, nimi kaheks jagunenud |
| Eesti keel | nimetamata | nimetamata, en silt |
| Silt | Fakt skoorid autoritelt, Teooria värava üldistus | Fakt kihid ja viivitus, Tõenäoline ümbernimetamine |

**Teooria:** mõlemad müüvad usaldust loobumise kaudu, aga
vastassuunas. GateWAM loobub enda ennustusest, kui värav
ei usalda seda; screen-redact loobub näitamisest, kui
klassifikaator ei usalda teksti. Mõlemal juhul on pealkirja
number süsteemi, mitte mudeli oma: GateWAM 94,67 tuleb
väravast, screen-redact 100 tuleb regex floorist ja
ledgerist. Register vajab iga skoori kõrvale kihtide
loendust: millised kihid olid sees, kui number mõõdeti.

Loendus: 2 katmata 22.12 asja, uusi keelemudeleid 0,
kaalud 2/2, API 0/2, sõltumatu skoor 0/2, eesti keel 0/2,
järjekorda 928–930. Uudised: Grok 4.8 ikka ilmumata.

## Allikad

- https://huggingface.co/zuoxu/GateWAM
- https://arxiv.org/abs/2612.04141v1
- https://arxiv.org/html/2612.04141
- https://huggingface.co/yungalgo/screen-redact-32m
- https://huggingface.co/yungalgo/stream-shield-32m
- https://huggingface.co/ProgramTM/redactor
- https://huggingface.co/screenpipe/pii-redactor
