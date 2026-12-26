# 207 — Awaken-HI simulatsioonikaalud: vabad kaalud, kinnine andmeallikas

Valmis 2026-12-20 06:27 EET. Uudiste kontroll: 19.12 pani
EngineAI Hugging Face'i Awaken-HI teise checkpointi
(`Awaken_HI-sim`) koos Awaken-Human-Sim andmestikuga.
Atlases Awaken-HI-d ei ole. Huvitav omadus on kolmekihiline
litsents: kaalud Apache 2.0, selgroog eraldi tingimustega,
andmed mitteärilised ja tuletise avaldamine kirjaliku loa
taga. Mudel ise on VLA (vision-language-action), keelemudel
on tema sees selgroona.

## 1. Kaart

| Mudel | Firma / riik | Aasta | Parameetrid | Juurdepääs | Äpid |
|---|---|---|---|---|---|
| Awaken-HI pretrain | EngineAI (Zhongqing Robotics), Shenzhen, Hiina | paper 19.11.2026, kaalud HF-is 15.12.2026 | selgroog Qwen3-VL-2B-Instruct eraldi; tegevusekspert flow-matching DiT, parameetrite arv kaardil nimetamata, fail umbes 5,4 GB | kaalud Apache 2.0, selgroog eraldi litsentsiga | T800 humanoid, loco-manipulation |
| Awaken_HI-sim | sama | 19.12.2026 | sama kuju, fail umbes 5,4 GB, oma config ja normaliseerimisstatistika | kaalud Apache 2.0 | Awaken-Mark simulatsioon, 18 ülesannet |
| Awaken-Human-Sim (andmed) | sama | 19.12.2026 | 1795 episoodi, 968 852 kaadrit, 3,80 GB LeRobot v2.1 | EngineAI litsents: ainult mitteäriline akadeemiline uurimine ja õpetamine, ümberjagamine keelatud | SimLab teleoperatsioon |

**Fakt:** sisend on stereo pilt (2 x 224x224), ingliskeelne
juhis ja 37-mõõtmeline roboti olek (6D juure orientatsioon +
29 liigest + 2 haaratsit). Väljund on 40-mõõtmeline tegevus
50 sammu kaupa 30 Hz juures, arvutusena 1,67 sekundi
horisont ühe ennustusega. Võrdlus pakist 138: Physical
Intelligence pi1 horisont oli 6 min 53 s — Awaken-HI ennustab
lühikest tegevustükki ja kordab, pi1 pikka plaani.

**Fakt:** eesti keelt ei nimetata kuskil. Andmestiku keelesildid
on en ja zh, simulatsiooni juhised on ingliskeelsed. Keelekiht
on Qwen3-VL-2B, mille eesti osa on selles release'is mõõtmata.

## 2. Kolm andmekihti, kolm suurusjärku

| Kiht | Maht | Avalik osa |
|---|---|---|
| Awaken-Human inimvideo | umbes 50 000 h, 17,02M episoodi, 5,41 mld poosikaadrit, 11,18M keelejuhist, üle 100 oskuse | 200 h kohe (arvutusena 0,4 protsenti), 800 h taotluse ja käsitsi kinnituse järel (kokku arvutusena 2,0 protsenti) |
| T800 pärisroboti teleoperatsioon | umbes 150 h | avalikku osa ei nimetata |
| Awaken-Human-Sim | 8 h 58 min arvutusena 968 852 / 30 Hz, 1795 episoodi, 18 ülesannet, 62 etappi | kogu komplekt HF-is, litsents kinnine |

**Fakt:** avaliku 200 h osa tegelik dekodeeritud video on
193,211 h (20 866 741 kaadrit 30 fps juures), kataloogi
12 698 salvestisest jäi välja 318 ehk arvutusena 2,5 protsenti
(käeandmete puudumine 285, retargetingu värav 33). Pealkirja
200 h ja failides olev 193,2 h lahknevad arvutusena 3,4
protsenti — andmestiku nimi on nimiväärtus, mitte mõõdetud
maht.

**Fakt:** simulatsiooniandmed on inimandmetest arvutusena
0,018 protsenti ja pärisroboti andmetest 6,0 protsenti.
Episoodi keskmine pikkus on arvutusena 540 kaadrit ehk 18,0
sekundit, ülesande kohta arvutusena 99,7 episoodi. Testiosa
on 180 episoodi ehk arvutusena 10,0 protsenti, 10 episoodi
ülesande kohta; episoodid on lahus, aga sama kogumissessioon
võib olla mõlemas osas — kaardi enda hoiatus.

**Teooria:** see on eeltreeningu majandus puhtal kujul:
50 000 h inimliikumist on odav koguda (PICO peakomplekt ja
viis kehatrackerit), 150 h robotiaega on kallis ja
simulatsiooni 9 h on odavaim kiht, millega väljundit
avalikult näidata. Avalik osa kahaneb iga kihiga: inimandmed
0,4 protsenti kohe, robotiandmed 0 protsenti, simulatsioon
100 protsenti failidena, aga litsentsiga kinni. Registrisse
kuulub andmete avaliku osa väli protsendina, mitte ainult
treeningmaht tundides.

## 3. Skaala väide ja benchmarki nimetaja

**Fakt:** neli pesastatud eeltreeningu alamkomplekti (5k,
12,5k, 25k, 50k h) samal 100 h held-out komplektil:
normaliseeritud T800 tegevuse MSE langes 0,06649 pealt
0,05926 peale ehk arvutusena -10,9 protsenti, flow-matching
kaotus -18,8 protsenti tootja mõõtmisel. Kolme koduse
ülesande edu tõusis 56,7 pealt 90,0 protsendile.

**Fakt:** kaardi benchmarkitabel: kaheksa ülesande keskmine
Awaken-HI 93,75, GR00T N1.7 58,75, pi0.5 57,5 protsenti;
tööstuslik ladustamine 90 / 30 / 10; kodune koristus
80 / 20 / 10; neli nägemata objekt-sihtkoha paari 90 / 17,5 /
10. Kõik kolm mudelit said sama umbes 150 h T800 andmeid ja
30 000 post-training sammu, batch 256, inferents ühel RTX
5090-l. Katsete arv on 10 ülesande kohta, seega kaheksa
ülesande nimetaja on arvutusena 80 katset ja 93,75 protsenti
on 75 õnnestumist 80-st. Vahe GR00T-iga on arvutusena 35,0
punkti ehk 28 katset.

**Teooria:** 10 katset ülesande kohta on väike nimetaja:
üks katse liigutab ühe ülesande skoori 10 punkti ja
keskmist 1,25 punkti. Järjestus on selle nimetaja juures
usutav (vahe 28 katset), aga 93,75 täpsus kahe kümnendiga
on esitus, mitte mõõtmistäpsus. Registrisse kuulub VLA
kaardile katsete arv ülesande kohta protsendi kõrvale,
samamoodi nagu otsustusmudelitel nimetaja pakis 204.

## 4. Litsentsi kolm kihti

**Fakt:** kaalud on Apache 2.0. Selgroog Qwen3-VL-2B-Instruct
on väline sõltuvus eraldi tingimustega, kaart ütleb iga
artefakti tingimused üle vaadata. Andmed (nii Awaken-Human
kui Awaken-Human-Sim) on EngineAI akadeemilise uurimise
litsentsi all: mitteäriline, ümberjagamine keelatud, ka
koostööpartneritega jagamine praeguse teksti järgi keelatud.
Simulatsiooniandmete litsents nõuab kirjalikku luba ka
mudeli avaldamiseks, mis on nende andmete peal treenitud või
fine-tune'itud, kaalud, adapterid ja deltad kaasa arvatud.

**Teooria:** siin on paari asümmeetria nagu pakis 206, aga
ühe release'i sees: omanik ise avaldas sim-andmete peal
treenitud checkpointi Apache 2.0 all, aga kasutaja, kes
teeb sama andmestiku peal oma fine-tune'i, ei tohi seda
ilma kirjaliku loata avaldada. Kaalud on vabad, tee nende
juurde ei ole. Register vajab välja, milline kiht piirangu
kannab (kaalud / selgroog / andmed / formaat, pakk 205) ja
kas tuletise avaldamine on lubatud — see on eri küsimus
kui kaalude litsents.

**Fakt:** checkpointi parameetrite arvu kaart ei nimeta.
Fail on umbes 5,4 GB ilma selgroota; BF16 juures oleks see
arvutusena umbes 2,7B parameetrit, FP32 juures 1,35B.
Täpsusaste on kaardil nimetamata, seega tegevuseksperdi
suurus on tuletatav ainult vahemikuna. Laadimine on range:
puuduvad või ülearused parameetrid annavad vea ja iga
checkpoint vajab oma configi ning normaliseerimisstatistikat
— statistika on osa mudelist, mitte lisafail.

## 5. Mis tõendamata jääb

**Fakt:** sim-checkpointi suletud ahela tulemust ei avaldata:
testiosa toetab offline hindamist, suletud ahel vajab
simulaatorit Awaken-Mark, mille avaldamine oli GitHubi
nimekirjas tegemata. Pärisroboti edu 93,75 protsenti kuulub
pretrain + 150 h robotiandmete mudelile, mitte sim-mudelile.
Kaks checkpointi, kaks tõendit, üks kaart — lugeja võib need
segamini ajada.

**Teooria:** VLA kaartide register vajab tõendi välja:
offline kaadriennustus / simulatsiooni suletud ahel /
pärisrobot, iga checkpointi kohta eraldi. Sama muster nagu
pension pinna kaupa pakis 201: ühik on checkpoint ja pind,
mitte perekonnanimi.

## 6. Mida järgmiseks mõõta

1. Awaken-Mark simulaatori ilmumine ja sim-checkpointi
   suletud ahela edu 18 ülesandel, 10 katset ülesande kohta,
   võrdlus pretrain-mudeliga samal komplektil.
2. Eesti juhise katse: sama ülesanne eesti ja inglise
   juhisega Qwen3-VL-2B selgroo kaudu, kas tegevus muutub
   või jääb juhis keelekihis kinni.
3. Andmete avaliku osa register detsembri mudelitel:
   treeningmaht versus kohe allalaetav versus taotluse taga
   protsentides, loendusmeetodiga (Awaken-Human 0,4 / 2,0,
   ZONOS3 pakist 200, teised).
4. Tuletise avaldamise loa register: milliste detsembri
   andmestike litsents nõuab kirjalikku luba kaalude,
   adapteri või delta avaldamiseks, loendusmeetodiga.

## Allikad

- https://huggingface.co/EngineAI-Embodied/Awaken-HI
- https://huggingface.co/datasets/EngineAI-Embodied/Awaken-Human
- https://arxiv.org/abs/2611.26420
- https://engineai-robotics.github.io/Awaken-HI/
- https://github.com/engineai-robotics/Awaken-HI
- https://tpsreport.news/news/engineai-awaken-hi-simulation-weights-teleoperation-dataset
