# Pakk 329 — MotionBrain 1.0 õpib pilvemudelilt mentorina, DexWAM õpib 50 000 tunnist inimvideo pealt

Valmis 2026-12-24 01:57 EET. Järjekorra teema 13 (värsked huvitava
omadusega mudelid ja kasutused). Kaks 23.12 uudisterida, üks ühine
küsimus: **kust saab robot oma oskuse, kui pilvemudel on liiga aeglane
ja roboti demonstratsioonid liiga kallid**. MotionBrain vastab:
pilvemudel õpetab, seadmepoolne mudel destilleerib oskuse endale ja
pilv jääb järjest vähemaks. DexWAM vastab: inimeste egotsentriline
video õpetab, roboti enda demonstratsioone on vaja ainult viimaseks
kohanduseks. Üks on toote teade ilma kaaludeta, teine paper kaaludega.
Sildid: Fakt / Tõenäoline / Teooria täpselt. Arvutused on märgitud
sõnaga "arvutusena".

## 1. MotionBrain 1.0: mentor, mitte juht

**Fakt:** Moushen Intelligence (眸深智能, Shanghai; inglise kajastuses
ka Motion Brain / Moshine) teatas 23.12.2026 kehastatud mudelist
MotionBrain 1.0 kahes versioonis. Hybrid: autonoomne juhtimine
robotil, pilve suur mudel annab vajadusel juhiseid. Edge: kõik
robotil, töötab ka võrgu kadudes. Arhitektuuri nimi on CoE-STA,
mis tootja sõnul ühendab tunnetuse ja juhtimise ühes mudelis
plaanija-plus-kontrolleri virna asemel. Parameetrite arvu, kaale,
litsentsi, hinda ega nimetatud klienti teates ei ole.

| Väli | MotionBrain 1.0 Hybrid / Edge |
|---|---|
| Firma / riik | Moushen Intelligence, Shanghai, Hiina; asutatud 2025 |
| Release | 23.12.2026 teade; kaale ega API-t avaldatud ei ole |
| Tüüp | kehastatud (embodied) juhtimismudel, kaks juurutusversiooni |
| Arhitektuur | CoE-STA, tunnetus ja juhtimine ühes; Mentor Mode + G-RSI destillatsioon |
| Parameetrid | avaldamata |
| Juhtimisviivitus | 4,0–6,5 ms seadmel ehk arvutusena 154–250 Hz, tootja mõõtmine |
| Pilvetokenid | Hybrid keskmiselt 223 episoodi kohta, tootja simulatsioon |
| Juurdepääs | kinnine toode; hind ja klient nimetamata |
| Eesti keel | nimetamata |

**Fakt (tootja mõõtmine, 9 ülesannet reaalsimulatsioonis):**
baasjoon PureRUA-Direct pani GPT-6.3 Astra Ultra otse juhtimisahelasse:
keskmiselt 24 726 pilvetokenit episoodi kohta ja õnnestumine 11,1
protsenti. Hierarhiline System 2–1–0 (Astra + pi + WBC) kulutas
34 251 tokenit. MotionBrain 1.0-Hybrid kulutas 223 tokenit ehk
arvutusena 0,90 protsenti PureRUA-Directi omast ja 153,6 korda vähem
kui System 2–1–0, õnnestumine 100 protsenti. Edge samuti 100
protsenti, füüsiline skoor 99,8/100, null pilvekutset. Tootja ise
märgib, et viivitusarvud mõõdavad eri lähenemistel juhtimise eri
etappe, seega pealkirja 286x viivitusvahe ei ole üks mõõdetud suhe
ühel etapil.

**Fakt (kiiruse katse):** RUABenchi valitud ülesanded neljal kiirusel
offline kuni 1x reaalajas. Mõlemad MotionBrain versioonid hoidsid 100
protsenti kõigil kiirustel, füüsiline skoor Edge 99,5 ja Hybrid 98,0.
PureRUA-CodeCelli skoor langes 89,8 pealt 26,5 peale ehk tootja
arvutusena -70,5 protsenti; System 2–1–0 langes 94,5 pealt 54,0 peale
ja õnnestumine 100 pealt 33 protsendi peale. See on selle paki
tugevaim tehniline punkt: pilvemudel ahelas ei ole lihtsalt kallis,
reaalajas ta laguneb, sest maailm ei oota.

**Fakt (Mentor Mode / G-RSI):** üldmudelid on mentorid, seadme mudel
destilleerib nende juhised oma oskusteks koos oma füüsilise
kogemusega. Tootja katses: Edge pärast esimest õppimisringi 75
protsenti õnnestumist ja skoor 85,4; pärast teist ringi 100 protsenti
ja 99,8 ilma pilvekutseteta; kolmandas ringis tulemus püsis. Hybrid
pilvekutsed langesid 2,00 pealt 1,12 peale episoodi kohta ja tokenid
486 pealt 208 peale kolme ringiga. Mentor võib tootja sõnul olla
avatud või kinnine mudel, vaja on ainult tema ülesande soorituse
andmeid; iga ülesande jaoks saab valida parima mentori.

**Teooria:** see on õpetajamudelite klassi (pakk 97) kehastatud
variant, aga üks erinevus on uus: õpetaja ei ole üks mudel ühe
treeningu jaoks, vaid vahetuv mentorite parv, ja õpilane elab
seadmel edasi pärast õpetaja lahkumist. Registrisse kuulub väli
"mentori kutsed episoodi kohta ringide kaupa" — see on arv, mis
näitab, kas autonoomia kasvab või on Hybrid lihtsalt odavam pilve
kasutus. Piir: 9 ülesannet tootja valikul ja tootja simulatsioonis,
päris roboti õnnestumismäära teates ei ole, sõltumatut kordust ei ole.

## 2. DexWAM: inimvideo enne robotit

**Fakt:** DexWAM (Tsinghua Ülikool + ShengShu) on osavate käte
alusmudel: paper arXiv:2612.09718 ilmus 06.12.2026, 23.12 kajastus
esitab selle väljalaskena, kaalud ja järelkoolituse kood on avaldatud
(GitHub MIT, kaalud Hugging Face'il). See on detsembri korduv muster
(pakid 286, 287, 305, 306): uudise kuupäev on kajastuse, mitte
mudeli sünni kuupäev; siin arvutusena 17 päeva paperist kajastuseni.

| Väli | DexWAM |
|---|---|
| Firma / riik | Tsinghua Ülikool + ShengShu, Hiina |
| Release | paper 06.12.2026; kaalud ja kood avaldatud, kajastus 23.12 |
| Tüüp | world action model (WAM), kahe käe osav manipuleerimine |
| Arhitektuur | Mixture-of-Transformers: 5,00B videoekspert (Wan2.2-TI2V-5B pealt) + 1,02B tegevusekspert, asümmeetriline tähelepanumask |
| Parameetrid | 6,02B kokku; videoekspert arvutusena 83,1 protsenti |
| Tegevusruum | 67-mõõtmeline: randme deltad, 20-DoF sõrmenurgad mõlemale käele, 9-D kaamera juurdekasv |
| Treening | üle 50 000 tunni egotsentrilist inimvideot, 8 domeeni; kolm etappi |
| Juurdepääs | kood MIT, kaalud HF-il; andmestiku avaldamine nimetamata |
| Eesti keel | nimetamata; keeleannotatsioon Qwen3.7-plus abil |

**Fakt (retsept):** neli andmepuhastuse sammu (filtreerimine,
näpistusteadlik ümbersuunamine Wuji2 käele, järelfiltreerimine,
Qwen3.7-plus hierarhiline keeleannotatsioon kolme tasemega), siis
kolm treeningetappi: ainult inimvideo, inimvideo + tegevus koos,
ainult roboti demonstratsioonid (150 ülesande kohta). Vahepealset
kehadevahelist keskkoolitust ei ole — see on väite tuum. Kaamera
liikumine on tegevusruumi sees eraldi 9 mõõtmega, et pea pööramine
ei segaks käe ja eseme dünaamikat.

**Fakt (autorite mõõtmine, päris robot):** kahekäeline Tianji Gento
Luna, kaks 20-DoF Wuji2 kätt, 20 katset ülesande kohta, viis
ülesannet. DexWAM keskmine õnnestumine 74,0 protsenti, OpenWAM-alpha
23,0, pi0.5 9,0 ja enda ilma inim-eeltreeninguta baasjoon 16,0.
Ehk inim-eeltreening annab arvutusena +58,0 punkti ja 4,63 korda
baasjoone vastu samal robotil ja samade demonstratsioonidega.
Jaotusest väljas (OOD) keskmine 53,3 protsenti versus 11,7 ja 5,0.
50 roboti demonstratsiooniga eeltreenitud mudel võidab 150
demonstratsiooniga eeltreenimata mudelit — demonstratsioonide vajadus
langeb arvutusena kolmandikuni nendes ülesannetes.

**Fakt (piirid):** üks robotiplatvorm, 20 katset ülesande kohta,
puutetundlikkust ei ole ei andmetes ega robotil, 50 000 tunni
kasutatav osa pärast filtreerimist on avaldamata ja annotatsiooni
kvaliteet mõõtmata. Üks RTX 5090, 10 müra eemaldamise sammu, umbes
2,92 s tegevusploki kohta — see ei ole 154–250 Hz juhtimine, vaid
plokikaupa planeerimine, mida RTC õmblus siledaks teeb.

## 3. Kaks teed ühe laua peal

| Mõõde | MotionBrain 1.0 | DexWAM |
|---|---|---|
| Õpetaja | pilve üldmudelid mentorina | inimeste egotsentriline video |
| Õpilane | seadme juhtimismudel, õpib edasi | 6,02B WAM, järelkoolitus robotil |
| Pilv pärast õppimist | Edge null kutset, Hybrid langev | serveerimine kohalik, üks GPU |
| Juhtimissagedus | 154–250 Hz väide, tootja mõõtmine | plokk umbes 2,92 s, autorite teade |
| Tõend | 9 ülesannet tootja simulatsioonis | 5 ülesannet päris robotil, 20 katset |
| Kaalud | ei ole | on, kood MIT |
| Sõltumatu skoor | ei ole | ei ole |

**Teooria:** mõlemad ütlevad sama asja eri sõnadega: suur mudel ei
kuulu juhtimisahelasse, ta kuulub õpetaja rolli, ja oskus peab
elama seadmel. Erinevus on õpetaja liik: MotionBraini mentor on
teine mudel, DexWAMi mentor on inimese käsi videos. Register vajab
kehastatud mudeli kaardile kolme uut välja: õpetaja liik
(mudel/inimvideo/teleoperatsioon), õpetaja kutsed või
demonstratsioonid oskuse kohta pärast õppimist, ja juhtimise
etapp, mida viivitusarv mõõdab. Ilma viimaseta on 286x pealkiri ja
2,92 s plokk võrreldamatud arvud samas tabelis.

## Loendus

Loendusmeetod: 23.12 uudisteridadest katmata read, mis ei korda
pakkide 317–328 sisu. Kaks rida. Kaalud 1/2, litsents kinnitatud
1/2 (DexWAM kood MIT), toote teade ilma kaaludeta 1/2, päris roboti
mõõtmine 1/2, ainult simulatsioon 1/2, sõltumatu skoor 0/2, eesti
keel 0/2. Uudiste kontroll: Grok 4.8 ikka ilmumata, 3,6T treening
lubatud täna 24.12, kinnituseta; SenseNova-Decision-4B GGUF Q8
lubatud täna 24.12 (pakk 317 järjekord 1027).

## Allikad

- RobotHOT, MotionBrain 1.0: https://www.robothot.com/chinas-embodied-ai-breakthrough-motionbrain-1-0-debuts-using-just-1-of-the-cloud-tokens-with-a-286x-latency-gap
- The Robot Daily, MotionBrain 1.0: https://therobotdaily.com/motionbrain-10-edge-model-100-percent-simulation-tasks
- DexWAM paper: https://arxiv.org/abs/2612.09718
- DexWAM paperi märkmed: https://davidlxu.github.io/posts/2026/12/dexwam-paper-notes/
- DexWAM kajastus 23.12: https://todayforai.com/en/items/art-85244db8-f94
- Ajajoon 23.–24.12: https://whatshot.top/en/ai-timeline?scope=all
