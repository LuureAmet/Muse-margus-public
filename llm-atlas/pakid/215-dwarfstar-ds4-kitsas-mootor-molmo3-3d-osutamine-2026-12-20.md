# Pakk 215 — DwarfStar (ds4) kitsas mootor ja Molmo 3 3D-osutamine

Kuupäev: 2026-12-20 12:27 EET. Uudiste kontroll: 19.–20.12 lipulaevad
(Gemini Helium, Muse Glimmer 1.5, INTELLECT-4, Cascade-3, Skydive,
Seedance 2.6) on juba pakkides 140–214. Katmata jäid kaks asja:
antirez'i ds4 mootor, mis 20.12 GitHub Trendingus üheksandal kohal oli,
ja Ai2 Molmo 3, mille fine-tuning kood tuli 17.12. Mõlemad on sama
mustri kaks poolt: võimekus kolib kaalude ümber — mootorisse ja
osutamispeasse.

## 1. DwarfStar (ds4): mootor, mis keeldub üldine olemast

| Väli | Väärtus |
|---|---|
| Nimi | DwarfStar, repo `antirez/ds4` |
| Autor | Salvatore Sanfilippo (antirez, Redis looja), Itaalia |
| Release | repo loodud 06.05.2026, MIT litsents, beeta |
| Seis 20.12.2026 | 24 937 tähte, 2454 fork'i, 1192 commit'i, 0 release'i |
| Tüübid | inferentsimootor C keeles, CLI + agent + HTTP server |
| Backend'id | Metal (põhi), CUDA (DGX Spark, mitu kaarti, Ada/L40S), ROCm (Strix Halo) |
| Mudelid | 10 nimetatud (loendus allpool), ainult projekti enda GGUF failid |
| Riistvara | 64 GB Mac (Qwen Flash Next), 96 GB+ (DeepSeek, GLM), SSD streaming väiksemale |
| Silt | Fakt (README ja repo metaandmed, loetud 20.12) |

**Fakt:** toetatud mudelite loendus README järgi: DeepSeek V4 Flash
(koos eksperimentaalse vision checkpointiga), V4.1 Flash, Mistral 5
Nano, Mistral 5 Flash, GLM 5.2, GLM 5.3, GLM 5.3 Flash, DeepSeek V4
PRO, Qwen3.8 Flash Next, Qwen4-35B-A3B — kokku 10 nimetatud mudelit
neljast laborist (DeepSeek, Mistral, Zhipu, Alibaba). Toetus on autori
sõnul tahtlikult oportunistlik: mudel võidakse eemaldada, kui parem
asendus tuleb. Üldine GGUF runner see ei ole; suvaline kogukonna
kvant ei tööta, fail peab olema projekti enda toodetud.

**Fakt:** arengukiirus arvutusena: 06.05 kuni 20.12 on 228 päeva,
1192 commit'i teeb keskmiselt 5,2 commit'i päevas ühe autori repo
kohta. README ütleb otse, et kood on tehtud tugeva AI
koodiagentide abiga, inimene juhib ideid, testimist ja silumist, ja
kes sellega rahul ei ole, sellele projekt ei sobi. GGML-i ei lingita,
aga kvantformaadid ja osa kerneleid on kohandatud llama.cpp pealt MIT
all, autoriõiguse teade hoitakse LICENSE failis.

**Fakt:** mälumudel on kolmeastmeline. Qwen3.8 Flash Next Q2 fail on
137,10 GiB, millest 95,37 GiB on BF16 n-gram tabel, mida loetakse
otse SSD-lt ega laadita RAM-i — arvutusena 69,6 protsenti failist
elab kettal. Qwen4-35B-A3B Q4 GGUF on 62 GiB, n-gram tabel 38 GiB
ehk arvutusena 61,3 protsenti. Engram tabelid jäävad igas režiimis
kettale. See on sama suund mis pakkides 179 (chonk.cpp
eksperdivahemälu), 208 (3FS KV kettale) ja 209 (Engram SSD-l):
mudeli suurim osa ei pea enam RAM-is elama, piisab kiire SSD.

**Fakt:** kiirus tootja mõõtmisel, Qwen4-35B-A3B Q4, 8192 tokenit
itaalia romaani sisse ja 96 tokenit välja, greedy, soe kettavahemälu:
M5 Max genereerib 69,2 tok/s, MTP spekulatsiooniga 79,3 ehk
arvutusena +14,6 protsenti; DGX Spark 35,7 → 40,5; Gorgon Halo
25,5 → 30,1. Redis C koodi 1024 tokenil on MTP kasu suurem: Mac
71 → 105 tok/s arvutusena +47,9 protsenti. Spekulatsiooni kasu
sõltub tekstist, mitte ainult mudelist. Kaheksa L40S kaardi Flash
seadistus jõudis autori sõnul umbes 126 tok/s koondkiiruseni 16
sessiooniga; kaks 128 GB Maci RDMA kaudu jooksutavad 4-bit DeepSeek
Flashi tensor paralleelsusega.

**Fakt:** server räägib OpenAI ja Anthropic stiilis API-sid, KV
vahemälu salvestatakse kettale sessiooni kaupa (`~/.ds4/kvcache`),
nii et vestluse jätkamine ei ehita prompti uuesti. Agendi vestluslogi
jääb kettale tekstina ka pärast konteksti kokkusurumist. Suunamisvektorid
(dir-steering) töötavad ilma KV vahemälu uuesti ehitamata, sealhulgas
V4.1 Flash 1214 vektor otse vastuste jaoks.

**Teooria:** ds4 on llama.cpp vastandstrateegia: üldise runneri asemel
kitsas mootor vähestele mudelitele, kus iga mudeli eripära (kompressitud
KV, n-gram tabel, MTP pea, suunamisvektor) saab oma tee. Hind on
ühilduvus: projekti GGUF ei tööta mujal ja kogukonna GGUF ei tööta
siin, sama piirangumuster mis InVRAM .g8d formaadil pakis 205, aga
siin MIT litsentsiga ja avatud koodiga. Register vajab mootori kaardile
välju: toetatud mudelite arv ja loenduskuupäev, faili ühilduvus
(oma formaat / üldine), kettale jääva osa protsent, KV salvestus
kettale jah/ei, autori arv ja AI abi avaldus.

## 2. Molmo 3: osutamine oma peaga, mitte tekstina

| Väli | Väärtus |
|---|---|
| Nimi | Molmo 3 4B ja 8B |
| Firma / riik | Ai2 (Allen Institute for AI), USA, NSF toetus |
| Release | kaalud 03.12.2026, fine-tuning kood 17.12.2026 |
| Tüüp | vision-language, 3D grounding ja ruumiline mõtlemine |
| Arhitektuur | Qwen3 baas (4B: Qwen3-4B-Instruct-2507, 8B: Qwen3-8B) + SigLIP 2 vision encoder + osutamis- ja segmenteerimispead |
| Parameetrid | 4B ja 8B, GPU soovitus vähemalt 16 GB / 24 GB |
| Treening | 22,32M unikaalset näidet kahes etapis, 11 uut andmestikku, 11 uut benchmarki |
| Juurdepääs | kaalud Apache 2.0 HF-il, kood avatud, andmed lubatud 2027 alguses |
| Keel | kaardil English; eesti keel nimetamata |
| Silt | Fakt (Ai2 blogi ja HF kaart, loetud 20.12) |

**Fakt:** Molmo 3 ei kirjuta koordinaate tekstina. Osutamispea valib
pildi asukohti eritokenitega, segmenteerimispea joonistab maski ilma
eraldi segmenteerimismudelita, ja mudel hindab ka tõenäosust, et
küsitud asi pildil üldse on — läve saab kasutaja seada. Väljundid:
punktid, maskid, sügavus ja pinna normaal punktis, 3D kastid,
liikumissuunad sammude kaupa (DoPoints). Sügavuskaardi saab sisendina
anda. Kaart ütleb otse, mida mudel ei tee: kood, tööriistad, arvuti
kasutamine ja roboti tegevuse ennustamine on ulatusest väljas.

**Fakt:** numbrid on tootja mõõtmised oma 11 uuel benchmarkil, aga
võrdlus on kinniste lipulaevade vastu. Depth-Eval 8B skoor 83,0
Gemini 4 Argon 62,0 vastu, vahe arvutusena +21,0 punkti. 3D
mitmevaate osutamine 66,6 GPT-6 Astra 12,3 vastu arvutusena 5,4x.
Normal-Eval 74,7 spetsialisti Metric3D v2 72,4 ja Astra 56,7 ees;
täisbenchmarkil kasvab edu, sest Molmo keeldub 88,2 protsenti
vastamatutest punktidest (taevas jms), tihe spetsialist keelduda ei
saa. 2D osutamises jääb alla: PixMoPoints-Eval2 86,8 Argon 89,0
vastu, segmenteerimine 68,7 mIoU Argon 69,5 ja SAM 3 53,5 kõrval,
aga SACo/Gold peal SAM 3 92,2 Molmo 84,0 vastu. Väike avatud mudel
võidab kinniseid geomeetrias ja kaotab üldises osutamises — spetsialiseerumine
töötab seal, kus treeningandmed on.

**Fakt:** andmete ehitamine on pool release'ist. 11 uut andmestikku
30+ allikast (RGB-D, LiDAR, SLAM, stereo, robootika, simulatsioon),
punktide kaupa kontroll geomeetriaga; vastuvõetud pinna normaalide
mediaanviga 0,79 kraadi laserskaneeringu vastu. DoPoints: 24 000
objekti renderdust, 75 000 punkti arvutusena 3,1 punkti renderduse
kohta, 552 annotaatorit, pluss 23 000 ülesande kaadrit 66 000
punktiga; inimese punktid ja suunad võidavad VLM genereerituid,
eriti liikumissuunas. 2D-to-3D augmentatsioon: selle eemaldamine
langetab 3D tuvastuse 67,7 pealt 48,0 F1 peale ehk arvutusena
-19,7 punkti ühes ülesande fine-tune katses.

**Fakt:** avatuse väide ja seis lahknevad kuupäevade kaupa. Blogi
03.12 ütleb kaalud, andmed ja kood koos; uuendus 17.12 ütleb, et
fine-tuning kood tuli nüüd ja täisandmed tulevad 2027 alguses. Kaart
ütleb andmete kohta tulevikuvormis "we will release" ja kogukonnas on
ainult kaks mudelirepot. Litsents kaaludel Apache 2.0, aga kaart
lisab: treenitud kolmanda osapoole andmestikel, mis on ainult
akadeemiliseks ja mitteäriliseks uurimistööks, ja kasutus Ai2
vastutustundliku kasutuse juhiste järgi. Kaalude litsents puhas,
andmete piirang jääb — sama kolmekihiline muster mis Awaken-HI
pakis 207, aga siin on piirang kaardil ausalt kirjas.

**Teooria:** osutamispea on adapteri sugulane: võimekus, mis ei ela
keelemudeli tekstis, vaid oma peas ja eritokenites, nagu otsustuspea
pakis 204 ja kaitsekiht pakis 129. Register vajab väljundipeade
välja: tekst / osutamine / segmenteerimine / otsus / tegevus, ja
keeldumise välja ka geomeetrias (vastamatu punkt on sama klass mis
vastamatu küsimus). Andmete lubaduse kuupäev kuulub kaardile eraldi
kaalude kuupäevast, nagu kaalulubaduste audit pakis 51.

## Eesti nurk

**Fakt:** Molmo 3 kaart nimetab keeleks ainult inglise keele; eesti
keelne osutamiskäsk ("näita ukselinki") on mõõtmata. ds4 mudelite
eesti keel on nimetamata, aga kohalik jooks 96–128 GB masinal teeb
eesti mõõtmise võimalikuks ilma API ja andmete välja saatmiseta,
sealhulgas DeepSeek V4.1 Flash 1214, mille eesti number pakis 59
puudus. Eesti ruumiandmed (maaameti ortofotod, siseruumid) sobiksid
Molmo 3 katseks: punkt, sügavus ja mask eesti käsklusega.

## Allikad

- https://github.com/antirez/ds4
- https://modelpick.dev/news/archive/2026-12/
- https://allenai.org/blog/molmo3
- https://huggingface.co/allenai/Molmo3-8B
- https://local-ai.net/news/ai2-molmo-3-open-vlm/
