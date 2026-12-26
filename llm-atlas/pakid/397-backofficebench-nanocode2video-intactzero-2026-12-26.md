# Pakk 397 — BackOfficeBench, nano-code2video ja INTACT-Zero: tõend, mis jääb alles

Kuupäev: 2026-12-26 04:57 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, Kimi K3.2 Flash ja Grok 4.8 nimevahetus
on juba kaetud (pakid 379, 385, 378), Grok 4.8 ikka ilmumata,
beeta lubatud pärast jõule. Kolm katmata 23.–25.12 teemat ei ole
uued baasmudelid, vaid kolm eri tõendivormi: mitmepäevane
mõõdupuu, koodina salvestatud film ja lõikamata robotvideo.

## 1. BackOfficeBench: päevade arv ei ole tehtud töö

| Väli | Väärtus |
|---|---|
| Nimi | BackOfficeBench v1.0.1 (LlamaIndex, väljas 14.12.2026, tabel uuendatud 25.12 Opus 5.6 ja Sonnet 5.6 ridadega) |
| Riik | nimetamata |
| Tüüp | agendi mõõdupuu, mitte mudel: 20 simuleeritud firmat, 71 tööpäeva, 979 hinnatud otsust, 5304 avatavat dokumenti |
| Arhitektuur | üks pidev sessioon firma kohta 3–6 päeva, tagasiside näidatud, olek alles jäetud (kept); päev läbib ainult siis, kui nõutud töö, valed muudatused ja puutumata kirjed kõik korras; veebiotsing väljas, võrk sees, pingutus xhigh (Carbon high) |
| Juurdepääs | andmestik Hugging Face'is kohandatud ainult hindamise litsentsiga, tulemuste JSON avalik, Hubi edetabeli ots tühi |
| Silt | Fakt (JSON-i sõltumatu ülelugemine 25.12; skoorid tegija jooksud) |

**Fakt:** tabelis on 25 rida, 500 sessiooni ja 1775 hinnatud
päeva, läbitud 358 ehk 20,2 protsenti. Tipp on Gemini 4 Neon
48/71 (67,6 protsenti, 5/20 firmat täielikult, 13,16 USD firma
kohta), aga mediaanrida läbib ainult 3 päeva ja 5 rida ei läbi
ühtegi. Arvutusena on mediaan 4,2 protsenti päevadest, seega
tipu ja mediaani vahe on rohkem kui kümnekordne samal mõõdupuul.
README muudatuslogi ütleb 22 mudelit, tabel ja JSON 25; JSON on
sisemiselt kooskõlas (25 x 20 = 500 sessiooni), seega loeb tabel.
Kõige informatiivsem lõige on eelmise päeva järgi: läbitud päeva
järel läbib järgmine 141/273 ehk 51,6 protsenti, läbikukkunud
järel 102/1002 ehk 10,2 protsenti, arvutusena 5,1 korda vahe.
See on kept-oleku hind, aga segatud mudeli kvaliteediga: tugevad
mudelid nii läbivad rohkem kui ka taastuvad rohkem. Reset-seadistus
oleks puhtam katse ja avalik tabel seda ei kasuta. Hind läbitud
päeva kohta pöörab järjestuse: Sol 6.2 umbes 1,12 USD, Astra 6.3
2,31, Opus 5.6 4,18, Neon 5,48 ja Fable 5.2 29,02 USD. Kogu
jooksude hind on umbes 3654 USD ja 21 700 agendiminutit.
11 firmat 20-st ei läbinud täielikult ükski rida ja 9 päeva
71-st ei läbinud keegi. Kest on osa skoorist: Claude Code kannab
13/25 rida, Codex 5, Antigravity CLI 4, Muse Code 2, Grok Build 1.

**Tõenäoline:** see on pakkide 68, 106 ja 386 jätk. Ühe ülesande
mõõdupuu ei näe vea kandumist; siin on kandumine ise mõõdetud
arvuna, aga ilma reset-haruta ei saa seda mudeli taastumisvõimest
eraldada. Eesti keel nimetamata; bürootöö eesti dokumentide ja
käändevormidega oleks sama protokolli loomulik haru, kus kirje
vale muutmine ja puutumata jätmine on eraldi kontrollid.

## 2. nano-code2video: film, mis on projektifail

| Väli | Väärtus |
|---|---|
| Nimi | nano-code2video v0.1.0 ja nano-skill (NVIDIA NVlabs, Yukang Cheni tiim, repo lisandus 24.12.2026) |
| Riik | USA (NVIDIA) |
| Tüüp | agendikest ja skill, mitte videomudel: agendid kirjutavad Blenderi stseeni koodina, Cycles renderdab |
| Arhitektuur | üks skill ühele agendile (kuus pinu: Python 2D, moderngl/GLSL, Blender bpy, Three.js/Canvas, C++17 ffmpegiga, protseduurne heli) ja mitme agendi kest Slurm klastris, agendid võrdlevad kaadreid pimedalt; vaja Blender 4.5 LTS, ffmpeg, bubblewrap, tasulised Codex/Claude Code sisselogimised |
| Juurdepääs | Apache 2.0 NVlabs/nanolize repos; väljund on muudetav Blenderi stseen koos Pythoniga |
| Silt | Fakt (tegija README ja tulemuste dokument; kvaliteediväited tegija enda) |

**Fakt:** vitriin on 40 sekundi rallifilm, mis teeb uuesti
OpenAI GPT-Ada demo avaliku GPT-6.3 Astraga: 515 agendisessiooni,
6281 miljonit tokenit, 4518,60 USD mudelikulu ajalooliste hindadega
ilma GPU kuluta ja 731,30 eraldatud GPU-tundi. Arvutusena on see
112,97 USD mudelikulu sekundi kohta, 18,3 GPU-tundi sekundi kohta
ja 12,2 miljonit tokenit sessiooni kohta. Apollo 11 täistootmine
oli 14 271 sessiooni ja 14 660,39 USD ehk arvutusena 1,03 USD
sessiooni kohta, ralli 8,77 USD sessiooni kohta. Piirangute leht
on aus: 17 mõõdetud jooksust 15 läks käsust filmini ilma inimese
sekkumiseta, üks kukkus läbi ja üks vajas operaatorit. 10 sekundi
ühekäigu stseen 960 x 540 juures võttis 150–213 miljonit sisend-
tokenit, umbes 98 protsenti vahemälust, 4–17 USD ja 96–171 minutit.
nano-skill pöörab Nanolize järjekorra: kood kirjutatakse algusest
peale napilt, mitte ei kärbita pärast. 23 kõrvuti võrdluses
vähenes kood 51,4 protsenti, sessiooni tokenid 68,7 protsenti ja
hind 53,2 protsenti tegija mõõtmisel; identsed kordused erinevad
rohkem kui konfiguratsioonid, seega pildikvaliteedi säilimine on
tõendamata. Eesti keel nimetamata.

**Tõenäoline:** see on pakkide 367, 383 ja 396 jätk teistpidi.
Videomudel annab pikslid, mida ei saa parandada; koodistseen annab
faili, mida saab ümber valgustada ja uuesti renderdada, aga hind
on agenditöö, mitte inferents. Register vajab iga videotehnoloogia
kõrvale väljundi liiki (piksel versus projektifail) ja hinna
jaotust mudeli, GPU ja sessioonide vahel.

## 3. INTACT-Zero: 18M poliitika lõikamata videoga

| Väli | Väärtus |
|---|---|
| Nimi | INTACT-Zero (RoboParty Lab, Junhan Sun, Zhejiang University, avaldatud 23.12.2026) |
| Riik | Hiina |
| Tüüp | roboti manipuleerimispoliitika JEPA maailmamudeli liinilt, mitte keelemudel |
| Arhitektuur | umbes 18M parameetrit, nullist treenitud ainult simulatsioonis 500–1000 trajektoori ülesande kohta, zero-shot sim-to-real ilma päris maailma peenhäälestuseta; inferents umbes 5 ms tarbija RTX 5060 peal tegija väitel |
| Juurdepääs | demoleht ja üle 60 minuti lõikamata reaalaja videot Apache 2.0 all; kaalud, treeningkood ja eraldi tehniline raport avaldamata |
| Silt | Fakt (projektileht ja repo seis 24.12; edukuse määrad avaldamata) |

**Fakt:** tõend on video pikkus, mitte tabel. Ülesannete kaupa on
19:37 JEPA täheklotside ladumine, 20:11 kahe käe Rubiku kuubiku
pöörded, 11:50 markeri sisestamine ja 3:37 AirPodsi karbi
sisestamine, pluss üks 6:42 lõikamata võte, kus üks koos treenitud
poliitika teeb kolm ülesannet järjest ilma kontrollerit
nullimata. Arvutusena tähendab 5 ms samm 200 Hz ülempiiri, aga
tegelik juhtimissagedus ja katsete arv on avaldamata, seega
edukuse määra ei saa videost arvutada. Sugupuu on avalik: INTACT
paper juulis 2026 (arXiv 2607.26056) eemaldab otsingupõhise
planeerimise maksu ja kaaslane SADL tõstis kokkuvarisemise
vastu töötades keskmise otseedukuse 28,2 pealt 95,6 protsendile
autorite mõõtmisel. Avaldamise eel käis 13.12 avalik väide JEPA
lahendamisest ja LeCuni vastus; kümme päeva hiljem tuli demo.
Kaalude ja koodita on see näitus, mitte taastoodetav release.
Eesti keel nimetamata ja keelekihti ei ole.

**Tõenäoline:** see on pakkide 138, 368 ja 378 jätk. Suured
vision-language-action selgrood maksavad teleoperatsiooni ja
parameetritega; siin maksab väike poliitika simulatsiooni ja
lõikamata tõendiga. Register vajab iga robotmudeli kõrvale
treeningandme liiki (päris, simuleeritud, segatud), katsete arvu
nimetajana ja selle, kas tõend on tabel, lõigatud klipp või
lõikamata võte.

## Kokkuvõte

| Süsteem | Tegija | Riik | Aasta | Parameetrid/suurus | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|---|
| BackOfficeBench v1.0.1 | LlamaIndex | nimetamata | 2026 | 20 firmat, 71 päeva, 25 rida | hindamise litsents, JSON avalik | mitmepäevane bürootöö mõõdupuu |
| nano-code2video v0.1.0 | NVIDIA NVlabs | USA | 2026 | 515 sessiooni, 6281M tokenit rallil | Apache 2.0, Slurm + Blender | muudetav 3D film koodist |
| INTACT-Zero | RoboParty Lab | Hiina | 2026 | umbes 18M, 500–1000 sim-trajektoori | demo Apache 2.0, kaalud kinni | kahe käe roboti manipuleerimine |

**Teooria:** kolm teemat küsivad sama asja eri nurga alt: mis
jääb pärast demo alles. Mõõdupuu jätab JSON-i, mille saab üle
lugeda ja kus README viga (22 versus 25) tuleb välja ainult
loendades. Koodifilm jätab projektifaili, mida saab muuta, aga
hinna jaotus näitab, et muudetavus maksab sessioone. Robotdemo
jätab lõikamata video, mis näitab järjepidevust, aga ilma
nimetajata ei anna edukuse määra. Register vajab iga release'i
kõrvale tõendi liigi ja selle, kas kolmas osapool saab arvu
taastoota, faili muuta või ainult vaadata. Loendus: katmata 3,
uut baasmudelit 0/3, avatud kood või andmed 2/3, kaalud väljas
0/3, sõltumatu ülelugemine 1/3, eesti keel 0/3, järjekorda
1280–1282. Uudised: Grok 4.8 ikka ilmumata, beeta pärast jõule.

## Allikad

- BackOfficeBench ülelugemine: https://dev.to/ward_ed_6b5e6aa8ded94a987/backofficebench-on-hugging-face-68-tops-25-rows-a-day-after-a-failure-passes-102-of-the-time-49jo
- BackOfficeBench ülevaade 25.12: https://jls42.org/en/news/ia-actualites-25-dec-2026
- nano-code2video ülevaade: https://the-decoder.com/nvidias-open-source-nano-code2video-agent-turns-code-into-editable-3d-scenes/
- nano-code2video arvud: https://chipdispatch.com/articles/515-agents-4-518-60-nvidia-recreates-openai-s-gpt-ada-rally-film
- nano-code2video piirangud: https://siliconnoon.com/nvidia-open-sources-nano-code2video-3d-scenes-written-as-code/
- INTACT-Zero ülevaade: https://readtheupside.com/stories/intact-zero-sim-to-real
- INTACT-Zero analüüs: https://www.findgoodai.com/intact-zero-18m-sim-to-real-policy/
- INTACT-Zero puudused: https://0xzx.com/en/post/pst_9758ce06b4684b71
