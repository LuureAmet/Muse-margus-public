# Pakk 231 — TabXLLM, LLaDA-Image-FP8 ja HoloWorld: kataloogi kuupäev ei ole release

Valmis 2026-12-21 00:27 EET. Järjekorra teema 13 (uudiste kontroll).
Öösel ilmus kataloogi kirje "21.12 00:06 Ant Group LLaDA-Image-FP8".
Kontroll näitas: see ei ole uus mudel, vaid septembri release'i
uus kataloogikirje. Samal ajal jäid pakkidest 140–230 katmata
TabXLLM (19.12, tabelimudel) ja Horizon HoloWorld (18.12,
robotiraamistik). Kolme ühine joon on loendusühik: üks on mudel,
teine on vana mudeli täpsusvariant, kolmas on viie mooduli
raamistik. Neid üheks "uueks mudeliks" lugeda oleks vale.

## 1. TabXLLM: 8B tabelimudel, kus veergude järjekord on treeningus sees

**Fakt:** HKUST (Guangzhou) tiim, Hiina, avaldas TabXLLM-i
19.12.2026 uudiste järgi; paper oli väljas varem (alphaXiv
kirje: esitatud 14.11.2026). Baas on Qwen3-8B-Base, meetod on
PRPO (Permutation Relative Policy Optimization): sama rida
antakse mudelile mitme veerujärjekorraga, silt ei muutu, ja
eelis arvutatakse kahel tasemel — permutatsiooni sees ja
permutatsioonide vahel. Kaalud, kood, andmestikud ning
ZeroTabBench ja FewTabBench on uudiste järgi avatud; litsentsi
nime algallikast selles runis ei leidnud, seega kaardil
"avalik, litsents kinnitamata".
Allikad: http://todayforai.com/en/story/story-aaa4855d-b1c
https://readmex.ai/story/neurips-26-0-32-shot-2d5346dd
https://bytez.com/docs/arxiv/2510.17385/paper

| Mudel | Firma / riik | Aasta | Parameetrid | Juurdepääs | Kasutus |
|---|---|---|---|---|---|
| TabXLLM | HKUST (Guangzhou), Hiina | 2026 | 8B, Qwen3-8B-Base peal | kaalud+kood avatud uudiste järgi, litsents kinnitamata | tabeli klassifikatsioon ja regressioon, 0-shot ja 32-shot |
| TabPFN v2 | Prior Labs liin | 2025 | väike spetsialist | võrdlusrida paperis | tabeli few-shot |
| Tabula-8B | mlfoundations | 2024 | 8B, Llama-3 peal | Llama 3 litsents | tabeli ennustus |

**Fakt (paperi mõõtmine, loendusmeetodiga):** 139 OpenML
andmestikku = 103 klassifikatsiooni + 36 regressiooni.
Neist 65 (50+15) kasutati täisjärelevalvega treeninguks ja
74 (53+21, arvutusena 53,2 protsenti kõigist) jäid nägemata
andmestikeks. "Zero-shot" tähendab siin täpselt: mudel on
tabeli peal järel treenitud, aga sihtandmestikust ei näe ta
ühtegi näidet. See ei ole sama mis üldmudeli toores zero-shot.

| Režiim | Klassifikatsioon (keskmine täpsus) | Regressioon (NMAE, väiksem parem) |
|---|---|---|
| Täisjärelevalve | 0,8436 (50 andmestikku; TabPFN 0,8413) | 0,1499 (TabPFN 0,1236 parem) |
| Nägemata, 0 näidet | 0,7021 (53 andmestikku; 32-shot TabPFN 0,6974) | 0,1614 (32-shot XGBoost 0,1744) |
| Nägemata, 32 näidet kontekstis | 0,7542 | 0,1110 |

**Fakt (arvutusena):** 32 näidet tõstavad klassifikatsiooni
0,7021 pealt 0,7542 peale ehk +5,21 punkti ja langetavad
regressiooni vea 0,1614 pealt 0,1110 peale ehk -31,2 protsenti.
Võitude loendus nägemata 53 andmestikul: 0 näitega võidab
TabXLLM TabPFN-i 22/53 ehk 41,5 protsendil andmestikest,
32 näitega 31/53 ehk 58,5 protsendil. Keskmine võit ja
andmestike võidud on eri arvud; mõlemad kuuluvad kaardile.

**Fakt (ablatsioon, sama rollout-eelarve 20 proovi rea kohta):**
ainult rohkem proove annab +0,0061 täpsust. Täis PRPO võidab
juhusliku veerujärjekorra varianti +0,0780 punktiga. Seega
kasu ei tule proovide arvust, vaid permutatsiooni struktuurist.

**Tõenäoline:** väide "kuni 53,17 protsenti parem kui
DeepSeek-R1 685B" on suhteline paranemine mingil alamhulgal,
mitte punktivahe: paper ise ütleb R1 täpsuseks binaarsetel
ülesannetel umbes 57 protsenti ja 57 x 1,5317 = 87,3 ei klapi
ühegi tabeli reaga. Parameetrite suhe on arvutusena
685/8 = 85,6x. Kaardile läheb suhteline arv koos märkega,
et nimetaja on paperis lahti kirjutamata.

**Eesti nurk:** veerunimed on tekst. Eesti registri- või
terviseandmestikul on küsimus, kas eesti veerunimed
("sugu", "vanus", "diagnoos") ja käändevormid annavad sama
tulemuse mis inglise nimed, ja kas permutatsiooni invariantsus
peab ka eesti nimedega. Seda mõõtmist ei ole; protokoll
järjekorda. Kalibreerimist (ennustatud tõenäosus versus
tegelik sagedus) paper ei raporteeri — meditsiini ja rahanduse
kasutuses on see otsustav, täpsus üksi ei piisa.

## 2. LLaDA-Image-FP8: 21.12 kataloogikirje, 04.09 release

**Fakt:** whatshot.top ajatelg näitab kirjet "12-21 00:06 Ant
Group releases LLaDA-Image-FP8". Algallikas ütleb teisiti:
inclusionAI repo uudis on "2026-09-04: We released the
LLaDA-Image Base and Turbo checkpoints", ja FP8 variandid
(LLaDA-Image-FP8, LLaDA-Image-Turbo-FP8) olid Model Zoo
tabelis algusest peale BF16 kõrval. Arvutusena on vahe
108 päeva. Kataloogi lisamise kuupäev ei ole release'i
kuupäev — sama muster mis pakis 230 Biohubi juures.
Allikad: https://whatshot.top/en/ai-timeline?scope=all
https://aihot.news/items/cmtmb6dkw01axrovdhrjpdn11
https://www.aimodeling.com/en/news/slug/ant-llada-image-open-generation-editing

| Mudel | Firma / riik | Aasta | Parameetrid | Juurdepääs | Kasutus |
|---|---|---|---|---|---|
| LLaDA-Image | Ant Group inclusionAI, Hiina | 2026-09-04 | 6B DiT + külmutatud LLaDA2.0-Mini | Apache 2.0 kaalud BF16+FP8 | tekstist pilt ja redigeerimine, 50 sammu |
| LLaDA-Image-Turbo | Ant Group inclusionAI, Hiina | 2026-09-04 | sama, destilleeritud | Apache 2.0 kaalud BF16+FP8 | sama, 2–4 sammu |

**Fakt:** arhitektuur ühendab nullist treenitud 6B Diffusion
Transformeri ja külmutatud nägemis-keele mooduli, mille
selgroog on LLaDA2.0-Mini — diskreetse diffusioni keelemudel.
Seega on pildimudel ehitatud keelemudeli peale, mis ise ei
genereeri vasakult paremale, vaid diffusioniga. Treeningus
220M näidet, üle 90 protsendi ainult pildid. Turbo on
destilleeritud TwinFlow/Twin-DMD meetodil: 50 sammu pealt
2–4 sammu peale, arvutusena 12,5–25x vähem samme.
Qwen-Image-Bench tootja mõõtmisel: inglise rada 53,53,
hiina rada 53,38, vahe arvutusena 0,15 punkti.
Paper: arXiv:2609.03796, "fully open training recipes".

**Fakt (avatuse lõhe):** paper lubab kaalud, treeningkoodi ja
retseptid. Repo avatud plaani järgi on väljas kaalud ja
inferentsikood, treeningkood on "coming soon". Septembri
seisuga oli see nii; kas detsembriks on treeningkood ilmunud,
selles runis algallikast ei kinnitanud. "Täisavatud retsept"
on seega lubadus, mitte seis — sama audit mis pakkides 51
ja 53 kaalulubaduste juures.

**Teooria:** FP8 variantide eraldi kataloogikirjed paisutavad
mudelite loendust, kui loendaja ei erista perekonda,
checkpointi ja täpsust. inclusionAI-l on Hugging Face'is
264 mudelit ühe loendaja meetodil (generatiivsed, helperid
kokku volditud); teine loendaja annab teise arvu. Register
vajab kolme taset: perekond / checkpoint / täpsusvariant,
igaühel oma kuupäev. Eesti keele käskude ja eesti teksti
renderdamise mõõtmist LLaDA-Image kohta ei leidnud; mudel
nimetab hiina ja inglise teksti.

## 3. HoloWorld: raamistik viie mooduliga, mitte üks mudel

**Fakt:** Horizon Robotics (Hiina) esitles 18.12.2026
Shenzheni tehnoloogiakonverentsil HoloWorldi, avatud
raamistiku kehastunud AI jaoks. Viis moodulit neljas kihis:
LoFT (nägemine, "silmad"), HoloMotion-2 (terve keha liikumine,
"väikeaju"), HoloBrain-0.5 (manipulatsioon) ja HWM-0
(maailmamudel, "aju"), HoloAgent-1 (agentide koostöö).
HWM-0 ise ilmus varem, 09.12, kood GitHubis
HorizonRobotics/HWM. Seega on 18.12 raamistiku, mitte kõigi
moodulite release. Moodulite kaalude ja litsentside seis
eraldi selles runis algallikast kinnitamata.
Allikad: https://www.spke.com/en/ai/article/14643
https://theroboticsmedia.com/article/horizon-robotics-journey-7p-holoworld-framework
https://www.yoyile.com/en/news/20261209-horizon-hwm-0

**Fakt (HWM-0, tootja mõõtmine):** treeningandmed üle
107 000 tunni: umbes 98 000 tundi inimese egotsentrilist
videot, 7000 tundi päris robotit, 2200 tundi simulatsiooni,
15 robotikeha, umbes 120M visuaalse küsimuse-vastuse
märgendust. Arvutusena on inimvideo osakaal 91,6 protsenti
tundidest. Kaheksa simulatsiooni benchmarki esikoht tootja
väitel; DROID päris robotil 8 ülesannet: keskmine edenemise
skoor 75,75 protsenti, aga täisõnnestumine 35 protsenti.
Edenemise skoor ei ole õnnestumise määr — kaks arvu, üks
pealkiri. Sama eristus mis pakis 230 NOCA täis- versus
osaline õnnestumine.

**Teooria:** HoloWorldi väide "lõppmäng on seadmes jooksev
mudel" koos Journey 7P kiibiga näitab sama mustrit mis
telefonide AFM 3 (pakk 44): mudel ja kiip müüakse ühe
süsteemina, avatud raamistik on ökosüsteemi uks. Registris
vajab raamistik oma rida moodulite kohal, muidu loetakse
üks teade viieks mudeliks või viis mudelit üheks.

## Kokkuvõte loendusena

Kolm uudist, kolm ühikut (meetod: algallika kuupäev ja
artefakti tüüp, mitte kataloogi kirje): 1 uus mudel
(TabXLLM, paper 14.11, release 19.12), 1 vana mudeli
täpsusvariant uue kataloogikirjega (LLaDA-Image-FP8,
release 04.09, kirje 21.12, vahe 108 päeva), 1 raamistik
5 mooduliga, millest vähemalt 1 (HWM-0) ilmus 9 päeva enne
raamistikku. Eesti keel nimetatud 0/3; eesti mõõtmine
puudub kõigil kolmel.

Järjekorda: 777 TabXLLM eesti veerunimede ja kalibreerimise
katse; 778 LLaDA-Image treeningkoodi ilmumine ja eesti
käsk; 779 HoloWorld moodulite kaalud/litsentsid eraldi.
