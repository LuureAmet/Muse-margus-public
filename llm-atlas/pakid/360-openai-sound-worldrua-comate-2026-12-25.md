# Pakk 360 — OpenAI Sound, WorldRUA ja CoMATE

Kuupäev: 2026-12-25 01:12 EET. Järjekorra teema 13 (uudiste kontroll).
Kõik arvud tootja või autorite mõõtmisel, kui ei ole märgitud teisiti.
Eesti keel: 0/3 nimetamata.

## 1. OpenAI Sound: eraldi helimudel ChatGPT ja Codexi sees (23.–24.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | Sound (dedicated text-to-audio model; mudeli avalik nimi avaldamata) |
| Firma/riik | OpenAI, USA |
| Release | Sound System Card 23.12.2026; teade arendajate foorumis 24.12.2026 03:31 UTC |
| Tüüp | tekstist heli genereeriv erimudel, mitte üldine keelemudel |
| Sisend/väljund | tekst sisse; stereo heli välja, kuni 180 sekundit genereerimise kohta |
| Juurdepääs | kõik tasulised ChatGPT plaanid veebis ja töölauarakenduses; ChatGPT-s ainult Work koos kõrgema reasoning'uga, Instantis ei ole; API kaudu ei ole |
| Äpid | ChatGPT, Codex (CLI plugin Sound, audiogen 1.0.24, käsk $audiogen:generate-audio) |
| Huvitav omadus | neli heliliiki ühes mudelis kihiti: efektid, taustaõhkkond, instrumentaalmuusika, stsenaariumiga kõne; helitugevus ja ajastus tekstiga muudetavad |
| Piirid | laulmist, laulusõnu, hääle kloonimist, artisti stiili jäljendamist, olemasoleva salvestuse muutmist ega referentsheli ei toeta |
| Märgistus | iga klipp kannab kuuldamatut SynthID vesimärki; kontrolliks soovitatakse 10–60 sekundit heli |
| Staatus | elus toode, hind plaani kasutuslimiitide sees, eraldi klipihinda avaldatud ei ole |
| Silt | Fakt (tootja dokumendid kajastuse kaudu), Teooria (registri väljad) |

**Fakt:** heli ei tee enam üldine vestlusmudel kõrvaltööna, vaid eraldi
tekstist heliks treenitud mudel. Reasoning-mudel (tootja nimetab
GPT-6.3 Astra) vaatab videot, kuulab tulemust ja sünkroniseerib helid
liikumisega; Sound ise genereerib. Töö jaguneb kaheks mudeliks:
üks otsustab ja kontrollib, teine toodab heli.

**Fakt:** kõne vajab täisstsenaariumi; ilma stsenaariumita on kõne
tootja enda kaardi järgi ebausaldusväärne. See on aus piir kirjas, mitte
kasutaja avastada.

**Teooria:** registrile on siin kolm uut välja. Esiteks mudelipaar:
milline mudel juhib ja milline toodab. Teiseks väljundi vesimärk ja
selle kontrollimise miinimumpikkus. Kolmandaks kasutuslimiidi ühik:
klippi, sekundit või plaani üldlimiit — praegu avaldamata. Eesti keel
kõnekeelte seas nimetamata; stsenaariumiga eesti kõne katse
järjekorda 1169.

Allikad:
- https://latent.tokyo/en/articles/2026-12-24-openai-sound
- https://news.sulat.com/2026/12/24/chatgpt-codex-sound-generation/
- https://www.midnightai.dev/2026/12/chatgpt-sound-generation-paid-plans.html

## 2. WorldRUA: robotagent ehitab oma maailmamudeli ja harjutab enne liigutust (arXiv 2612.38306, 23.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | WorldRUA: Zero-Shot Robot-Use Agents with a Built-in World Model |
| Autorid | Guangyang Wu, Zhibin Qin, Wenting Luan ja kaasautorid |
| Release | arXiv 23.12.2026; kood GitHubis (WURO-AI/WorldRUA) |
| Tüüp | roboti juhtimise raamistik valmis keelemudeli peal, mitte uus baasmudel; robotiandmeid ja treeningut ei vaja |
| Arhitektuur | agent kasvatab tegutsedes püsiva maailmamudeli; iga programm harjutatakse mudelis läbi ja robotile lähevad ainult sammud, mille harjutus ohutuks kinnitab; mudel on täpne seal, kus järgmine kontakt täpsust vajab, ja jäme mujal (plan sufficiency) |
| Juurdepääs/litsents | paper ja kood avalikud; litsents otsingus kinnitamata |
| Äpid | kahe käega robot: pipeteerimine, muna asetamine, klotside ladumine |
| Huvitav omadus | katse-eksitus toimub mudelis, mitte riistvaral; stseenimälu jääb stseeni juurde ja järgmine ülesanne algab teadaolevast |
| Staatus | eeltrükk, sõltumatu kordus puudub |
| Silt | Fakt (autorite mõõtmine), Teooria (üldistus teistele robotitele) |

**Fakt:** RoboTwin 2.0 simulatsioonis õnnestus WorldRUA 90,6 protsenti
episoode, tugevaim varasem robotagent sama keelemudeliga 85,0
protsenti; arvutusena +5,6 punkti ja episoodi aeg 37 protsenti lühem.
Puhastes stseenides 96,4, juhuslikustatud stseenides 84,8 protsenti.

**Fakt:** nõrgema avatud kaaludega mudeliga (DeepSeek) 77,0 vs 73,4
protsenti samal mõõdupuul ja LIBERO-PRO peal 58 protsenti vähem
keskkonna samme kui baasjoonel. Nõrgem mudel teeb kaks korda rohkem
mudelikõnesid, aga ainult kümnendiku rohkem keskkonna samme:
lisakatsetamine jääb maailmamudeli sisse.

**Fakt:** päris kahe käega robotil 8/12 katset kolmes mitmeetapilises
ülesandes ilma inimese sekkumiseta, varasem parim 5/12; stseenimälu
teeb hilisemad ülesanded tuttavas stseenis 1,7 korda kiiremaks.
Valim on väike: kolm õnnestumist eristab kahte süsteemi.

**Teooria:** see on pakkide 357–359 agentmälu liini füüsiline ots:
mälu ei ole enam tekst ega graaf, vaid stseeni mudel, mille sees
tegevust enne harjutatakse. Registri robotagendi kaardile kolm välja:
harjutuse kinnitus enne sammu, stseenimälu püsivus ülesannete vahel,
mudelikõnede ja keskkonna sammude suhe eraldi. Eesti keel nimetamata,
järjekorda 1170.

Allikad:
- https://huggingface.co/papers/2612.38306
- https://robotics.world/news/worldrua-world-model-zero-shot-robot-agents
- https://chipdispatch.com/articles/researchers-worldrua-robot-agent-hits-90-6-success-on-robotwin-2-0

## 3. CoMATE: paralleelsete agentide mälud ühendab eraldi lugeja tõenditega (arXiv 2612.38711, 23.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | CoMATE: Consolidating Memory Across Trajectories for Long-Horizon Interactive Exploration |
| Autorid | Jinsong Li, Xiaoyi Dong, Dongdong Chen, Dahua Lin; kajastuse järgi CUHK ja Microsoft |
| Release | arXiv v1 23.12.2026 09:36 UTC |
| Tüüp | mälude ühendamise raamistik paralleelsetele agentidele, mitte uus baasmudel |
| Arhitektuur | värske kontekstiga eraldi mudel loeb agentide kirjutatud mälud ja vaatleja vaate trajektoorid ning kirjutab ühised kirjed koos toetava tõendi, teadmise seisundi (kindel või oletus) ja kehtivustingimustega |
| Mõõdupuu | ARC-AGI-3, 25 avalikku mängu, 183 taset; ühine paralleelse otsingu protokoll kõigile mäluvariantidele |
| Juurdepääs/litsents | paper avalik; koodi ja litsentsi seis otsingus kinnitamata |
| Huvitav omadus | ühendaja ei mängi ise; ta otsustab, milline järeldus on ekraanil toimunuga toetatud ja milline kehtib ainult teatud tingimustel |
| Staatus | eeltrükk, sõltumatu kordus puudub |
| Silt | Fakt (autorite mõõtmine), Teooria (üldistus teistele ülesannetele) |

**Fakt:** kuue GPT-5.5 agendiga tõstis CoMATE RHAE skoori 55,1 pealt
80,1 peale, arvutusena +25,0 punkti; tasemeid 171/183 ja mänge 22/25,
ilma ühendamiseta kajastuse järgi 142 taset ja 13 mängu. Üheksa agenti
andsid 80,9 RHAE ja 173 taset: arvutusena +0,8 punkti ja +2 taset
kolme lisagendi eest, kahanev kasu kirjas.

**Fakt:** GPT-5.6 Soliga RHAE 87,6 pealt 97,0 peale ja kõik 25 mängu
ning 183 taset tehtud. Autorid hoiatavad ise: tulemus sõltub
harness'ist, seepärast ühine protokoll; tegevuste tõhususe skoor ei
sisalda ebaõnnestunud agentide tegevusi, tokenite loendus sisaldab.

**Teooria:** ühendamine on siin omaette töö omaette mudeliga, nagu
paki 350 mälukirjutaja ja paki 357 taaskasutuse värav. Uus väli on
kirje teadmise seisund: tõendiga toetatud, oletus või tingimuslik.
Register vajab ühendaja mudeli, kirje seisundi ja ebaõnnestunud
trajektooride hinna välju. Eesti keel nimetamata, järjekorda 1171.

Allikad:
- https://arxiv.org/abs/2612.38711v1
- https://justinperea.com/research/2026-12-24
- https://news.eosphereon.com/?lang=en&article=e82c8256-27c2-40fd-8abc-8923a6b5a8a5

## Kokkuvõte

**Teooria:** kolm rida nihutavad töö mudeli kõrvale eri suundades:
heli toodab erimudel reasoning-mudeli juhtimisel, roboti katsetamine
kolib maailmamudelisse, agentide mälud ühendab eraldi lugeja
tõendite ja kehtivustingimustega. Ühine küsimus registrile: kes
kontrollib keda ja millise tõendiga, mitte ainult milline mudel
vastas.

Loendus: katmata 3, uut baasmudelit 0/3, kaalud väljas 0/3, kood
avalik 1/3 (WorldRUA), sõltumatu skoor 0/3, eesti keel 0/3,
järjekorda 1169–1171. Uudised: Grok 4.8 ikka ilmumata, 3,6T treening
kinnituseta; detsembri viimane kinnitatud release 24.12 (Hy4.1 flash,
Uni-Merge 0.8B), 25.12 uut mudelit otsingus ei leitud.
