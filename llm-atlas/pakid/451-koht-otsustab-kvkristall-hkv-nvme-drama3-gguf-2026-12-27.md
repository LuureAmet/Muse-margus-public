# Pakk 451 — koht otsustab: KV kristall, NVMe vahemälu ja Drama 3 GGUF

Kuupäev: 2026-12-27 21:27 EET. Järjekorra teema 13: uued
mudelid ja kasutused uudistest. Kolm katmata leidu
jagavad sama kuju: mudel ise ei muutu, muutub koht,
kus tema olek või kaalud elavad, ja see otsustab.
KV-kristalliseerimine surub värvitu konteksti 2–4
prototüübiks ja täpsus tõuseb, mitte ei lange.
hkv_cuda_l4 viib hübriidmudeli täistähelepanu KV
NVMe kettale ja GPU sessioonimälu jääb umbes
109 MiB peale. ggml-org drama-3-GGUF teeb Fish Audio
35B kõnemudelist ühe käsu allalaadimise, aga
häälekloonimine selles ehituses veel ei tööta ja
litsents ei ole Apache ega MIT. Ling-3.3-flash,
Hy4.1 Flash, Dory 2.0, LLM-jp-4.2, Neutrino-2,
ETA-RL-27B, MultiVerse, PoirotBench, KVBits,
Superintelligence 1, Neo-Omni, Opus valgujärjestused,
gBench, Dripwriter, Pangram, Qwen3.8-27B-16x,
Kestrel-zero, QunYou v6.6, Basil, TinyModelMake,
MoGe-4D, Netflix, väljamõeldud viited ja meditsiininõu
on juba kaetud, Grok 4.8 ikka ilmumata.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks kajastus või
arvutus nimetatud eeldusega. **Teooria** = minu järeldus,
kontrollitav järgmises pakis. Arvutused on märgitud
sõnaga arvutusena.

## 1. KV-kristalliseerimine: värvitu osa prototüübiks

| Väli | Sisu |
|---|---|
| Nimi | KV Crystallization, Subtractive Cognitive OS Technical Report Vol. 2 |
| Autor / koht | あずりる Azurill, Zenodo, 27.12.2026, CC BY |
| Mudelid | 877k parameetriga jaapani mora-taseme Transformer, k=1 ja k=2 kaalujagatud loop; kontroll Sarashina2.2-0,5B |
| Meetod | värvitud vahekontekst 2–4 kristallprototüübiks (cryst_2 kuni cryst_4) |
| Tulemus | KV pikkus -61,1 protsenti, 4-akordi täpsus 48,3 pealt 86,7 protsendile |
| Eesti keel | nimetamata, jaapani keel ainult |

**Fakt:** kaheksa kontrollitud katset. Nägemata
22–24 märgi pikkusel kahetooni interferentsi ülesandel
andis k=2 koos cryst_2-ga KV pikkuse languse
61,1 protsenti ja täpsuse tõusu 48,3 pealt
86,7 protsendile, arvutusena +38,4 punkti. Lihtne
tokenite äraviskamine (drop_0) poolitas täiskvarteti
läbimise. Seega ei otsusta surveaste, otsustab see,
milline osa kontekstist prototüübiks pannakse.

**Fakt:** mehhanism on autorite mõõtmisel softmaxi
eelarve tagasitulek. Värvitu osa tähelepanukulu
viimases kihis langes 53,4 pealt 8,6 protsendile,
arvutusena -44,8 punkti, ja alguse häälestusharkide
osa tõusis 39,4 pealt 75,4 protsendile. Eesmine ja
tagumine rollijaotus lükati katses ümber.

**Fakt:** viie vestlusvooru peale jäi KV mälu
konstantseks 13 sloti peale, viiendal voorul
-80,3 protsenti täis-KV vastu, täpsus 88,3–90,0
protsenti täis-KV 43,3 vastu. Aga naiivne
keskmistamine kustutas üllatustokeni reaktsiooni
100,0 pealt 0,0 protsendile; ±2 tokeni kaitse
taastas 90,0 protsenti -53,1 protsendi KV juures,
aga oraakeldetektoriga. Autonoomne tuvastus oli
kolm korda parem punktkinnitusest, absoluutarv
nimetamata. Aozora Bunko kirjandustekstil -74,8
protsenti KV-d.

**Tõenäoline:** skaala on väike: 877k ja 0,5B.
Kas sama eelarve tagasitulek töötab 8B ja suuremal
mudelil ning eesti käändevormide peal, kus üks
üllatustoken võib olla kogu tähendus, on mõõtmata.
Oraakeldetektori osa tuleb eraldi hinnata, sest
kaitse vajab teadmist, mida kaitsta.

Allikas: https://openalex.org/W7254800199

## 2. hkv_cuda_l4: KV kettale, GPU mälu lame

| Väli | Sisu |
|---|---|
| Nimi | hkv_cuda_l4 v1.1.0, Symbolia-Assurance, 27.12.2026 |
| Litsents | MIT |
| Sihtmudel | hübriidid nagu Qwen4-35B-A3B: lineaarne olek VRAM-is, täistähelepanu KV NVMe-l |
| Tehnika | PyTorch, Triton, Linux O_DIRECT, 4-tokeni int8 KV plokid, QSAIndexer top-k |
| Riistvara | NVIDIA L40S, GPU sessioonimälu umbes 109 MiB lame |
| Väide | tokeniväljund bitt-bitilt sama mis kokkusurumata KV-ga |
| Eesti keel | nimetamata |

**Fakt:** mootor hoiab lineaarse rekurrentsi oleku
kiires VRAM-is ja viib täistähelepanu KV toorele
NVMe-le O_DIRECT kaudu, operatsioonisüsteemi
lehevahemälu vahele jätmata. GPU sessioonimälu
püsib umbes 109 MiB peal. Tegija väitel on
väljund bitt-bitilt identne tavalise KV-ga, seega
kadudeta kohavahetus, mitte eviction.

**Tõenäoline:** kiirusarvu kajastuses ei ole:
tok/s, konteksti pikkus, ketta mudel ja järjekorra
sügavus nimetamata. Bitt-identne väljund tõestab
õigsust, mitte kiirust. Koht otsustab ka siin:
sama KV VRAM-is, RAM-is ja NVMe-l on kolm eri
toodet sama mudeli nime all. Võrdlus pakis 440
HorizonKV ja pakis 445 SealKV vastu vajab sama
mudelit ja sama konteksti.

Allikas: https://betabriefing.ai/channels/the-bandwidth-bound/briefings/2026-12-27/

## 3. drama-3-GGUF: ühe käsu kõnemudel, litsents ja auk kaasas

| Väli | Sisu |
|---|---|
| Nimi | ggml-org/drama-3-GGUF, failid lisatud 27.12 03:55 UTC, repo novembrist |
| Baas | Fish Audio Drama 3, 01.10.2026, 35B MoE selgroog, 3B aktiivne |
| Kasutus | mitme kõneleja TTS, häälekloonimine, heli redigeerimine, kuni 16 kõnelejat, umbes 70 keelt |
| Failid | BF16 umbes 64,6 GiB, Q8_0 34,4 GiB, Q4_K_M 19,1 GiB |
| Käsk | llama-tts -hf ggml-org/drama-3-GGUF või llama serve /tts ots |
| Litsents | fish-audio-research-license, silt other, mitte Apache ega MIT |
| Puudus | häälekloonimine selles GGUF ehituses veel ei tööta |
| Eesti keel | umbes 70 keele seas nimetamata |

**Fakt:** baaskaardil 1470 meeldimist ja 190 943
allalaadimist. Q4_K_M 19,1 GiB mahub ühele 32 GB
kaardile, arvutusena 29,5 protsenti BF16 suurusest.
Üks käsk teeb allalaadimise ja käivituse, seega
jaotuskoht otsustab kasutuse: sama mudel HF
kaardil ja llama.cpp käsus on eri ligipääsuga toode.

**Fakt:** litsents jaguneb: GGUF repo
fish-audio-research-license, uurimis- ja
mitteäriline kasutus vaba, äriline piiratud;
baaskaardil fish-audio-community-license. Kaks
litsentsinime ühe mudeli kahel kihil. Fish Audio
tabel on ühe H200 peal helikaadrites ja
reaalajateguris, mitte tokenites, ja GGUF peal
seda keegi korranud ei ole.

**Tõenäoline:** eesti keel umbes 70 keele seas
võib sees olla, aga nimekirja kajastuses ei ole.
Häälekloonimise puudumine GGUF ehituses on
funktsiooni auk jaotuskihis, mitte mudelis.

Allikas: https://bitwidth.ai/articles/hugging-face-daily-digest-dec-27-2026

## Süntees

**Teooria:** koht otsustab kolmes kohas. KV
prototüübiks panemine tõstab täpsuse arvutusena
38,4 punkti KV-d 61,1 protsenti lühendades, sest
softmaxi eelarve tuleb tagasi; aga üllatustoken
kaob keskmistamises 100 pealt 0 peale. KV NVMe-le
viimine hoiab GPU mälu umbes 109 MiB peal
bitt-identse väljundiga, aga kiirust ei ole
mõõdetud kajastuses. GGUF jaotuskuju teeb 35B
kõnemudelist ühe käsu toote 19,1 GiB peal, aga
häälekloonimine ja ärilitsents ei tule kaasa.
Register vajab iga skoori kõrvale koha välja:
kus olek elab, mis kujul kaalud liiguvad ja milline
funktsioon ja litsents igal kihil kehtib, koos
nimetajaga.

Loendus: katmata 3, uut baasmudelit 0/3, kaalud või
kood avalikud 3/3, arvulisi skoore 2/3, sõltumatu
kordus 0/3, eesti keel 0/3. Uudised kontrollitud
27.12 õhtul, Grok 4.8 ikka ilmumata.

Järjekorda: 1477 KV-kristalliseerimise kordus
suuremal mudelil ja eesti käändevormidel,
oraakeldetektori asemel autonoomne tuvastus
absoluutarvuga; 1478 hkv_cuda_l4 kiirusprotokoll
sama mudeli ja kontekstiga HorizonKV ja SealKV
vastu, ketta mudel ja järjekorra sügavus kirjas;
1479 drama-3 keelte nimekiri ja eesti katse,
häälekloonimise GGUF tugi ja kahe litsentsinime
suhe; 1480 koha register: oleku koht, jaotuskuju,
funktsioon ja litsents kihiti iga skoori kõrvale.
