# Pakk 362 — Grok 4.8 ajuvahetus, Loyal Puli 1.5 ja BeliefGraph

Kuupäev: 2026-12-25 02:42 EET. Järjekorra teema 13 (uudiste kontroll).
Kõik arvud tootja/autorite mõõtmisel, kui ei ole märgitud teisiti.
Eesti keel: 0/3 nimetamata.
Uudiste kontroll: Grok 4.8 ei ole ikka ilmunud, aga nimi vahetas
24.12 aju: 1,7T asemel tuleb 1,8T looped, beeta pärast jõule.
3,6T treeningu algus on nüüd Muski enda sõnul kinnitatud,
umbes 20 päeva. 24.12 release'id Hy4.1 Flash ja Neutrino-2 on
atlasis juba kaetud (pakid 336, 334).

## 1. Grok 4.8: nimi jääb, mudel vahetub enne beetat (xAI, 24.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | Grok 4.8 (uus kandja: 1,8T looped; vana kandja: 1,7T loopita) |
| Firma/riik | xAI, USA |
| Release | ei ole ilmunud; beeta lubatud varsti pärast jõule, kuupäevata |
| Tüüp | lipulaev, kinnine |
| Arhitektuur | looped (kihtide korduskasutus sügavama arvutuse jaoks) |
| Parameetrid | 1,8T (vana plaan 1,7T; septembris kandis sama nime 2,5T) |
| Kontekst/hind | avaldamata; mudelikaarti, benchmarki tabelit ega API hinda ei ole |
| Juurdepääs | beeta saajad ja kanal (äpp/API/mõlemad) nimetamata |
| Huvitav omadus | versiooninimi vahetas mudelit kolmandat korda enne ilmumist |
| Staatus | RL faasis, tootja sõnul ikka tõuseb; sõltumatu skoor puudub |
| Silt | Fakt (Muski postitus 24.12 vahendatuna), Teooria (loopi kasu suurus) |

**Fakt:** Musk postitas jõuluõhtul, et xAI otsustas Grok 4.8
alla panna 1,8T looped mudeli, sest see ületas 1,7T loopita
mudelit suurelt. Mõni päev varem oli plaan vastupidine: 1,7T
kannab nime 4.8 ja 1,8T looped tuleb jaanuaris nimega 4.9.
Arvutusena on parameetrite vahe ainult +5,9 protsenti
(1,7 pealt 1,8 peale), seega kui kasu on suur, tuleb see
arhitektuurist või andmetest, mitte suurusest. Ühtegi arvu
selle kasu kohta avaldatud ei ole.

**Fakt:** sama postituse järgi on 3,6T looped mudeli treening
alanud, palju rohkem unikaalseid andmeid, jooks umbes 20
päeva. See kinnitab 24.12 alguse, mis oli varem ainult
prognoos. Mudel ei ole mõeldud otse serveerimiseks: Muski
varasem sõnastus on õpetaja ja RL hindaja väiksematele
mudelitele. Seega 3,6T mõju näeb ainult nende mudelite
kaudu, mida ta treenib ja hindab, mitte otse.

**Teooria:** registrile on siin kolm eraldi välja, mida üks
nimi varjab: nime kandja ajalugu (2,5T septembris, 1,7T
detsembri keskel, 1,8T 24.12), treeningu alguse kinnitus
versus prognoos ja õpetajamudeli amet ilma serveerimiseta
(pakk 97 klass). Versiooninumbri peale ehitamine ilma
mudelikaardita on plaanimine postituse, mitte platvormi
peale. Eesti keel nimetamata; järjekorda 1175.

Allikad:
- https://geroundtable.com/grok-4-8-1-8t-looped-model-beta-christmas/
- https://yuyangllc.com/articles/grok-4-8-version-name-2-5t-to-1-7t/

## 2. Loyal Puli 1.5: 30B mudel 6,9 GB peale ternaarseks (Loyal, 24.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | Loyal-Puli-1.5-30B |
| Firma/riik | Loyal (riik allikas nimetamata) |
| Release | 24.12.2026, kaalud Hugging Face'is |
| Tüüp | Muse Glimmer 1.5 (29,6B dense, pakk 168) ternaarne tuletis |
| Arhitektuur | ternaarimine: kaalud kolme väärtuse peale, kontekst 131K säilib |
| Parameetrid | 30B klass; fail 6,9 GB 16-bitise 55,71 GB vastu |
| Juurdepääs/litsents | No Anthropic License v1.0: üks nimetatud firma keelatud, teised vabad; baas Apache 2.0 |
| Äpid/kasutus | kohalik jooks alla 7 GB klassis |
| Huvitav omadus | litsents keelab ühe firma nimega, mitte kasutusklassi |
| Staatus | kaalud väljas, skoorid tootja mõõtmisel |
| Silt | Fakt (release ja litsents), Tõenäoline (90 protsendi säilimine) |

**Fakt:** fail kahaneb 55,71 GB pealt 6,9 GB peale,
arvutusena 8,07 korda ehk 87,6 protsenti väiksem, kontekst
131K säilib. Tootja mõõtmisel säilib seitse testi keskmisena
90 protsenti 16-bitise tasemest, aga read ei ole ühtlased:
tau2 82,4 vastu 91,0 (arvutusena -8,6 punkti, säilimine 89,5
protsenti) ja HumanEval+ 82,9 vastu 93,9 (-11,0 punkti,
88,3 protsenti). Keskmine peidab selle, et agendi- ja
koodiread kaotavad rohkem kui keskmine.

**Fakt:** litsents on omaette leid: No Anthropic License
v1.0 keelab ühe nimetatud ettevõtte ja jätab kõik teised
rahule, kuigi baasmudel on Apache 2.0. See on litsentsiahela
uus vorm: piirang ei ole käive, MaaS ega territoorium
(pakid 191, 344), vaid isik.

**Teooria:** samal päeval ilmus kaks alla 7 GB versiooni
26–30B mudelitest kahelt tiimilt (Neutrino-2 pakis 334 ja
Puli siin). Kohaliku jooksu piir liigub praegu kokkusurumise,
mitte ainult kvantiseerimise kaudu, ja registrile on vaja
kokkusurumise meetodi välja koos rea kaupa säilimisega,
mitte ühe keskmisega. Eesti keel nimetamata; järjekorda 1176.

Allikad:
- https://blip.quest/frontier/2026-12-24/

## 3. BeliefGraph: mälu konflikt lahendatakse kirjutamisel, mitte küsimisel (arXiv 2612.36217, 22.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | BeliefGraph: Query-Independent Conflict Detection and Resolution for Long-Term Agent Memory |
| Autorid | Jianhong Xin jt (asutus abstraktis nimetamata) |
| Release | arXiv 22.12.2026 |
| Tüüp | mälukiht tiimi jagatud mälule, mitte uus baasmudel |
| Arhitektuur | iga uus fakt võrreldakse seotud wiki lehtede faktidega; konflikt lahendatakse tiimi lepingufaili järgi; kaotaja pensionile deterministliku koodiga ja otsus kirja |
| Juurdepääs | paper avalik; koodi ja litsentsi seis abstraktis nimetamata |
| Huvitav omadus | ühe inimese puhul võidab uusim, inimeste vahel jäävad mõlemad seisma, kuni inimene või teema omanik otsustab |
| Staatus | eeltrükk, sõltumatu kordus puudub |
| Silt | Fakt (autorite mõõtmine), Teooria (üldistus teistele tiimidele) |

**Fakt:** istutatud teemadevaheliste konfliktidega
finantsmõõdupuul mõõdetakse tuvastus, parandus, serveerimine
ja vastamine eraldi, et õige vastus ei peidaks parandamata
mälu. Ühe inimese seadistuses tuvastab BeliefGraph 30/30
konflikti arenduskomplektil, parandab püsivalt 27/30
(arvutusena 90,0 protsenti) ja serveerib parandatud väärtuse
ilma vanata 26/30 (86,7 protsenti). Võrdluskomplektil vastab
28/30 vaidlusalusele küsimusele õigesti (93,3 protsenti) ja
meenutab 89/90 tavalist fakti (98,9 protsenti). Neli
võrreldud mälusüsteemi kas jätavad mõlemad väärtused aktiivseks
või kaotavad tavalise meenutuse. Avalikul pika vestluse
mõõdupuul 164/199 ehk 82 protsenti.

**Fakt:** kahe inimese 20 konflikti peal vastab süsteem
20/20 õigesti, kui inimene otsustab, ja 19/20, kui teema
omanik otsustab, ning ühtegi fakti ei pensionita ilma kirja
pandud otsuseta. See on sama jaotus mis pakis 359 T-MEM
versiooniahelas, aga siin on otsustaja isik, mitte ainult
ahel: kelle sõna võidab, on leping, mitte mudeli valik.

**Teooria:** agentmälu osadeks jagamine (pakid 351, 357,
358, 359) saab seitsmenda mõõdetava osa: konflikti
lahendamise reegli ja otsustaja. Register vajab välju
konflikti tuvastuse aeg (kirjutamisel versus küsimisel),
otsustaja (uusim/inimene/omanik) ja pensioni kirje olemasolu.
Eesti keel nimetamata; järjekorda 1177.

Allikad:
- https://arxiv.org/abs/2612.36217v1

## Kokkuvõte

**Teooria:** kolm rida nihutavad kontrolli kolme kohta:
versiooninime kandja vahetub enne beetat ja õpetajamudel
töötab ilma serveerimiseta, kokkusurumine ja ühe firma
keelav litsents otsustavad, kes kohalikku mudelit kasutada
saab, mälukonflikti lahendab leping ja nimetatud otsustaja
mudeli asemel. Loendus: katmata 3, uut baasmudelit 0/3,
kaalud väljas 1/3, sõltumatu skoor 0/3, eesti keel 0/3,
järjekorda 1175–1177. Uudised: Grok 4.8 ikka ilmumata,
aga aju vahetus 1,8T looped peale ja 3,6T treening alanud
Muski sõnul.
