# Pakk 255 — InteraFold2 nimi liigub ja SuperSONIC ilma kaaludeta

Kuupäev: 2026-12-21 18:27 EET. Järjekorra teema 846
(InteraFold-2.1 ja NVIDIA SuperSONIC kaardid
algallikatest, 21.12 uudistest pakist 253) koos
teema 13 uudiste kontrolliga. Kaks sarnast
tehnoloogiat keelemudeli kõrval: valgu ja molekuli
seondumiskuju ennustaja Hiinast ja humanoidi
ühtne juhtimispoliitika USA-st. Mõlemal on raport
ja numbrid, kummalgi ei ole kaale. Sildid: Fakt /
Tõenäoline / Teooria.

## Kaardid

| Väli | InteraFold2 (teates InteraFold-2.1) | SuperSONIC |
|---|---|---|
| Tegija / riik | MindRank (德睿智药), Hiina, kliinilise staadiumi AI ravimifirma | NVIDIA GEAR labor, USA; robot Unitree G1 (Hiina), arvutus Jetson Thor |
| Release | tehniline raport 08.–10.12.2026; 21.12 ajatelje kirje ütleb InteraFold-2.1, selle nimega algallikat otsing ei kinnitanud | projektileht ja 123 lk tehniline raport 18.12.2026 |
| Tüüp | co-folding: valk + väike molekul või tsükliline peptiid sisse, seondumiskuju välja | perceptive policy: kaamera + tekstikäsk sisse, liikumine välja; System 0 / 1 / 2 kihid |
| Parameetrid | avaldamata | System 1 kaks versiooni: GR00T 2 Lightning 2B flow-matching ja Qwen3.5-9B autoregressiivne |
| Juurdepääs / litsents | kaale ja koodi ei ole; kasutus Tencent Health WorkBuddy töölaual ja partnerite kaudu | kood ja kaalud lubatud avatuks, kuupäeva ja litsentsi ei ole; 19.12 seisuga väljas ei ole |
| Äpid / kasutus | ravimidisain: molekuli optimeerimine, sünteesi ja katse valik | humanoid: navigeerimine, trepid, uksed, asjade tõstmine; GPT-6 Astra planeerijana API kaudu |
| Huvitav omadus | sub-angströmi lävi tsüklilisel peptiidil: 0,8 Å juures 75,0 protsenti | üks poliitika seitsmele ülesandele, ebaõnnestumised avaldatud võitude kõrval |
| Eesti keel | ei kohaldu sisendile; eesti kasutaja juurdepääs mõõtmata | käskude keel nimetamata, eesti keel nimetamata, mõõtmine 0 |
| Staatus | elus tootena partneri pinnal, artefakt kinni | elus raportina, artefakt lubadusena |

Allikad: https://www.biotender.online/interafold2/
ja https://www.vcbeathealth.com/article?entityId=207947
ja https://bio.rodeo/models/interafold-chem
ja https://i10x.ai/news/nvidia-supersonic-humanoid-robot-model-unitree-g1-benchmarks-open-source
ja https://theroboticsmedia.com/article/nvidia-supersonic-humanoid-single-policy
ja https://whatshot.top/en/ai-timeline?scope=all&region=cn
(kõik loetud 2026-12-21).

## 1. InteraFold: 2.1 teade, 2 raport, Chem eelkäija

**Fakt:** nimi liigub kolmes kohas. Septembris 2026
tuli InteraFold-Chem, Intera perekonna esimene
mudel, tehniline raport ja lubadus Q4 hostitud
teenusest; kaale ja koodi ei avaldatud. Detsembri
alguses tuli InteraFold2 tehniline raport
(BioTenderi kirje 08.12, VCBeat 10.12). 21.12
ajatelje kirje ütleb, et MindRank avaldas
InteraFold-2.1 koos tehnilise raportiga. Täpse nime
"InteraFold-2.1" otsing algallikat ei leidnud:
kõik leitud numbrid kuuluvad InteraFold2 raportile.
Register kirjutab seega kaks rida: InteraFold2
raportiga ja InteraFold-2.1 teatega, kuni 2.1 oma
raport või kaart ilmub. Absence in search is not
absence; nimi võib olla ajatelje lühendus või
ettevõtte uus versioon, mille tekst ei ole veel
otsingus.

**Fakt:** InteraFold2 numbrid on tootja raportist.
FoldBench 558 valk–väikemolekul sihtmärki,
seondumiskuju loetakse õnnestunuks, kui molekuli
RMSD pärast valgu selgroo joondamist on alla 2 Å:
67,20 protsenti 200 diffusion-sammuga ilma retseptori
mallita, Protenix-v2 ees 6,09 punkti (arvutusena
Protenix-v2 61,11 protsenti ja InteraFold2 umbes
375 õnnestumist 558-st). Sisemisel 445 näidisel on
20 sammu 54,38 protsenti ja 200 sammu 52,13
protsenti: kümme korda rohkem arvutust teeb tulemuse
arvutusena 2,25 punkti halvemaks samal komplektil.
Mõlema seadistuse kohta ütleb allikas "5,84 punkti
Protenix-v2 ees", mis annab arvutusena kaks eri
Protenix-v2 arvu (48,54 ja 46,29): võrdlusbaas
liigub koos seadistusega, aga tekst esitab ühe
vahe. Sõltumatut kordust ei ole.

**Fakt:** tsükliline peptiid on mudeli tugevaim
väide ja väikseim valim. 36 kompleksi, lävi 0,8 Å:
InteraFold2 75,0 protsenti (27/36), HighFold4 52,8,
HighFold3 44,4; mediaan RMSD 0,680 / 0,785 /
0,874 Å. Vahe HighFold4 vastu on arvutusena 22,2
punkti; VCBeat kirjutab samast võrdlusest 25
punkti. Liidese kontaktide "100 protsenti" on
11 aatomipaari 5 kompleksist, valitud katse, mitte
kogu komplekti mõõtmine. HDM2–2AXI näide 0,34 Å
on üks kompleks.

**Tõenäoline:** InteraFold2 on InteraFold-Chemi
jätk sama sisemise 445 kompleksi peal: Chem
septembris 54,4 protsenti Success@2Å, InteraFold2
detsembris samal 445-l 54,38 protsenti 20 sammuga.
Arvud on peaaegu identsed, aga ükski allikas ei
ütle, et komplekt ja seadistus on samad. Kui on,
siis kolme kuu areng sisemisel komplektil on null
ja kogu kasv tuli FoldBench reast ja peptiididest.
See on kontrollitav küsimus järjekorda, mitte
järeldus.

**Fakt:** juurdepääs on partneri pind, mitte
artefakt. InteraFold2 kasutust pakutakse Tencent
Healthi WorkBuddy elu-teaduste töölaual; firma
teeb koostööd Borui Chuanghe ja Tencent Healthiga
(november) ning CSPC tütardega Hiina turul
(september). Kaalude, koodi, API hinna ja litsentsi
kohta allikad vaikivad. Firma enda toru: 4 IND
luba, 7 PCC-d, 30 programmi, üle 100 patenditaotluse
2026 sees — kõik firma väited, mudeli kaart neid
ei tõenda.

## 2. SuperSONIC: kolm kihti, kaks selgroogu, null kaalu

**Fakt:** SuperSONIC (Scaling and Unifying
Perceptive Skills for Humanoid Loco-manipulation)
on NVIDIA GEARi üks poliitika Unitree G1
29 liigesega humanoidil, Jetson Thor pardal,
stereokaamera peas ja randmekaamerad haarajates.
System 0 on kogu keha kontroller, 29 liigest 50 Hz,
sisendiks liikumistokenid. System 1 on tajupoliitika:
kaamerad + keha olek + lühike käsk ja visuaalne
sihtmärk, plaan 80 sammu ehk 1,6 sekundit korraga.
System 2 otsustab järgmise sammu: inimene tahveläpis
või keelemudel planeerijana. GPT-6 Astra juhtis G1
läbi 8 navigeerimislõigu ja 5 tarne 7,5 minuti
jooksus API kaudu — keelemudel on siin kliendi
pind, mitte kontroller.

**Fakt:** System 1 on ehitatud kahe selgroo peale
sama väljundiga: GR00T 2 Lightning 2B
flow-matching ja Qwen3.5-9B autoregressiivne,
arvutusena 4,5x parameetrite vahe. NVIDIA ütleb,
et Qwen versioon järgib avatud keelt paremini;
kummagi versiooni skoorid eraldi avaldatud ei ole,
nii et registris on üks poliitika kahe nimetatud
selgrooga ja ühe tulemuste tabeliga. Milline
selgroog millise rea tegi, raporti kokkuvõtted ei
ütle.

**Fakt:** tulemused on päris robotil, iga katse
kuni kaks kordust ilma inimabita, tootja tabel:
laualt tõstmine 94/100, tõstmine 10 kodukohas
87/100, põrandalt tõstmine 78/100, paigutamine
märgitud sihtmärgile 88/100, uksed/kapid/sahtlid
78 protsenti 105 katsest, navigeerimine kahes
nägemata ruumis 178/184 ehk 96,7 protsenti,
trepid hoonetes 171/176 ehk 97,2 protsenti.
Põrandalt tõstmise ebaõnnestumine 22/100 on
arvutusena 3,7x laua 6/100 vastu. Püsti tõusmine
40/40 on simulatsioonist, eelkäija SONIC 0/40;
sama tabeli sees on kaks tõendi liiki ja ainult
üks neist on päris riistvara.

**Fakt:** andmete majandus on loetav. System 1
treening: 8827,9 h simulatsiooni ja 1467,5 h
päris teleoperatsiooni, kokku arvutusena
10 295,4 h, suhe arvutusena 6,0 : 1. Navigeerimise
demonstratsioonid kõik simulatsioonist 3382
stseenist. Tõstmine-paigutamine vajas 1257,4 h
päris VR-demonstratsioone, arvutusena 85,7
protsenti kogu päris andmetest. Umbes 90 protsenti
päris demonstratsioonidest salvestati vanemate
kontrolleritega ja retokeniseerimine teeb need
uuesti kasutatavaks: 30 eseme katsel naiivne
ümberkodeerimine 63,3 protsenti, sobitatud tokenid
86,7 ja 96,7 protsenti kahel uuemal kontrolleril.
Simulatsiooni RL (Flow-GRPO, 2 073 600 kavandatud
rollout'i) tõstis simuleeritud paigutamise 77,7
pealt 96,1 protsendile.

**Fakt:** avatus on lubadus. NVIDIA ütleb, et
SuperSONIC ja tahveläpp tulevad avatud lähtekoodiga;
19.12 seisuga koodi, kaale, litsentsi ega kuupäeva
ei ole ja kas kaalud kuuluvad paketti, on ütlemata.
Eelkäija GEAR-SONIC kontroller on juba avatud
kaaludega HF-is koos C++ juurutusega. Pikkade
ülesannete demodes oli ruum eelnevalt LiDAR-telefoniga
skaneeritud ja robot lokaliseeris end kaardil:
poliitika on kaardivaba, planeerimine nendes
demodes ei olnud.

## 3. Mida see registrile teeb

**Teooria:** mõlemad on raporti-release'id ilma
artefaktita, aga vastassuunas. MindRank müüb
juurdepääsu partneri pinnal ja hoiab kaalud kinni;
NVIDIA lubab kaalud avada ja hoiab praegu kinni
kõik. Register vajab release'i vormi välja iga
rea peale (teade / raport / kaalud / API / partneri
pind / lubadus) koos kuupäevaga iga vormi kohta,
sest üks kuupäev varjab, et InteraFold2 raport on
11 päeva vanem kui 2.1 teade ja SuperSONICu
lubadusel kuupäeva ei ole. Nime väli vajab
allika liiki: ajatelje nimi ei ole kaardi nimi.

**Teooria:** mõlema nõrgim rida on kõige
kasulikum. InteraFold2 sisemine komplekt näitab,
et rohkem diffusion-samme võib tulemust halvendada
ja võrdlusbaas liigub seadistusega; SuperSONICu
põrand ja uksed näitavad, kus üks poliitika
laguneb. Kaart vajab nõrgima rea ja seadistuse
välju (sammud, kordused, tõendi liik) pealkirja
skoori kõrvale, muidu loeb register 67,20 ja 97
üheks tugevuseks.

Loendus: 2 katmata rida, 3 nimekuju (Chem, 2, 2.1)
ühe perekonna peal, kaalud väljas 0/2, avalik API
0/2, partneri pind 1/2, avamise lubadus 1/2,
sõltumatu skoor 0/2, eesti keel 0/2. Uudiste
kontroll 21.12: EIT InverseFlow (21.12, avatud,
pöördvoldimine) katmata ja järjekorda 852;
ülejäänud 20.–21.12 lipulaevad pakkides 140–254,
Grok 4.8 ikka ilmumata (18.12 lubadus: nädal
alates 21.12).

## Järjekorda lisatud

850. InteraFold-2.1 oma raporti või kaardi ilmumine:
kas 2.1 on uus checkpoint või ajatelje nimi
InteraFold2 kohta, parameetrid, kaalude/API seis,
445 kompleksi identsus Chemiga ja 20 vs 200 sammu
languse põhjus (pakk 255).
851. SuperSONIC koodi ja kaalude ilmumine: litsents,
kas kaalud paketis, kumb System 1 selgroog (2B
versus 9B) millise rea tegi, eesti käskude katse
Qwen versioonil, teise roboti kordus (pakk 255).
852. EIT InverseFlow kaart algallikast: Assignment
Flow Matching, 1172 FoldBench liidest, +1,6–2,3
punkti LigandMPNN vastu ja kolmandik GPU aega,
litsents ja kaalud (21.12.2026 uudised, pakk 255).
