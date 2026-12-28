# Pakk 439 — valitud osa otsustab: Ling-3.3-flash abliteratsioonilaine, 2DSD ja DemandKV

Kuupäev: 2026-12-27 12:27 EET. Järjekorra teema 13: uued
mudelid uudistest. Uut baasmudelit 27.12 uudistes ei ole:
Dory 2.0, LLM-jp-4.2, Ling-3.3-flash, Hy4.1 Flash,
Neutrino-2, Sage-NCP ja ETA-RL-27B on juba kaetud,
Grok 4.8 ikka ilmumata. Katmata kolm asja jagavad üht
kuju: otsustab see osa, mis valitakse välja ja mida
ülejäänu ei puuduta. Ling-3.3-flash sai 27.12 kolm uut
keeldumise eemaldamise ehitust, mis erinevad valitud
tensorite osa poolest; 2DSD spekulatiivdekodeerib
looped mudelit kahel teljel, tokenitel ja sügavusel;
DemandKV hoiab GPU mälus ainult marsruutimisindeksi ja
laeb valitud KV lehed hostimälust nõudmisel. Igaüks
annab arvu, mille nimetaja on valitud osa suurus.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks kajastus või
arvutus nimetatud eeldusega. **Teooria** = minu järeldus,
kontrollitav järgmises pakis. Arvutused on märgitud
sõnaga arvutusena. Lekkinud kaalude linke ei jaga;
siinsed ehitused on MIT baasi avalikud tuletised ja
kirjeldan neid tehnoloogiliselt, ilma moraalita.

## 1. Ling-3.3-flash 27.12 laine: kolm valikut, üks baas

| Väli | Sisu |
|---|---|
| Nimi | OBLITERATUS/Ling-3.3-flash-OBLITERATED, mrfakename/Ling-3.3-flash-abliterated, 0xMagnus/Ling-3.3-flash-NVFP4-UNCENSORED, 27.12.2026 |
| Firma / riik | baas inclusionAI Ling-3.3-flash, Hiina, 560B kokku ja 25B aktiivne, 72 kihti, 512 marsruuditud eksperti top-8 pluss üks jagatud, 1M kontekst, MIT; tuletised kogukonna tegijatelt |
| Tüüp | keeldumise eemaldamise ehitused, unofficial tuletised avalikust baasist |
| Skaala | OBLITERATUS ja mrfakename 566,68 GB FP8, 0xMagnus 341,80 GB NVFP4 |
| Juurdepääs | MIT kõigil kolmel, kaalud avalikud; käitusaeg SGLang, vLLM PR ja kohandatud llama.cpp haru |
| Staatus | tegija mõõtmine kõigil, sõltumatu kordus puudub, eesti keel nimetamata |

**Fakt:** esimene eemaldamine (Blackfrost DERISKED)
tuli 25.12, umbes 40 tundi pärast baasi 24.12
ilmumist, ja 27.12 lisandus kolm. OBLITERATUS valib
kõige kitsamalt: Top-32/512 eksperti kihtides 14–64,
muutub 1734 tensorit 211 321-st ehk 0,82 protsenti,
480 eksperti 512-st kihis jääb bititäpseks koos
kihtide 0–13 ja 65–71, embeddingute, lm_head'i,
ruuterite ja kõigi 329 nägemistensoriga. Arvutusena
32/512 on 6,25 protsenti ekspertidest kihis. Tegija
tabel: kõva keeldumine oma 1000 prompti komplektil
71,5 pealt 0,0 protsendile, JailbreakBench 94 pealt
2 peale, GPQA-Diamond-100 82 pealt 83 peale ja
MMLU-Pro-100 78 pealt 80 peale; kajastus märgib, et
0,5 punkti võimekuse muutused 100 ülesande peal on
müra sees. mrfakename valib laiemalt: rank-2
keeldumise alamruum projekteeritakse välja igast
residuaalvoo kirjutajast kõigis 72 kihis tugevusega
1,3, chat ja think suunad eralduvad kihi 29 ümber ja
tipp on kihtides 35–40, koosinus umbes 0,45–0,65.
Hinnatud 100 promptil chat keeldumine 93/100 pealt
0/100 peale, think 97/100 pealt 4/100 peale, kus neli
olid 768 tokeni piiri juures veel arutlemas ja ükski
lõpetatud vastus ei keeldunud; kahjutu esimese tokeni
KL 0,14. Sama muutus liigub ka 1,51 GB rank-2 LoRA
GGUF-ina, arvutusena 0,27 protsenti 566,68 GB
checkpointist. 0xMagnus valib kolmanda tee: NVFP4
baasil muutub 128 BF16 tihedat tensorit kihtides
8–71, 64 shard'i 141-st ehk 26,11 GB 341,80 GB-st,
arvutusena 7,6 protsenti failidest, ja 311,56 GB
koos kõigi NVFP4 ekspertidega jääb bititäpseks.
HarmBench-240 no_think nõustumine 11/240 pealt
215/240 peale, kõva keeldumine 95,42 pealt 3,33
protsendile, MMLU-1140 87,54 vastu baasi 88,16, kiirus
15,58 tok/s neljal DGX Sparkil. Huvi on õhuke:
OBLITERATUS 8 meeldimist ja 2 allalaadimist,
teistel 0 ja 0 loenduse hetkel. Kõik arvud on tegija
enda promptikomplekti ja kohtunikuga.

**Teooria, valik:** kolm ehitust sama baasi peal on
loomulik katse valitud osa suurusest: 0,82 protsenti
tensoreid, iga residuaalkirjutaja rank-2 projektsioon
ja 128 tihedat tensorit annavad kõik keeldumise
languse nulli lähedale tegija mõõtmisel, aga võimekuse
hind on mõõdetud kolme erineva mõõdupuuga ja ükski ei
ole sõltumatu. Küsimus ei ole, kas eemaldamine töötab,
vaid milline valik säilitab terava oskuse, nagu
paki 438 merge AIME langus näitas teistpidi. Eesti
keel on mõõtmata kahel tasandil: kas keeldumise suund
eesti promptidel on sama alamruum ja kas eemaldamine
rikub käändevormide täpsust. Register vajab iga
eemaldamise kõrvale valitud osa välja: tensorite osa
nimetajaga, kihtide vahemik, rank, tugevus, kohtuniku
omanik ja halvima võimekuse rea muutus. Järjekorda 1429.

## 2. 2DSD: spekulatsioon kahel teljel, tokenid ja sügavus

| Väli | Sisu |
|---|---|
| Nimi | 2DSD: Two-Dimensional Speculative Decoding for Looped Language Models, arXiv 2612.35772, 23.12.2026 |
| Autorid | Minseo Kim jt, kümme autorit |
| Tüüp | meetod, mitte mudel: spekulatiivdekodeerimine looped keelemudelitele |
| Skaala | mitu looped mudelit, suurused ja riistvara kokkuvõttes nimetamata |
| Juurdepääs | paper; koodi ja kaalude seis kajastuses nimetamata |
| Staatus | autorite mõõtmine, eesti keel nimetamata |

**Fakt:** looped mudel kasvatab efektiivset sügavust
parameetreid lisamata, aga viivitus ja KV-vahemälu
kasvavad loopide arvuga lineaarselt. Tavaline
spekulatiivdekodeerimine mustandab tokenite teljel;
2DSD lisab sügavuse telje: plokkmustand varaste loopide
lugemite pealt ja loopide täitmise kattumine, nii et
ahne väljund ja valimijaotus säilivad autorite väitel.
Sisse on ehitatud viimase loopi KV jagamine
lugemisliikluse vähendamiseks ja kerge
enesedestilleerimine kvaliteedi hoidmiseks seal, kus
vaja. Tulemus autorite mõõtmisel: geomeetriline
keskmine läbilaske kiirendus kuni 7,6 korda ahnel
dekodeerimisel ja 5,5 korda valimisel tavalise
autoregressiivse vastu, arvutusena suhe 1,38 korda
ahne kasuks; kasu püsib pika konteksti ja eri
riistvara peal autorite sõnul, KV salvestus väheneb.
Mudelite suurused, loopide arv, vastuvõetud pikkus ja
täpsuse arvud kokkuvõttes puuduvad.

**Teooria, valik:** 2DSD ja paki 431 looped edge on
sama valik kahelt poolt: looped mudeli arvutus
korrutatakse sügavusega ja võit tuleb sellest, milline
osa sellest korrutisest enne kinnitust ära tehakse.
Varase loopi lugem on mustandaja, mis ei maksa eraldi
mudelit, aga selle vastuvõtumäär otsustab, kas 7,6
korda on nimetaja aus või autoregressiivne alusjoon
ilma ühegi teise kiirenduseta, nagu pakk 431 näitas
13 korda ja 1,3 korda vahet nimetaja järgi. Eesti
nurk: käändevormi jätk on varase loopi lugemiseks
raskem kui inglise jätk, sest vorm otsustatakse
hilisemates kihtides; vastuvõtumäär keele kaupa on
mõõtmata. Register vajab iga looped kiirenduse kõrvale
telje välja: tokenid, sügavus või mõlemad, koos
loopide arvu, vastuvõetud pikkuse ja alusjoone
nimetajaga. Järjekorda 1430.

## 3. DemandKV: indeks GPU-l, valitud lehed hostimälust

| Väli | Sisu |
|---|---|
| Nimi | DemandKV: Learned Sparse Attention with Tiered KV Caching for LLM Serving, arXiv 2612.35756, 21.12.2026 |
| Autorid | Chao Fei ja Panos Kalnis |
| Tüüp | serveerimissüsteem, mitte mudel: õpitud hõre tähelepanu külmutatud kaaludel pluss nõudmisel leheküljestatud host-GPU KV vahemälu |
| Skaala | 27B kuni 109B hübriid-, MoE- ja tihedad mudelid, 4x H200 |
| Juurdepääs | paper; koodi ja litsentsi seis kajastuses nimetamata |
| Staatus | autorite mõõtmine, eesti keel nimetamata |

**Fakt:** täielik KV ajalugu jääb hosti DRAM-i ja GPU
HBM-is on ainult 68 baiti KV-pea kohta marsruutimise
indeksit tokeni kohta, 6,6–13,3 protsenti BF16 KV-st,
arvutusena 86,7–93,4 protsenti vähem GPU mälu indeksi
jaoks. Ruuter modelleerib tokeni tähendust suhtelisest
positsioonist eraldi, annab tundlikele kihtidele
suurema eelarve ja taastab valimata taustatokenid
jooksva väärtuse keskmisega, mudelit fine-tune'imata.
Järjestikused decode sammud kasutavad enamasti samu
aktiivseid tokeneid, seega väike HBM kuum vahemälu
teenindab enamiku lugemisi kohalikult ja GPU tuumad
laevad puuduvad lehed hostimälust arvutusega
paralleelselt; hosti prefiksid kasutatakse kohapeal
uuesti ilma hulgi HBM-i laadimata. Autorite mõõtmisel
vastab DemandKV täis-KV makro-keskmisele täpsusele
kõigil viiel benchmarkil, tõstab SLO-ga kooskõlas
olevate päringute mahtu kuni 1,81 korda ainult HBM-i
mootorite vastu ja annab 1,23–3,39 korda suurema
goodput'i SGLang-HiCache vastu ning 4,4–36,4 korda
vLLM-Offloadi vastu. Benchmarkide nimed, konteksti
pikkus ja täpsuse arvud kokkuvõttes puuduvad.

**Teooria, valik:** DemandKV on paki 432 PSA ja
paki 438 LastKV kolmas sugulane: PSA ennustab järgmise
kihi võtmed eelmisest, LastKV jagab ühe kihi KV
kõigile ja DemandKV valib tokenid õpitud ruuteriga.
Kolme valiku hind on eri kohas: ennustus maksab
täpsusega, jagamine tükipiiriga ja valik indeksi ning
taustakeskmisega. 68 baiti indeks on registri jaoks
hea nimetaja, sest see on valiku enda hind, aga
goodput'i vahemik 1,23–3,39 korda näitab, et kasu
sõltub koormusest rohkem kui meetodist. Eesti pikk
dokument, kus käändeviide osutab kaugele tagasi, on
koht, kus taustakeskmine võib viite kaotada; valiku
katvus keele kaupa on mõõtmata. Register vajab iga
KV-skoori kõrvale valiku välja: mis valitakse, indeksi
baitid tokeni kohta, valimata osa käsitlus ja
koormuse nimetaja. Järjekorda 1431.

## Kokkuvõte ja loendus

**Teooria:** valitud osa otsustab kolmes kohas:
tensorite valik 0,82 protsendist iga kirjutajani annab
sama keeldumise languse tegija mõõtmisel, aga võimekuse
hind on kolme mõõdupuuga ja sõltumatult mõõtmata;
sügavuse telg annab looped mudelile teise
spekulatsioonisuuna 7,6 korda ahnel ja 5,5 korda
valimisel, aga vastuvõtumäär ja mudelite suurused
puuduvad; indeksi valik 68 baiti tokeni kohta hoiab
täis-KV täpsuse autorite mõõtmisel, aga goodput'i
vahemik sõltub koormusest. Ühine küsimus on alati
sama: kui suur on valitud osa, mis juhtub valimata
osaga ja kes kohtunik on. Register vajab iga skoori
kõrvale valiku välja koos nimetajaga.

Loendusmeetod: katmata asjad selles pakis, igaüks üks
rida, seis 2026-12-27 12:27 EET. Katmata 3, uut
baasmudelit 0/3, kaalud või kood avalikud 1/3
(Ling tuletiste kaalud), arvulisi skoore 3/3,
sõltumatu skoor 0/3, eesti keel nimetatud 0/3,
järjekorda 1429-1432. Uudised: Dory 2.0, LLM-jp-4.2,
Ling-3.3-flash, Hy4.1 Flash, Neutrino-2, Sage-NCP ja
ETA-RL-27B juba kaetud, Grok 4.8 ikka ilmumata.

## Allikad

- Ling-3.3-flash 27.12 laine kataloog kolme ehituse
  kaartidega:
  https://www.wahloon.net/news/dec27-ling-33-flash-uncensored-wave
- 2DSD kokkuvõte arXiv 2612.35772 põhjal:
  https://syncai.news/article/2dsd-two-dimensional-speculative-decoding-for-looped-language-models-c6be61
- DemandKV arXiv 2612.35756:
  https://arxiv.org/abs/2612.35756v1
