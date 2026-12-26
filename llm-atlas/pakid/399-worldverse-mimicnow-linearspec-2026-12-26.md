# Pakk 399 — WorldVerse, MimicNow ja LinearSpec: mälu koht otsustab

Kuupäev: 2026-12-26 06:27 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, Kimi K3.2 Flash, HappyShrimp 2.0,
LLM-jp-4.2 ja vLLM 0.36.0 on juba kaetud (pakid 379, 385, 381,
369, 382), Grok 4.8 ikka ilmumata, beeta lubatud pärast jõule.
Kolm katmata 23.–25.12 teemat ühendab üks küsimus: kus mälu
asub. WorldVerse paneb positsiooni kaamera kohta, mitte kaadri
järjekorda. MimicNow otsib vead maailmamudeli mälust, mitte
füüsikasimulatsioonist. LinearSpec loeb sihtmudeli enda mälu,
mitte ei ehita mustandile teist.

## 1. WorldVerse: positsioon on koht, mitte järjekord

| Väli | Väärtus |
|---|---|
| Nimi | WorldVerse (Tencent Hunyuan ja CASIA, arXiv 2612.39578, 23.12.2026; kaalud 25.12) |
| Riik | Hiina |
| Tüüp | video-diffusion maailmamudel: üks pilt või vaated sisse, kaamerateekond ja uued vaated välja |
| Arhitektuur | Wan2.1-I2V-14B selgroog (40 blokki) pluss 20-blokine juhtimisharu, kokku umbes 17,28B parameetrit; kaadripõhised VAE latendid ja kahesuunaline ühine tähelepanu; RankRoPE asendab kaadriindeksi kaamera poosi järguga; punktipilve või 3DGS eelinfo Plücker kiirtega; WorldVerse-AR on 4-sammuline autoregressiivne voogversioon 8-vaateliste tükkidena |
| Juurdepääs | kood ja WorldVerse ning WorldVerse-AR kaalud Hugging Face'is ja ModelScope'is Apache 2.0 all (README väide); API-d ei ole |
| Äpid/kasutus | 3D maailma uurimine, mängu ja robotisimulatsiooni taust, 3DGS parandamine |
| Silt | Fakt (arXiv kokkuvõte ja kajastused; skoorid autorite mõõtmisel, sõltumatu kordus puudub) |

**Fakt:** tavaline videomudel nummerdab kaadrid järjekorras ja
unustab toa, kui kaamera tagasi pöörab. WorldVerse nummerdab
vaated kaamera asukoha järgi: lähedased kohad jäävad
tähelepanus lähedale ka siis, kui vahepeal on käidud mujal, ja
vaadete järjekorra segamine jätab tulemuse peaaegu samaks.
Autorite mõõtmisel WorldExam Scene Revisit skoor 94,88,
tagasituleku edu 1,000, PSNR 26,69 dB ehk +4,97 dB NeoVerse'i
vastu, SSIM 0,819 ja LPIPS 0,086. Orbia v1.1 edetabelis 720
juhtumi peal 77,41 punkti, teine kokku ja esimene avatud
mudelite seas, WorldCrafterist 2,17 punkti ees; juhtimise
joondus 91,71 ja sisu püsimine 87,88. Hõredate vaadete peal
DL3DV PSNR 18,52 (15 peidetud stseeni) ja Mip-NeRF 360
17,04. Pikk uurimine: 1203 kaadrit klassiruumi ja 720 kaadrit
Penangi stseenis. Kiirus on teine pool: WorldVerse-AR teeb
80 kaadrit 832x480 kaheksa H20 peal 35,3 sekundiga ja ühe
H20 peal 231,4 sekundiga, arvutusena 6,6 korda vahe ja ühe
kaardi peal umbes 2,9 sekundit kaadri kohta. Treeningus
nullitakse renderduse eelinfo 40 protsendil näidetest, et
mudel ei kopeeriks katkist rekonstruktsiooni pimesi.
Resolutsioon vaikimisi 832x480, kuni 720p (1280x720).

**Tõenäoline:** see on pakkide 57, 249, 282 ja 383 jätk.
HappyOyster ja HY-World lubasid maailma, WorldVerse näitab
mehhanismi, mis teeb tagasituleku võimalikuks: positsiooni
kodeering kannab ruumi, mitte aega. Register vajab iga
maailmamudeli kõrvale tagasituleku skoori ja kaadri hinna
sekundites ühe kaardi peal, muidu loeb demo lubaduseks.
Eesti keel nimetamata; eesti ruumi või tänava
tagasitulekukatse oleks sama protokolli haru, kus sisendiks
on üks pilt ja teekond pöörab algusesse tagasi.

## 2. MimicNow: vead otsitakse mälust, mitte simulatsioonist

| Väli | Väärtus |
|---|---|
| Nimi | MimicNow (UC Berkeley ja University of Chicago, arXiv 2612.39768, 23.12.2026) |
| Riik | USA |
| Tüüp | humanoidi liikumisjälgimise poliitika treeninguraamistik, mitte keelemudel: üks poliitika 29 vabadusastmega Unitree G1 robotile |
| Arhitektuur | õpitud maailmamudel kahes rollis: sõelub kogu liikumisraamatukogu üle 10 korda kiiremini kui füüsikasimulatsioon ja annab gradiendiga poliitikauuendused kujutletud trajektooridel; Thompson sampling ja kantud olekuga lähtestused sihivad korduvaid vigu; täpne peegeldusekvivalents; kokkupõrkegeomeetriast ehitatud usalduspiirkonna tõke karistab lähedasi möödumisi enne kontakti |
| Juurdepääs | kood Apache 2.0, 10 treenitud kontrollpunkti repos; BONES-SEED andmed eraldi litsentsiga, repos ei ole |
| Äpid/kasutus | humanoidi liikumise jälgimine, roboti juhtimine |
| Silt | Fakt (arXiv ja GitHub README; tulemused autorite mõõtmisel, kood ja kontrollpunktid avalikud) |

**Fakt:** kümme 15-minutilist jooksu ühe RTX 5090 peal,
900 sekundit protsessi algusest lõpliku kontrollpunktini
kompileerimine sees, ja iga jooks jälgis kõiki 129 514
BONES-SEED klippi simulatsioonis null veaga. Normaliseeritud
tasu 0,9535 pluss-miinus 0,0009 kümne seemne peal. GPU-tunnid
0,25 SuperMimici 19,6 vastu, arvutusena 78,4 korda vähem.
Sama 15 minuti eelarvega kuus baasjoont jätsid keskmiselt
läbi: SuperMimic 495,8, InstantTrack 196,6, BlinkMimic
141,0, XMimic 120,2, gradPO 27,8 ja BlinkMimic 2 18,0
klippi. Maailmamudel skannib terve andmestiku umbes 29
sekundiga; täielik hindamine füüsikas võtab umbes 5 minutit.
Klipp kukub läbi, kui vaagna kõrguse viga ületab 0,25 m või
kalle 0,8, enesekokkupõrked sees. Üks 15-minutiline poliitika
läks zero-shot päris Unitree G1 peale 50 Hz juures:
püsti tõusmine, pardikõnd, 360 kraadi salto maandumine,
tants, ristsamm, tenniselöök ja õues jooksusalto. Piirid on
ausad: raamatukogu täismaht on 142 220 klippi, paper kasutab
129 514 klipi alamhulka peegeldustega, arvutusena 12 706
klippi väljas; päris robotil näidati mitut liigutust, mitte
tervet raamatukogu; GPU mittedeterminism ja kellapõhine
ajakava tähendavad, et kordus võib veidi erineda.

**Tõenäoline:** see on pakkide 138, 368 ja 397 jätk teistpidi.
INTACT-Zero näitas videot ilma nimetajata; MimicNow annab
nimetaja, seemned, läbikukkumise reegli ja kontrollpunktid,
nii et väide on kontrollitav. Mehhanism on sama mis
keelemudelite juures: odav mälu sõelub, kallis kontroll
otsustab. Register vajab iga robotpoliitika kõrvale
raamatukogu nimetaja, läbikukkumise reegli ja selle, kas
päris riistvara nähti terve hulga või valitud liigutuste
peal. Eesti keel nimetamata.

## 3. LinearSpec: mustand loeb sihtmudeli mälu

| Väli | Väärtus |
|---|---|
| Nimi | LinearSpec (Meta AI ja New York University, arXiv 2612.02985, 02.12.2026; koodi kajastus 25.12) |
| Riik | USA |
| Tüüp | spekulatiivse dekodeerimise mustandmudel hübriidsetele nägemis-keelemudelitele, väljund ei muutu |
| Arhitektuur | neli kihti sihtmudeli ülemisest neljast (kolm Gated DeltaNet kihti ja viimane tähelepanukiht); jätkab sihtmudeli GDN olekuid ja loeb selle tähelepanukihi KV vahemälu; oma KV vahemälu ja oma prefill puuduvad; lisaks sisenemisprojektsioon, järjestikune GDN pea ja täpsed kontekstivaated |
| Juurdepääs | paper ja kood avalikud; kaalude litsents kokkuvõttes nimetamata |
| Äpid/kasutus | pika dokumendi ja subtiitritega video küsimused SGLangis, Qwen3.5-2B, 4B ja 9B peal |
| Silt | Fakt (arXiv kokkuvõte ja kajastused; kiirused autorite mõõtmisel ühel A100 80GB kaardil, partiisuurus 1, ahned dekodeerimised) |

**Fakt:** tavaline plokkmustand hoiab prompti kohta oma KV
vahemälu ja selle vastuvõtt langeb dokumendi kasvades:
DFlash vastuvõtupikkus kukub 8K pealt 128K peale 31
protsenti, LinearSpecil 18 protsenti. LinearSpec loeb mälu,
mis sihtmudelil juba on. Qwen3.5-4B peal lühikesel promptil
viik DFlashiga (kiirendus 3,81 versus 3,79), üksikul pildil
veidi taga (1,99 versus 2,00) ja DSparkist taga. Pikal
tekstil kasvab vahe: 8K peal +4,2, 32K peal +14,7 ja 128K
peal +28,7 protsenti dekodeerimiskiirust DFlashi vastu.
128K leheküljepiltide dokumentidel +17,1 protsenti DFlashi
ja +8,6 protsenti DSparki vastu, 95 protsendi vahemikud
nulli ei sisalda. Kauge sõltuvusega tokenitel on
vastuvõtupikkuse kasu +73,6 protsenti muude tokenite +5,5
vastu; kihi 31 KV lugemise piiramine viimasele 4096
positsioonile langetab vastuvõttu 15,5 protsenti ja GDN
olekute nullimine 7,6 protsenti. Oma vahemälu puudumine
annab KV basseini 72,0 protsenti rohkem tokeneid ja 29
samaaegset tekstipäringut baasjoonte 16–17 vastu,
arvutusena umbes 1,8 korda. Aus piir: dekodeerimise kasu ei
ole kogu aja kasu; 216 pika multimodaalse prompti peal oli
seinaaeg ainult 2,0 protsenti lühem kui DFlashil, sest
prefill jääb alles. Subtiitriteta pikal videol kasu väike ja
üks Video-MME tulemus ei ole statistiliselt oluline. Meetod
vajab hübriidset sihtmudelit, mille ülemiste kihtide seas on
täistähelepanu kiht; testitud ainult Qwen3.5 perekonnal.

**Tõenäoline:** see on pakkide 88, 150, 179 ja 332 jätk.
DSpark ja DFlash ehitasid mustandile oma mälu; LinearSpec
näitab, et hübriidmudeli fikseeritud olek on juba mälu, mida
mustand saab laenata. Register vajab iga spekulatiivse
dekodeerimise arvu kõrvale selle, kas mõõdeti dekodeerimist
või kogu aega, ja kas mustandil on oma vahemälu. Eesti keel
nimetamata; eesti pika dokumendi katse oleks sama protokolli
haru, kus kauge sõltuvus on käändevormi viide dokumendi
algusesse.

## Kokkuvõte

| Süsteem | Tegija | Riik | Aasta | Parameetrid/suurus | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|---|
| WorldVerse | Tencent Hunyuan, CASIA | Hiina | 2026 | umbes 17,28B, Wan2.1-I2V-14B selgroog | kood ja kaalud Apache 2.0 | 3D maailma uurimine kaamerateekonnaga |
| MimicNow | UC Berkeley, UChicago | USA | 2026 | 129 514 klippi, 15 min üks RTX 5090 | kood Apache 2.0, andmed eraldi litsents | humanoidi liikumisjälgimine |
| LinearSpec | Meta AI, NYU | USA | 2026 | 4 kihti, Qwen3.5-2B/4B/9B | paper ja kood avalikud | pika konteksti spekulatiivne dekodeerimine |

**Teooria:** kolm teemat liigutavad mälu õigesse kohta.
WorldVerse kodeerib koha järjekorra asemel ja maailm püsib
tagasitulekul. MimicNow laseb maailmamudelil vead üles
leida ja füüsikal ainult otsustada, nii et 15 minutit ühe
tarbijakaardiga katab terve raamatukogu. LinearSpec laenab
sihtmudeli olekut ja mustand ei vaja teist vahemälu.
Register vajab iga mudeli kõrvale mälu koha välja: järjekord
või koht, sõel või otsustaja, oma vahemälu või laenatud.
Loendus: katmata 3, uut baasmudelit 1/3, kaalud väljas 2/3,
avatud kood 3/3, sõltumatu skoor 0/3, eesti keel 0/3,
järjekorda 1286–1288. Uudised: Grok 4.8 ikka ilmumata,
beeta pärast jõule.

## Allikad

- WorldVerse paper: https://arxiv.org/abs/2612.39578v1
- WorldVerse ülevaade: https://aitamer.news/posts/worldverse-tencent-hunyuan-casia-video-diffusion-world-model-rankrope/
- WorldVerse arvud: https://emergent.sh/news/paper-reports-worldverse-scene-revisit-gain
- MimicNow paper: https://arxiv.org/abs/2612.39768v1
- MimicNow kood ja tulemused: https://github.com/wangyenjen/MimicNow
- MimicNow ülevaade: https://robotics.world/paper/mimicnow-full-coverage-large-scale-motion-tracking-in-minutes-via-world-2612.39768
- LinearSpec paper: https://arxiv.org/abs/2612.02985?context=cs
- LinearSpec arvud: https://www.alphaxiv.org/abs/2612.02985
- LinearSpec tabelid: https://picx.dev/p/C3x7gk
