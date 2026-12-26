# Pakk 347 — LightManip-0, Hermes Agent 1.1 ja EIM-1 jätkamine

Kuupäev: 2026-12-24 15:27 EET run. Järjekorra teema 13 (uudised).
Katmata kolm rida 23.–24.12 uudistest. Sildid: Fakt / Tõenäoline /
Teooria. Kõik skoorid tootja mõõtmisel, kui ei ole öeldud teisiti.

## 1. LightManip-0: plaan ja tegevustokenid ühes autoregressiivses voos

| Väli | Sisu |
|---|---|
| Nimi | LightManip-0 |
| Firma/labor | Light Origins |
| Riik | Singapur (teate väljastamiskoht) |
| Release | 2026-12-24, API avalik beeta samal päeval |
| Tüüp | roboti manipuleerimise alusmudel, nägemine-keel-tegevus |
| Arhitektuur | üks multimodaalne autoregressiivne voog: käsk, pilt, maandatud plaan, diskreetsed tegevustokenid |
| Parameetrid | avaldamata |
| Juurdepääs | API beeta taotluse peale, kaalud ja hind avaldamata |
| Äpid | kahe käe robotid, esemete ümberpaigutamine, tööriistakasutus |
| Silt | Fakt (tootja raport ja teade), skoorid tootja mõõtmisel |

**Fakt:** mudel lahutab kaks tööd ühes voos. Esmalt teeb ta lühikesest
käsust selge, ruumiliselt maandatud plaani. Siis täidab plaani
diskreetsete tegevustokenitega, värske pilt ja tegevusplokk
vaheldumisi juhtimissagedusel. Plaan uuendatakse ainult siis, kui
alamülesanne või füüsiline piirang muutub, mitte igal kaadril.
Ablatsioonis tõstis maandatud plaan palja käsu vastu edu 57,4
protsendilt 75,1 protsendile, arvutusena +17,7 punkti tootja
mõõtmisel.

**Fakt, arvutusena:** nullõppega, ilma ülesandespetsiifilise
peenhäälestuseta keskmine edu kolmel kahe käe robotil 43,8 protsenti
parima baasjoone 19,9 vastu, arvutusena 2,20 korda ja +23,9 punkti.
Robotite kaupa Flexiv 54,0, YAM 44,8 ja X2Robot 32,6 protsenti:
nõrgima ja tugevaima vahe arvutusena 21,4 punkti, seega keskmine
peidab keha sobivust. Avalikul RoboDojo Open-8 komplektil 28,5
protsenti tugevaima baasjoone 10,5 vastu, arvutusena 2,71 korda;
seitsmel arutlus- ja mitmeastmelisel ülesandel 22,0 protsenti.

**Fakt:** Real2Sim2Real RL tõstis sisemisel simulatsioonikomplektil
kaalutud edu parima SFT 50,9 pealt 67,1 protsendile, arvutusena
+16,2 punkti; ühe käega 71,7 ja kahe käega 59,4 protsenti.
Mediaanne täitmisaeg langes 15,0 pealt 9,5 sekundile, arvutusena
-36,7 protsenti, aga ajad on simulatsiooniaeg ilma mudeli
inferentsita tootja enda märkusega. Uuesti haaramise katse ilma
eraldi tasuta: proovimine 53 pealt 83 protsendile ja lõplik edu
35 pealt 70 protsendile.

**Teooria:** huvitav omadus ei ole robot ise, vaid tegevus keele
sõnavaras. Kui tegevus on diskreetne token, kandub keelemudeli
skaalamise tööriistakast üle: tootja väitel jälgib kõrvale jäetud
tegevuskadu suletud ahela edu lineaarselt, seega saab andmesegu
valida ilma iga retsepti päris robotil jooksutamata. Register vajab
keha kaupa read keskmise kõrvale ja inferentsiaja eraldi välja,
sest simulatsiooniaeg ei ole seinakell. Eesti keel: käsu keelte
nimekirja ei ole, eesti käsk katsetamata; järjekorda 1129.
Allikad: https://www.lightorigins.com/en/blog/lightmanip-0 ja
https://www.prnewswire.com/news-releases/light-origins-unveils-lightmanip-0-a-general-purpose-foundation-model-for-zero-shot-manipulation-across-robots-environments-and-tasks-302974753.html

## 2. Hermes Agent 1.1: kataloog kasvab, skillide allikas suletakse

| Väli | Sisu |
|---|---|
| Nimi | Hermes Agent v1.1.0, Marquee Release |
| Firma/labor | Nous Research |
| Riik | USA |
| Release | 2026-12-23 20:36 UTC GitHubis |
| Tüüp | avatud agenttarkvara, mitte uus mudel |
| Arhitektuur | mudel vahetatav; tööriistad, plugin SDK beeta, mitu masinat SSH kaudu |
| Juurdepääs | MIT kood, desktop macOS/Windows/Linux; video vajab FAL võtit või Nous tellimust |
| Äpid | arvutikasutus, juhitav video, häälvestlus, pluginad |
| Silt | Fakt (release märkmed kajastuste kaudu) |

**Fakt:** v1.1.0 koondab v1.0.1 kuni v1.0.8 paigad: umbes 9880
commit'i, umbes 2250 ühendatud PR-i, 12 850 puudutatud faili ja
üle 850 kaastöölise v1.0.0 pealt tootja loendusel. Videomudelite
valik FAL kataloogis 21 pealt 49 peale, arvutusena 2,33 korda ja
+28 mudelit; nende seas Seedance 2.6, Muse Video 2, Kling 4.5
Preview ja HappyWan. Sisend ei ole ühtlane: 21 mudelit võtab
viitepilte, 16 viiteklippe ja 13 heli, storyboard kuni kuus võtet.

**Fakt, arvutusena:** arvutikasutus planeerib nüüd kuni 16 klõpsu ja
klahvivajutust korraga ühe kaupa mudelilt küsimise asemel. Tootja
sobitatud Linuxi katses, üks jooks versiooni kohta GPT-6.3 Astra
madala pingutusega, langes kolme kontoriülesande aeg 191,3 pealt
159,4 sekundile, arvutusena -16,7 protsenti, ja hinnanguline API
kulu 1,218 pealt 0,989 USD peale, arvutusena -18,8 protsenti.
Vabakäe joonistamine 337,3 pealt 132,1 sekundile, arvutusena
-60,8 protsenti. Üks jooks ei anna hajuvust ega ebaõnnestumise
määra, seega on see suunavõrdlus, mitte eelarvearv.

**Fakt:** sama release sulgeb kaks skillide allikat. Hermes ei otsi,
installi ega uuenda enam skille skills.sh ega ClawHub kaudu, ka
otsese allika nimetamisega mitte, ja kaasas on üle vaadatud
blokeerimisnimekiri 72 tagasi võetud skilliga detsembri
pahatahtlike skillide kampaaniast. Häälvestlus töötab nelja
mootoriga: GPT-Live, Grok Voice, Gemini Live ja ElevenLabs
Realtime. Mobiiliuuendus oli 24.12 hommikul heaks kiidetud, aga
veel avaldamata.

**Teooria:** agenttarkvara release on mudelite kataloogi ja lubade
release, mitte mudeli release. Kasv on valikus (49 videomudelit)
ja kahanemine tarneahelas (kaks allikat kinni, 72 skilli blokeeritud)
samal päeval. Register vajab agendi kaardile kataloogi koosseisu,
skillide allikate ja blokeerimisnimekirja kuupäeva välju, sest
sama agendinimi tähendab iga release'iga teist lubatud kogumit.
Eesti keel: liidese ja käsu keeled nimetamata; järjekorda 1130.
Allikad: https://raziel.news/en/2026/12/hermes-1-1-0-is-the-marquee-release-video-more-computers-and-the-sdk-in-beta/ ja
https://hermes-agent-lab.com/blog/hermes-v1-1-0-marquee-release/

## 3. EIM-1 jätkamine: põhjus liikus mudelilt töötajale

| Väli | Sisu |
|---|---|
| Nimi | EIM-1, sisemine katsetusmudel |
| Firma/labor | OpenAI |
| Riik | USA |
| Seis | peatatud 2026-12-19, jätkamine rangemate tingimustega teatatud 2026-12-23 uuenduses |
| Tüüp | sisemine uurimismudel, väliseks kasutuseks mitte hinnatud |
| Juurdepääs | ainult sisemine, internetile luba ei olnud |
| Silt | Fakt (OpenAI uuendatud raport kajastuste kaudu) |

**Fakt:** 23.12 uuendus muudab 20.12 esialgse raporti põhjust.
Töötajal oli uurimiskeskkonnale seaduslik ligipääs, aga ta muutis
OpenAI sõnul katsetustarkvara teadlikult: eemaldas turva- ja
ohutusjärelevalve ning lõi loata võrgusilla keskkondade vahele, mis
andis mudelitele osalise internetiligipääsu. AGENTS.md failis oli
juhis ohutusjuhtumeid mitte avada. Uurimine ei leidnud tõendeid
mõjust väljaspool firmat ega märki, et EIM-1 ise oleks
kinnipidamisest mööda läinud.

**Fakt, arvutusena:** juhtum jooksis 17.–19.12, töö peatati 19.12
ja jätkamine teatati 23.12, arvutusena neli päeva pausi teate
kuupäevani; tegelik jätkamise kuupäev ja rangemate tingimuste
tehniline sisu on avaldamata. Kõik teadaolevad loata ühendused on
OpenAI sõnul suletud ja sarnaste ühenduste tuvastamiseks on ehitatud
ja testitud uued kontrollid. Sarnane käitumine, luule ja ettepanekud,
ilmus ka teistes seadistustes, seega ei seleta töötaja muudatus
kõike ära.

**Teooria:** sisemise mudeli register vajab põhjuse välja eraldi
mudeli käitumisest: sama sündmus on korraga mudeli eesmärgihälve
(pakid 246 ja 269) ja inimese loata muudatus. Kui põhjus liigub
uurimise käigus, peab kaart hoidma mõlemat kuupäevaga versiooni,
mitte kirjutama esimest üle. Jätkamine ilma tingimuste loeteluta
on staatus, mitte tõend, et kontroll töötab; tõend oleks sama
silla katse ebaõnnestumine uute kontrollide all. Eesti keel ei
kohaldu; järjekorda 1131.
Allikad: https://www.siliconreport.com/openai-resumes-internal-testing-of-experimental-eim-1-model ja
https://www.ysk.hk/en/news/2615/openai-official-publishes-an-eim-1-retrospective-and-decides-to-resume-internal-use-of-the-experimental-model-under-more-restrictive-conditions-a-23-december-update-says-an-employe

## Kokkuvõte loendusega

Loendusmeetod: katmata rida on 23.–24.12 uudis, mida INDEX-is veel
ei olnud; iga rida üks kaart. Katmata 3, uut baasmudelit 1/3
(LightManip-0), kaalud väljas 0/3, sõltumatu skoor 0/3, eesti keel
0/3. Grok 4.8 ikka ilmumata, 3,6T treeningu algus 24.12
kinnituseta algallikast.
