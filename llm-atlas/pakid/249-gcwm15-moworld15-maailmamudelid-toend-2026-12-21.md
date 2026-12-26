# Pakk 249 — GCWM 1.5 ja MoWorld-1.5: kaks maailmamudelit, kaks tõenditaset

Kuupäev: 2026-12-21 13:57 EET. Järjekorra teema 13 (uued
huvitava omadusega mudelid uudistest) ja teema 831 (GCWM 1.5
algallikas). Kaks detsembri maailmamudelit Hiinast, mõlemad
versiooninumbriga 1.5, aga tõend on vastandlik: Chenhunxian
Technology GCWM 1.5 on üks uudisrida ilma artefaktita,
MoWorld-1.5 on 27 autoriga arXiv paper ilma koodi ja
kaaludeta. Ühendav küsimus: mida tähendab "release"
maailmamudelite klassis, kus väljund ei ole tekst ega
benchmarki skoor, vaid maailm ise. Sildid: Fakt /
Tõenäoline / Teooria.

## Kaardid

| Väli | GCWM 1.5 | MoWorld-1.5 |
|---|---|---|
| Tegija / riik | Chenhunxian Technology (晨昏线科技) / Hiina | 27 autorit, viimane Tianrun Chen / Hiina |
| Release | 19.12.2026 teade Tonghuashuni kaudu | arXiv:2612.27264, esitatud 16.12.2026 |
| Tüüp | kehastunud agendi süsteem: taju, planeerimine, maailmaennustus, tegevuse täitmine, kogemusest õppimine | rekonstruktsioonipõhine 3D maailmamudel: piiratud vaadetest navigeeritav 3D ruum |
| Eelkäija | GCWM 1, eesmärgipõhine kausaalne maailmamudel (goal-causal) | MoWorld, videogeneerimise selgroog |
| Parameetrid | avaldamata | avaldamata (viis moodulit, suurused paperis laiali) |
| Juurdepääs | artefakti ei leitud: ei kaale, API-t ega paperit | paper avalik, koodi ja kaale ei ole |
| Hind | avaldamata; firma sai 2026 kaks rahastusringi kokku ligi 100 mln jüaani | avaldamata; väide madalamast kasutuskulust ilma arvudeta |
| Huvitav omadus | maailma mõistmine, ennustus ja sekkumine ühes agendiringis | väljund ei ole video, vaid püsiv 3D Gaussian Splatting ruum |
| Keeled | nimetamata; eesti keel nimetamata | ei ole keelemudel; sisend pilt/panoraam |
| Staatus | teade ühe allikaga, kontrollimata | paper masinülevaatega, taastoodetavus lahtine |

Allikad: https://whatshot.top/en/ai-timeline?scope=all
ja https://m.x-techcon.com/article/217025.html
ja https://arxiv.org/abs/2612.27264
ja http://pith.science/paper/2612.27264
ja http://zjnews.zjol.com.cn/zjnews/202612/t20261203_32064633.shtml
(kõik loetud 2026-12-21).

## 1. GCWM 1.5: release ilma artefaktita

**Fakt:** ainus leitud allikas on mudelite ajatelje kirje
21.12 lugemisel: Tonghuashuni teatel avaldas Chenhunxian
Technology 19.12 GCWM 1.5, mis uuendab GCWM 1 raamistikku
(maailma mõistmine, ennustus ja sekkumine) ja korraldab
taju, planeerimise, maailmaennustuse, tegevuse täitmise
ning kogemusest õppimise üheks kehastunud agendi
süsteemiks. Ingliskeelne otsing GCWM 1.5 nimega ei andnud
ühtegi sõltumatut kinnitust, paperit ega repot; hiinakeelne
otsing andis firma tausta, mitte 1.5 spetsifikatsiooni.

**Fakt:** firma taust on kontrollitav. GAIR 2026
maailmamudelite foorumi (18.–19.12, Shenzhen) kavas on
Liu Jia, Chenhunxiani kaasasutaja ja CEO, varem Huawei ja
ZTE, üle kümne aasta AI arendust ja üle 30 riigi
väliskogemust. Firma fookus on kehastunud intelligentsi
"aju" ja füüsilise maailma mudel; GCWM1 on eesmärgipõhine
kausaalne maailmamudel roboti autonoomseks otsustamiseks
keerulises keskkonnas. 2026 sai firma kaks rahastusringi
kokku ligi 100 mln jüaani.

**Tõenäoline:** 19.12 kuupäev langeb GAIR foorumi teisele
päevale, kus CEO esines maailmamudelite paneelis.
Release on tõenäoliselt konverentsiteade, mitte artefakti
avaldamine: versiooninumber liikus, aga ühtegi mõõdetavat
väidet (parameetrid, ülesanded, edukus, viivitus) teade ei
sisalda. See on sama muster nagu pakis 248 Hy4.1 flash:
nimi ja kuupäev on olemas, spetsifikatsioon tuleb hiljem
või ei tule.

**Teooria:** GCWM nimi ütleb arhitektuuriväite, mida
kontrollida ei saa: "eesmärgipõhine kausaalne" tähendab,
et mudel ennustab maailma vastust tegevusele eesmärgi
suhtes, mitte järgmist kaadrit. Kui see on tõsi, on
õige mõõdupuu sekkumise tulemus (kas robot saavutas
eesmärgi), mitte ennustuse sarnasus. Registri kaart vajab
maailmamudelile välja "ennustuse sihtmärk" (kaader /
olek / eesmärgi saavutamine) ja "tõendi liik" (teade /
paper / kaalud / demo / klient), muidu seisavad GCWM 1.5
ja MoWorld-1.5 samas reas, kuigi üks on pressirida ja
teine 137 125 märgi paper. Eesti nurk: eesti keel
nimetamata; kehastunud agendi eesti käskude katse eeldaks
artefakti, mida ei ole.

## 2. MoWorld-1.5: paper ilma kaaludeta

**Fakt:** MoWorld-1.5 (arXiv:2612.27264, 16.12, 27
autorit, viimane Tianrun Chen) ehitab piiratud vaadetest
püsiva navigeeritava 3D ruumi viie mooduliga: MoPano-360
teeb 360 kraadi panoraami, MoLM tõlgendab stseeni
semantiliselt, MoNav planeerib uurimistrajektori,
MoWorld genereerib ruumiliselt järjepideva video
nägemata aladesse ja MoSpace tõstab vaated 3D Gaussian
Splatting esituseks kõrvalekallete parandusega,
reaalajas renderdamiseks. Väide: tugev tulemus
benchmarkidel ja madalam kasutuskulu kui avatud ja
ärilistel meetoditel.

**Fakt:** sõltumatu masinülevaade (Pith, 18.12, kogu
paperi tekst loetud) kinnitab toru, aga leiab kolm auku.
Esiteks MoPano-360 PSNR 31,83 dB järgmise 16,50 dB vastu
on sisendala PSNR; kui baasjooned mõõdavad tervet
panoraami, on vahe arvutusena 15,33 dB ehk umbes 34x
väiksem ruutviga ainult siis, kui mask on sama — paper
seda ei kinnita. Teiseks "madalam kasutuskulu" väitel ei
ole ühtegi aega, mälu ega FLOPs arvu. Kolmandaks
koodi ja andmeid ei ole, MoSpace'i mittejäiga ICP
joondamise täpsust arvuliselt ei mõõdeta ja MoWorldi
genereerimismoodulit hinnatakse ainult kvalitatiivselt,
ilma maapealse tõe videota.

**Tõenäoline:** viimane autor Tianrun Chen on Zhejiang
Online'i 03.12 loo järgi Moxin Technology asutaja,
Zhejiangi ülikooli doktorant, kelle firma läks 2024
maailmamudelitele ja kelle hinnanguline väärtus on ligi
10 mld jüaani; loos ütleb ta, et uus versioon tuleb
varsti. MoWorld-1.5 on tõenäoliselt see versioon ja
Moxini toode, kuigi arXiv leht asutust ei nimeta.
Nime "Mo" prefiks kõigil viiel moodulil toetab seda.

**Teooria:** MoWorld-1.5 pöörab maailmamudeli väljundi
ümber: video on vaheetapp, toode on ruum. See on sama
liikumine nagu pakis 57 HappyOysteril (tekstikäsk jooksu
keskel) ja pakis 231 HoloWorldil, aga siin on ruum
mõõdetav geomeetria, mitte kaader. Hind on toru pikkus:
viis moodulit, igaüks oma veaga, ja kandev samm (ICP
joondamine) on just see, mille täpsus on mõõtmata.
Register vajab maailmamudelile väljundi liigi välja
(video / ruum / olek / tegevus) ja toru moodulite arvu,
sest ühe mudeli viga ja viie mooduli viga kogunevad
erinevalt. Eesti nurk: keelt ei ole, aga eesti mõisa
või talu ühest fotost navigeeritavaks ruumiks tegemine
on katse, mida saaks teha kohe, kui kaalud ilmuvad;
praegu kaale ei ole.

## 3. Ühendus ja järjekord

**Teooria:** mõlemad on Hiina detsembri maailmamudelid
versiooniga 1.5, aga üks müüb agendiringi ja teine
ruumi. Tõendi redel on siin kogu sisu: GCWM 1.5 on
teade ilma artefaktita, MoWorld-1.5 on paper ilma
kaaludeta, HappyOyster 1.5 pakist 57 on toode ilma
avaliku API-ta. Register hoiab maailmamudelil kolme
välja koos: ennustuse sihtmärk, väljundi liik ja tõendi
liik; versiooninumber üksi ei ütle midagi, sest 1.5
tähendab kolmel firmal kolme eri asja.

Loendus: 2 katmata detsembri maailmamudelit, artefakt
väljas 0/2, paper 1/2, sõltumatu ülevaade 1/2 (masin),
sõltumatu skoor 0/2, eesti keel 0/2. Uudised: ülejäänud
20.–21.12 lipulaevad pakkides 140–248, Grok 4.8 ikka
ilmumata. Järjekorda 832–834: GCWM 1.5 artefakti ja
GAIR esinemise sisu ilmumine; MoWorld-1.5 koodi/kaalude
ilmumine ja täispanoraami PSNR sama maskiga; maailma-
mudelite tõendi redeli register detsembri mudelitel
(teade / paper / kaalud / API / toode).
