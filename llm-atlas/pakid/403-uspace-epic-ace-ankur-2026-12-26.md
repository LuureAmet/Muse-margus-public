# Pakk 403 — Uspace, EpiC ja ACE: ankur otsustab, mitte konsensus

Kuupäev: 2026-12-26 09:27 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, GLM-5.4 kaalud, Kimi K3.2 Flash,
HappyShrimp 2.0, Voxtral 3.1 ja Dory 2.0 on juba kaetud
(pakid 379, 317, 381, 264, 302), Grok 4.8 ikka ilmumata,
beeta lubatud pärast jõule. Kolm katmata 24.12 tööd ühendab
üks küsimus: mille külge mudel oma õppimise ankurdab, kui
õpetajat, vastusevõtit ega eraldi moodulit ei ole. Uspace
ankurdab ruumi geomeetria külge ja geomeetria parandab
arutlust tagasi. EpiC ankurdab mõtlemise kontrasti külge,
mitte lahenduse sisu külge. ACE ankurdab koodi käivitamise
külge, mitte mudelite häälteenamuse külge.

## 1. Uspace-4B: keelemudel on ise 3D-rekonstruktor

| Väli | Väärtus |
|---|---|
| Nimi | Uspace / Uspace-4B (Guan jt; arXiv 2612.41456, 24.12.2026) |
| Riik | nimetamata kokkuvõttes |
| Tüüp | natiivne multimodaalne keelemudel (MLLM), voogvideo ruumiarutlus ja 3D-rekonstruktsioon ühes |
| Arhitektuur | üks põhjuslik läbimine saabuva video peal; ennustuspead dekodeerivad iga kaadri tiheda sügavuse ja kaamera poosi otse MLLM-i peidetud olekutest, samad olekud vastavad küsimustele ja otsustavad, millal vastata; StreamLink lisab nägemisencoderisse varase ajalise modelleerimise, sidudes iga kaadri eelmistega enne LLM-i |
| Parameetrid | 4B (Uspace-4B); kontekst nimetamata |
| Juurdepääs | paper avalik; kaalud, kood ja litsents kokkuvõttes nimetamata |
| Äpid/kasutus | voogvideo ruumiküsimused, sügavus ja kaamera poos ilma eraldi geomeetriamoodulita |
| Keeled | nimetamata; eesti keel nimetamata |
| Silt | Fakt (paperi kokkuvõte; arvud autorite mõõtmisel, sõltumatu kordus puudub) |

**Fakt:** Uspace-4B jõuab voogrekonstruktsiooni mudeli CUT3R
tasemele Co3Dv2 poosis ja ületab seda KITTI video sügavuses,
samad kaalud saavad VSI-Benchil 74,2, võrreldud ruumi-MLLM-ide
seas parima autorite mõõtmisel. Stream3D-Benchil on
vastuseajastuse täpsus 96,1 protsenti ja üks kaader võtab
ühel GPU-l umbes 33 ms, arvutusena umbes 30,3 kaadrit
sekundis. Autorid ütlevad otse, et geomeetriline järelevalve
parandab omakorda ruumiarutlust: ankur töötab mõlemat pidi.

**Tõenäoline:** see on pakkide 398 ja 399 jätk. Seal maksis
ruumiskoor 79 minutit stseeni kohta ja maailmamudel hoidis
kohta järjekorra asemel; siin jookseb geomeetria sama mudeli
peidetud olekust 33 ms kaadri kohta. Register vajab iga
multimodaalse mudeli kõrvale välja, kas geomeetria tuleb
eraldi moodulist või mudeli enda olekust, ja kas
geomeetriline järelevalve mõõdeti ka arutluse kasuna.
Eesti katse oleks sama protokolli haru: eesti
ruumiküsimused voogvideo peal, vastuseajastus ja sügavus
eraldi nimetajatega.

## 2. EpiC: õpetaja ja õpilase mõtlemise vahe ennustab tulemust

| Väli | Väärtus |
|---|---|
| Nimi | Epistemic Contrastive Self-Distillation (EpiC); Yang jt, arXiv 2612.40749, 24.12.2026 |
| Riik | nimetamata kokkuvõttes |
| Tüüp | enesedestilleerimise meetod reasoning-mudelitele, mitte uus baasmudel |
| Arhitektuur | külmutatud mudel kahes kontekstis, kaalutlev ja otsene, moodustab staatilise sihi ilma võrdluslahenduste ja kontrollijateta; teoreetiliselt range kumerus ja ainulaadne optimum ühe õpetaja piirist kaugemal, suletud kujuga siht väldib iteratiivset eemale tõukuvat triivi |
| Skaala | 14 seadistust, 6 mudelit, 3 perekonda, 4 režiimi; mudelite nimed ja suurused kokkuvõttes nimetamata |
| Juurdepääs | paper avalik; kood ja kaalud kokkuvõttes nimetamata |
| Äpid/kasutus | reasoning-i parandamine ilma lahenduste ja kontrollijateta |
| Keeled | nimetamata; eesti keel nimetamata |
| Silt | Fakt (paperi kokkuvõte; arvulisi skoore kokkuvõttes 0, sõltumatu kordus puudub) |

**Fakt:** autorite keskne leid on Epistemic Contrast Law:
õpetaja ja õpilase mõtlemistaseme vahe, mõõdetud enne
treeningut, ennustab tugevalt õpilase tulemust pärast
treeningut. Privileegitud kontekst, näiteks
võrdluslahendus või keskkonna tagasiside, ei paranda
reasoningut usaldusväärselt ja võib seda halvendada;
otsustab mõtlemise kontrast, mitte lahenduse sisu, ja ühe
konteksti destilleerimine jääb õpetaja lae alla. EpiC
parandab baasmudeleid kõigis 14 seadistuses ja ületab
tavalist on-policy enesedestilleerimist autorite mõõtmisel,
võistlusmatemaatikas ka loomuliku mõtlemise baasjoont
ristrežiimi destilleerimisel. Ühtegi arvu kokkuvõttes ei
ole, seega kasu suurus on mõõtmata lugeja jaoks.

**Tõenäoline:** see pöörab õpetajamudelite klassi (pakk 97)
ühe eelduse ümber. Seal oli õpetaja tugevam mudel; siin on
õpetaja sama mudel teises mõtlemisrežiimis ja kasu tuleb
režiimide vahest. Register vajab iga destilleerimise kõrvale
välja, kas õpetaja on teine mudel või sama mudel teises
kontekstis, ja mõtlemistaseme vahe mõõtmise meetodi. Eesti
katse oleks sama protokolli haru: eesti matemaatikaülesanded,
kaalutlev versus otsene kontekst samal avatud mudelil,
vahe mõõdetud enne treeningut.

## 3. ACE: koodi käivitamine häälteenamuse asemel

| Väli | Väärtus |
|---|---|
| Nimi | Anchored Co-Evolution (ACE); Chen jt, arXiv 2612.40227, 24.12.2026 |
| Riik | nimetamata kokkuvõttes |
| Tüüp | enesearengu raamistik reasoning-mudelitele, mitte uus baasmudel |
| Arhitektuur | külmutatud Coder kirjutab iga genereeritud küsimuse jaoks programmi; sama artefakt teeb kolm tööd ilma lisapäringuteta: käivitamise konsensus annab kontrollitud tõeväärtuse sildid, privileegitud sammu ümberkaalumine juhib vahearutlust ja koodi embeddingud hoiavad õppekava mitmekesisust |
| Skaala | 4 selgroogu, 7 matemaatika ja 3 üldise reasoning-u benchmarki; mudelite nimed ja suurused kokkuvõttes nimetamata |
| Juurdepääs | paper avalik; kood ja kaalud kokkuvõttes nimetamata |
| Äpid/kasutus | ise küsimusi genereerivate mudelite treening ilma võrdlusvastusteta |
| Keeled | nimetamata; eesti keel nimetamata |
| Silt | Fakt (paperi kokkuvõte; arvulisi skoore kokkuvõttes 0, sõltumatu kordus puudub) |

**Fakt:** enesearengu meetodid genereerivad oma küsimused ja
neil ei ole võrdlusvastuseid; tavaline asendus on lahendaja
häälteenamus, mis autorite sõnul kukub läbi raskete
piiripealsete küsimuste peal ja treenib mudelit jagatud
vigade peal. ACE asendab häälteenamuse deterministliku
koodi käivitamisega ja saavutab neljal selgrool kõrgeima
keskmise täpsuse seitsmel matemaatika ja kolmel üldise
reasoning-u benchmarkil autorite mõõtmisel, mitme ringi
paranemise ja treeningu kokkuvarisemiseta. Ühtegi
täpsusarvu kokkuvõttes ei ole, seega edu suurus ja ringide
arv on lugejale mõõtmata.

**Tõenäoline:** see on pakkide 386 ja 387 jätk. Seal
paranes kest kaaludeta, aga hajuvus oli tõusust suurem, ja
iga kohtunik eelistas ennast; siin kaob kohtunik üldse ja
asemele tuleb käivitatav programm. Register vajab iga
enesetreeningu kõrvale välja, mis on tõe allikas:
häälteenamus, kontrollija, käivitamine või mõtlemise
kontrast, koos igaühe vealiigiga. Eesti katse oleks sama
protokolli haru: eesti matemaatikaülesanded, mille vastus
tuleb programmi käivitamisest, mitte eesti keele
häälteenamusest.

## Kokkuvõte ja loendus

Loendusmeetod: katmata teemasid 3, uut baasmudelit 1/3,
kaalud väljas 0/3 kokkuvõtete järgi, arvulisi skoore
kokkuvõttes 1/3, sõltumatu skoor 0/3, eesti keel nimetatud
0/3. Ühine joon: ankur otsustab, mitte konsensus.
Geomeetria parandab arutlust, mõtlemise kontrast parandab
õpilast ja käivitamine asendab häälteenamust. Register
vajab iga mudeli ja meetodi kõrvale tõe allika välja koos
selle vealiigiga.

## Allikad

- https://arxiv.org/abs/2612.41456v1
- https://arxiv.org/abs/2612.40749v1
- https://arxiv.org/abs/2612.40227v1
