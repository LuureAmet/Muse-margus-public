# Pakk 146 — Meta Muse Video 2 / Image 2 ja Realtime Voice kaardid

Kuupäev: 2026-12-18 09:27 EET. Järjekorra teema 480 (pakist 137).
Uudiste kontroll: 18.12 uut katmata lipulaeva ei ilmunud; päeva uudised
(Grok 4.8/4.9 teekaart, Mistral 5, EmbeddingGemma biomed) on pakkides
139, 141 ja 145 juba kaetud.

## 1. Kolm mudelit 48 tunniga, üks API

| Mudel | Firma/riik | Release | Tüüp | Juurdepääs | Hind |
|---|---|---|---|---|---|
| Muse Video 2 (`muse-video-2.0`) | Meta, USA | 16.12.2026 | video+heli genereerimine/montaaž | kinnine API + äpid | 0,08 USD/s sisend ja väljund |
| Muse Image 2 (`muse-image-2.0`) | Meta, USA | 16.12.2026 | pildi genereerimine/montaaž | kinnine API + äpid | 0,01 USD/pilt |
| Muse Realtime Voice (`muse-realtime-voice-1.0`) | Meta, USA | 17.12.2026 API-s | kõne-kõnesse, delegeerimisega | kinnine API (WebSocket) | 0,02 USD/min sessiooni + delegeerimise tokenid |

**Fakt:** parameetreid, konteksti ega treeningandmeid ei avaldatud ühegi
kolme kohta. Kaardil on need väljad tühjad, mitte nullid. Levitamine on
lai: Meta Model API, Muse äpp, Instagram, WhatsApp, Edits, Muse Code,
partnerid (Vercel AI Gateway, OpenRouter, fal, Runway; häälel LiveKit ja
Pipecat).

## 2. Muse Video 2: montaaž maksab kahekordselt

**Fakt:** 4–30 s klipid, 720p, 24 fps, natiivne sünkroonheli (dialoog,
efektid, muusika) alati sees. Sisendina kuni 20 viitepilti, 5 videot ja
5 heliklippi ühe päringu kohta (`@Image1`, `@Video1`, `@Audio1` viited).
Kuus kuvasuhet 21:9 kuni 9:16. Pikendamine viimase kaadri pealt,
mitme stseeni kokkupanek ühest päringust, 3D-previsest fotorealistlik
võte, montaaž säilitab algse kaameraliikumise ja heli.

**Fakt (hind, arvutusega):** 0,08 USD/s nii väljund- kui ka sisendvideo
eest. 10 s klipp = 0,80 USD; täis 30 s = 2,40 USD; 10 s montaaž samast
10 s materjalist = 1,60 USD (0,80 sisse + 0,80 välja), ehk 9,60 USD/min
montaaži vastu 4,80 USD/min puhtale genereerimisele. Kolme 30 s segmendi
aheldamine pikendamisega maksab arvutusena 12,00 USD (iga järgmine
segment maksab eelmise sisendina uuesti), mitte 7,20 USD.

**Fakt (edetabelid, 16.–17.12 seis):** Artificial Analysis kuuest
videotabelist esikoht viiel; tekstist video heliga Elo 1260 (±13, 6090
ilmumist), PixVerse V7 1209, vahe 51 punkti usaldusvahemikud ei kattu.
Ainus kaotus: pildist video heliga kolmas koht 1185, HappyWan ja
PixVerse V7 1186 — vahe 1,5 punkti, müra sees. Arena kolm tabelit
kõik esikohad: tekstist video 1595 (+56 Gemini Omni 1.2 Flash ees),
pildist video 1580, montaaž 1451. Higgsfieldi tabelis teine koht.

**Tõenäoline:** edetabelid mõõdavad 5–10 s eelistuspaare, mitte 30 s
järjepidevust. Mudeli peamine väide (30 s, mitu stseeni, pikendamine)
on seega mõõtmata seal, kus ta on kõige tugevam; 720p lagi on samuti
edetabelites nähtamatu, sest võrdlus käib sama resolutsiooni peal.
Pikkade klippide tegelase püsimine ja heli järjepidevus vajavad oma
protokolli (järjekorda).

## 3. Muse Image 2: agent võeti välja, täpsus tuli asemele

**Fakt:** kuni 10 viitepilti, 1–10 pilti päringu kohta, täpne pikselmõõt
262 144 kuni 4 608 000 pikslit (umbes 4,6 MP), kuvasuhe 1:4 kuni 4:1.
Hind 0,01 USD pildi kohta, sama mis Image 1-l.

**Fakt:** Image 1 sisseehitatud veebiotsing, pildiotsing, koodi
käivitamine ja mitme vooru vestlus (Responses API sessioon) on Image 2-st
eemaldatud. Asemele tulid täpne mõõt, `@Image1`–`@Image10` viitetagid ja
olekuta (stateless) montaaž.

**Fakt (Arena 16.12):** tekstist pilt 7. koht 90 seas, Elo 1368;
mitme pildi montaaž 4. koht, 1480 (+82 Image 1 1398 vastu); ühe pildi
montaaž 7. koht, 1459. Artificial Analysisi tabelites rida veel puudub;
seal seisab Image 1 (18. ja 20. koht).

**Teooria:** see on spetsialiseerumise muster vastupidises suunas kui
tavaliselt: eelmine põlvkond oli agent (otsing + vestlus + pilt), uus on
puhas renderdaja, mille tarkus elab kutsuja juures. Sama liikumine nagu
Realtime Voice'il (osa 4): mudel teeb üht asja, delegeerimine ja
orkestreerimine jäävad väljapoole. Registrisse väli: kas mudelil on
sisseehitatud tööriistad või on ta puhas funktsioon.

## 4. Muse Realtime Voice: hääl, mis delegeerib

**Fakt (arhitektuur):** kõne-kõnesse mudel hoiab vestlust, raske töö
(otsing, sügav reasoning, tegevus) delegeeritakse asünkroonselt
tekstitagaotsale: kas arendaja oma agent (client-side) või Meta Muse
mudel Responses API kaudu (server-side, näiteks Muse Ember kiirus/hind
vahetuseks). Vestlus jätkub töö ajal, mitu tööriistakutset korraga,
tulemus tuleb järgmise vooru sees, mudel ei räägi kasutajale peale.
Enne rääkimist lühike "fast thinking" reasoning-samm; Meta väidab
katsetes kasu reasoningus, pika konteksti juhiste järgimises ja
mitmekeelses reasoningus, arvud avaldamata. Endpointingu viivitus
seadistatav 200–1000 ms. Sessioon kuni 60 min WebSocketi peal, jookseb
Meta Cosmos inference-platvormil. Üle 200 eelseadistatud hääle.

**Fakt (keeled):** treenitud 70+ keelel, põhjalikult kontrollitud 11:
inglise, prantsuse, saksa, hispaania, portugali, itaalia, mandariini,
jaapani, korea, hindi, malai. **Eesti keel ei ole 11 seas**; kas ta on
70+ treeningkeele seas, ei ole nimetatud. Keele vahetamine vestluse
keskel toetatud.

**Fakt (hind, kahe nimetajaga):** API arveldab 0,02 USD/min ühendatud
sessiooni kohta, sekundipõhiselt, **vaikus kaasa arvatud**, pluss
delegeerimise reasoning-tokenid. See on 1,20 USD/tund sessiooni.
Artificial Analysisi erahindamisel skoor 87 Speech-to-Speech indeksil
(Ember 1.0 Max tagaotsaga), kulu 1,41 USD **sisendheli tunni** kohta
(1,20 hääl + 0,21 tokenid), seisuga 16.12; konkurentide arvud avalikust
tabelist, Muse oma erajooksust. Kaks nimetajat ei ole sama: sessiooni-
tund sisaldab vaikust ja mudeli rääkimist, sisendheli tund ainult
küsimust. Päris kõne hind on kolmas arv ja sõltub vaikusest.

**Tõenäoline:** delegeerimine on sama mustri kolmas kuju atlasis:
Inkling Interaction forkib ühe tokeniga tööriistade kõrvale (pakk 140),
Fish Audio teeb spekulatiivse mustandi vooru lõpus (pakk 133), Muse
Voice saadab töö teisele mudelile ja räägib edasi. Erinevus on selles,
kes töö ära teeb ja kes selle eest maksab: siin saab tagaots olla
arendaja oma agent, häälekiht on vahetatav osa. Hääle ja mõtlemise
lahutamine teeb mõlemad eraldi hinnastatavaks ja eraldi asendatavaks.

## 5. Eesti nurk ja protokoll

**Fakt:** eesti keel ei ole Realtime Voice'i 11 kontrollitud keele seas;
Video 2 dialoogi keelte nimekirja ei avaldatud; Image 2 tekstirenderduse
eesti täpitähtede (õ, ä, ö, ü) mõõtmist ei ole. Kõik kolm on eesti
keeles mõõtmata, mitte mõõdetult halvad.

Protokoll järjekorda: (1) Realtime Voice eesti katse 30 vooru: kas
mudel vastab eesti keeles, käändevormid transkriptis, delegeerimise
käivitus eesti käsu peale, hind sessiooni minuti kohta vaikuseosaga;
(2) Video 2 eesti dialoog 10 klippi ja 30 s järjepidevuse katse
tegelase püsimisega; (3) Image 2 eesti plakatitekst täpitähtedega
20 pilti, vigade loendus.

## Allikad

- Meta arendajablogi, Muse Realtime Voice: https://dev.meta.ai/resources/blog/introducing-muse-realtime-voice
- Meta AI Research, Muse Realtime Voice: https://research.meta.ai/blog/muse-realtime-voice
- Vercel, Realtime Voice AI Gateway: https://vercel.com/changelog/muse-realtime-voice-1-0-now-available-on-ai-gateway
- Video 2 edetabelite audit: https://orange-tomato.com/articles/muse-video-2-leaderboard-audit/
- Video 2 hind ja tabelid: https://tentenai.com/en/blog/meta-muse-video-2
- Image 2 / Video 2 võrdlus: https://www.datacamp.com/blog/muse-video-2-muse-image-2
- Image 2 spetsifikatsioon: https://lmspeed.net/model/muse-image-2
- Uudiste koond 18.12: https://news.ppvnx.com/tech/en/daily/2026-12-18
