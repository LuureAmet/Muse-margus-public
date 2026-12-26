# Pakk 24 — Mängude NPC tootmiskaart: saadetud toode versus demo

Kuupäev: 2026-12-14 13:57 EET. Järjekorra teema 2.
Loendusmeetod: "saadetud" = tavamängija sai funktsiooni päris mängus
kasutada, mitte messidemo, suletud playtest ega lühike beeta.
Allikate seis detsember 2026.

## 1. Lühivastus

**Fakt:** Kolme aasta demode järel on elava keelemudeliga NPC
saadetud vaid käputäies mängudes. Üks detsembri 2026 ülevaade
loendab meetodiga "mängija saab päriselt rääkida" seitse:
Whispers from the Star, Where Winds Meet, Suck Up!, Vaudeville,
NARAKA AI-meeskonnakaaslane, inZOI Smart Zoi ja Fortnite'i
ajutine AI Darth Vader. Suured stuudioprojektid — NVIDIA ACE
showcase'id, Ubisoft NEO NPC ja Teammates, Sony lekkinud AI Aloy,
PUBG Ally — on demo, suletud test või kahenädalane beeta.
Allikas: https://kulyug.com/blog/ai-npcs

**Teooria:** NPC ei ole üks toode, vaid kolm eri majandust:
1. pilve-vestlus väikestele NPC-dele (odav tekst, kallis usaldus),
2. pilve-hääl platvormil (Epic maksab, looja ehitab),
3. kohalik väikemudel meeskonnakaaslasele (mängija GPU maksab,
   viivitus väike, tarkus piiratud).
Kes maksab tokeni eest, otsustab arhitektuuri rohkem kui
mudeli kvaliteet.

## 2. Saadetud tooted

| Mäng | Firma / riik | Aeg | Mudel / koht | Mis tegelikult töötab | Silt |
|---|---|---|---|---|---|
| Where Winds Meet | NetEase / Everstone, Hiina | globaalne 2025-11-14 | LLM, pilv; mudel avaldamata | osa kõrval-NPC-sid võtab vaba teksti/hääle, kiindumusmõõdik, kõrvalülesanded; põhilugu käsitsi kirjutatud | Fakt |
| Whispers from the Star | Anuttacon | 2025-08-14 | pilv, mudel avaldamata | kogu mäng ühe tegelasega rääkimine hääl/video/tekst; Steam 81% positiivset 1672 arvustusest (dets 2026 loendus) | Fakt |
| Suck Up! | Proxima / indie | 1.0 2025-10 | OpenAI ChatGPT, pilv | vampiir räägib end majadesse sisse; Steam Mixed 62% | Fakt |
| Vaudeville | Bumblebee | 1.0 2025-11 | pilv, mudel avaldamata | häälega ülekuulamise müsteerium; Steam Mixed 47% | Fakt |
| Fortnite Darth Vader | Epic, USA | 2025-05-16, ajutine | Google Gemini 2.0 Flash + James Earl Jonesi häälemudel, pilv | räägivad NPC matšis; tunnid hiljem vandus, hotfix umbes 30 min | Fakt |
| NARAKA: BLADEPOINT Mobile PC | NetEase, Hiina | 2025-03 | NVIDIA ACE, kohalik inference | AI-meeskonnakaaslane | Fakt |
| inZOI Smart Zoi | Krafton, Lõuna-Korea | early access 2025-03-28 | NVIDIA ACE, Mistral-NeMo-Minitron liin, RTX GPU | eksperimentaalsed tegelased eesmärkide ja reaktsioonidega | Fakt |

Allikad: https://kulyug.com/blog/ai-npcs ;
https://www.okgames.site/ai/ai-npc-dialogue/ ;
https://www.techpowerup.com/330824/nvidia-redefines-game-ai-with-ace-autonomous-game-characters

**Fakt:** Where Winds Meet üle 2 miljoni mängija 24 tunniga
globaalsel käivitusel (tootja/teatajate arv). Mängijad rääkisid
NPC-d kiiresti ülesannetest mööda: sulgudes väljamõeldud tegevus
või NPC viimaste sõnade kordamine küsimusena andis tasu ilma
ülesandeta. Mudel kirjutab sõnad, aga mängukood otsustab tõe —
kui piir on pehme, saab vestlusest lukumuukimine.
Allikas: https://shortfling.com/blog/ai-npcs-and-game-storytelling

**Tõenäoline:** Põhiloo NPC-d jäävad käsitsi kirjutatuks veel
kaua. Saadetud muster on: mudel kõrvaltegelasele, kaaslastele
või ühe tegelase mängule; inimlugu selgrooks. Ühtegi kinnitatud
suurt mängu, mille põhidialoog tuleks mudelilt, allikates ei
leitud — otsingu puudumine ei ole tõestus, et seda pole.

## 3. Demo, beeta, suletud test — mitte toode

| Projekt | Firma | Staatus dets 2026 | Mudel / koht | Märkus |
|---|---|---|---|---|
| Kairos (ramenipood Jin) | NVIDIA + Convai | demo 2023 | ACE: kõne + LLM + Audio2Face | esimene ACE näidis |
| Covert Protocol | NVIDIA + Inworld | demo 2024 | GPT-3.5 + ElevenLabs | ülekuulamisdemo |
| NEO NPC | Ubisoft, Prantsusmaa | prototüüp GDC 2024-03 | Inworld LLM + NVIDIA Audio2Face | kirjanikud defineerivad isiksuse ja "aiad" |
| Teammates (Jaspar, Pablo, Sofia) | Ubisoft | suletud playtest, mõnisada mängijat, 2025-11-21 | oma vahekiht, välised LLM-id (teadetes Gemini) | esimene mängitav GenAI eksperiment; häälekäsklused FPS-is |
| PUBG Ally / Ella | Krafton + NVIDIA | avalik beeta 2026-06-17 kuni 06-30, üks kaart, Arcade | Mistral-NeMo-Minitron 2B kvantiseeritud, kohalik; algteates 8B-128k | inglise/korea/hiina; täislansseerimist ei leitud |
| AI Aloy | Sony | lekkinud sisemine prototüüp 2025-03 | avaldamata | mitte toode |
| Aniimo ACE tegelane | NVIDIA partner | lubatud 2027 algus | ACE | Gamescom 2026 ainus ACE uudis oli kuupäev |

Allikad: https://kulyug.com/blog/ai-npcs ;
https://kurums.com/ai-npcs-co-playable-characters-games/ ;
https://games.thisisdelightful.com/trend/the-rise-of-ai-companions-and-co-playable-npcs

**Fakt:** Ubisoft tegi Teammates meeskonnast 2026-11 eraldi
tütarfirma Motherbrain: fookus mäluga NPC-del ja AI-mängujuhtidel
suurtes maailmades. Väljalaskekuupäeva ega platvormi ei antud.
Allikas: https://telli.sh/blog/ubisoft-motherbrain-npc-memory-gameplay

**Fakt:** PUBG Ally mudeli nimi muutus teel: jaanuar 2025
teates Mistral-Nemo-Minitron-8B-128k-instruct, 2026 beeta
kirjelduses 2B kvantiseeritud versioon, mis mahub koos mänguga
vähemalt 8 GB VRAM-i; 2B mudel ise tootja väitel 1,5 GB VRAM.
Käitumispuu teeb refleksid, LLM aeglasema arutluse.
Allikas: https://kulyug.com/blog/ai-npcs

## 4. Platvormi tee: Fortnite Conversations

**Fakt:** Epic avas 2026-04-16 eksperimentaalselt Conversations
tööriista (varem Persona Device): Fortnite'i loojad annavad
tegelasele LLM-aju Epicu majutatud mudelil, ElevenLabs häältega;
teadetes Google Gemini mudelid. Ainult inglise keel, vanema
luba AI funktsioonidele, Epic väidab et mängija heli ei
salvestata. 2026-07-30 lahkus eksperimentaalsest staadiumist,
loojad saavad saari avaldada. Epic andis 36 oma tegelasele AI
hääled nõustunud näitlejatega.
Allikad: https://kulyug.com/blog/ai-npcs ;
https://games.thisisdelightful.com/trend/the-rise-of-ai-companions-and-co-playable-npcs

**Teooria:** See on suurim samm mitte mudeli, vaid jaotuse
pärast: platvorm maksab tokenid ja kannab filtririski, tuhanded
loojad ehitavad tegelasi. Sama muster nagu kaaslaseäppides
(pakk 23): kaart + platvorm võidab üksiku mängu.

## 5. Kulu mängija kohta — keegi ei avalda oma arvet

**Fakt:** Ükski stuudio ei ole avaldanud oma NPC kulu mängija
kohta ega peaaegu ühtegi otsast-otsani viivituse arvu.
Allikas: https://kulyug.com/blog/ai-npcs

Seega arvutus avalike hindadega, meetod nähtav:

### 5.1 Lühike vahetus (tekst)

Eeldus: 600 tokenit sisse (tegelase kirjeldus + viimased read),
80 tokenit välja. Hinnad kontrollitud 2026-11-24 tootjate
lehtedelt.

| Mudeliklass | Hind 1M tokenit sisse/välja | 1000 vahetust |
|---|---|---|
| väikseimad (gpt-5-nano, gpt-6-luna, Claude Haiku 5.5, gemini flash-lite) | 0,05–0,25 / 0,40–1,50 USD | umbes 0,06–0,27 USD |
| keskmine (Claude Sonnet 5.5, gpt-6.2-sol) | 2 / 10 USD | umbes 2,00 USD |

Allikas: https://playtested.guide/make-games/guides/ai-npcs-and-dialogue/

### 5.2 Pikk vestlus (ajalugu kasvab)

Eeldus: 10 vestlust kuus, 20 rida vestluses, tegelase leht
1000 tokenit, iga vahetus lisab 560 tokenit ajalugu, vastus
267 tokenit. Kokku mängija kohta kuus 1 264 000 sissetokenit
ja 53 400 väljatokenit. Hinnad 2026-12-04.

| Mudel | Mängija / kuu | 1000 mängijat | 100 000 mängijat |
|---|---|---|---|
| gpt-6-luna 0,10/0,50 | 0,15 USD | 153 USD | 15 310 USD |
| deepseek-flash 0,15/0,60 | 0,22 USD | 222 USD | 22 164 USD |
| gpt-6.2-sol 2/10 | 3,06 USD | 3062 USD | 306 200 USD |

Allikas: https://yumina.io/blog/llm-in-your-game-who-pays

**Fakt arvutusest:** 20. rida loeb umbes 12 korda rohkem kui
1. rida; lugemine on üle 80% arvest. Mudelivalik muudab arve
20 korda sama mängu juures. Hääl lisab STT ja TTS kulu, mis
nendes tabelites sees ei ole.

**Teooria:** Seepärast on saadetud NPC-d kas lühikese
vestlusega kõrvaltegelased, ajutised üritused või kohalikud
väikemudelid. Püsiv pilve-NPC tasuta mängus sööb marginaali
täpselt siis, kui mäng õnnestub.

### 5.3 Vahevara hind

**Fakt:** Convai krediidimudel: üks tüüpiline räägitud voor
(8 s mängija kõnet, GPT-4o mini, ElevenLabs hääl, 16 s vastus)
umbes 19 krediiti, sellest 6 platvormitasu vooru kohta
(Convai dokumendid, sept 2026 lugemine). Inworld, kunagi
tuntuim AI NPC idufirma, ütleb nüüd et tarbijaäpid on 99,5%
tema serveeritud tokenitest — NPC turg ei kandnud firmat.
Allikad: https://syntheticrapport.com/guides/inworld-vs-convai/ ;
https://kulyug.com/blog/ai-npcs

## 6. Kohalik tee ja modid — suurim päris kasutus on mitteametlik

**Fakt:** Skyrimi modid Mantella, CHIM ja SkyrimNet lasevad
iga NPC-ga mikrofoni rääkida. Allalaadimised 2026-11-21
loendusega: Mantella 487 346 Nexusil, CHIM 113 781,
SkyrimNet 82 272 GitHubist + 7448 Nexusil. Ahel: STT
(Moonshine kohalik inglise või Whisper mitmekeelne) + LLM
(OpenRouter vaikimisi, või kohalik KoboldCpp/LM Studio/
Ollama) + TTS. Mantella 0.14 aprill 2026, AGPL-3.0.
Kohalik LLM võistleb mänguga sama GPU pärast; Fallout 4
juhend nõuab vähemalt 6 GB vaba RAM/VRAM mängu peale.
Allikad: https://vibecodereviewer.net/blog/skyrim-ai-mods ;
https://forgepc.co.uk/how-to/how-to-run-mantella-skyrim-local-llm

**Teooria:** Modid on NPC tootmise ausaim labor: mängija maksab
oma API võtme või GPU-ga, filter on tema valik, mälu failid
tema masinas. Stuudio ei kanna tokenikulu ega vandumise riski.
Seepärast on modide allalaadimised suuremad kui enamiku
saadetud AI-mängude mängijaskond — arvud ei ole sama meetodiga,
aga suund on selge.

## 7. Hääle õigused ja arendajate meeleolu

**Fakt:** SAG-AFTRA videomängude streik 2024-07-26 kuni
2025-06, leping ratifitseeritud 2025-07-09 umbes 95% toetusega:
digitaalse koopia tegemiseks selge kirjalik nõusolek, nõusolek
peab ütlema kas katab reaalaja genereerimist; reaalaja kasutus
vähemalt 7,5 korda standardne koopia miinimum (TheWrap).
Fortnite'i Vader sai ikka töövaidluse kaebuse 2025-05, kuigi
perekond oli hääle heaks kiitnud.
Allikas: https://kulyug.com/blog/ai-npcs

**Fakt:** GDC 2026 küsitlus üle 2300 arendaja: 52% ütleb
generatiivne AI kahjustab tööstust (30% aasta varem, 18% enne
seda), 7% positiivne, 36% kasutab tööl. Steamil AI
avaldamine kasvab: juuli 2025 analüüs umbes 7818 mängu,
umbes 7% raamatukogust ja üks viiest 2025 väljalaskest;
keegi ei loenda eraldi elavaid AI tegelasi.
Allikas: https://kulyug.com/blog/ai-npcs

## 8. Eesti nurk

**Fakt:** Saadetud süsteemide keeled on kitsad: Fortnite
Conversations ainult inglise, PUBG Ally inglise/korea/hiina,
Mantella vaikimisi STT Moonshine ainult inglise (Whisper
valikuna mitmekeelne). Ühtegi eesti keelt toetavat saadetud
NPC süsteemi allikates ei leitud.

**Teooria:** Eesti NPC tee on sama mis kaaslaseäppides:
kohalik avatud mudel + eesti STT/TTS (pakk 19 TalTech/Tartu
kiht) + tegelaskaart. Pilveplatvormid eesti keelt ei too,
sest nende keelevalik järgib turgu, mitte tehnilist võimalust.
Väikemudeli eesti kvaliteet on mõõtmata auk (pakid 12, 14).

## 9. Kuumad leiud

1. **Fakt:** Saadetud 7, demo/beeta vähemalt 7 suurt nime —
   meetod "mängija saab päriselt kasutada" dets 2026.
   Miks oluline: messivideo ei ole toode; atlas loendab ainult
   esimest.
2. **Fakt:** Keegi ei avalda kulu mängija kohta. Avalike
   hindadega: 1000 lühikest vahetust 0,06–2 USD mudelist
   sõltuvalt; aktiivne mängija 0,15–3,06 USD kuus pika
   vestluse eeldusel. Miks oluline: kulu, mitte tarkus, valib
   arhitektuuri.
3. **Fakt:** Kohalik 2B mudel (PUBG Ally) mahub mängu kõrvale
   8 GB VRAM-i; pilve-NPC on targem aga iga rida maksab.
   Miks oluline: kaks eri toodet sama nime all.
4. **Fakt:** Mängijad muugivad NPC-d sõnadega: Vader vandus
   tundidega, Where Winds Meet NPC andis tasu ilma ülesandeta.
   Miks oluline: mudel peab olema mängureeglite külge seotud,
   mitte ainult isiksuse külge.
5. **Teooria:** Platvorm (Fortnite Conversations) ja modid
   (Mantella 487k allalaadimist) kannavad NPC-d rohkem kui
   üksikud mängud, sest tokeni ja riski maksab keegi teine.

## 10. Uued järjekorra teemad

- Fortnite Conversations saarte loendus ja mängijate arv:
  mitu avaldatud saart kasutab LLM tegelast, meetodiga.
- Motherbrain / Ubisoft järgmine samm: kas mäluga NPC jõuab
  päris mängu 2027, millise mudeliga.
- Eesti NPC prototüübi mõõtmine: kohalik avatud mudel +
  TalTech ASR + Neurokõne TTS, viivitus ja eesti kvaliteet.
- NPC mälu failivorm: tegelaskaart, lorebook, vestluslogi —
  kolimine mängude vahel nagu kaaslaseäppides.

## Allikad

- https://kulyug.com/blog/ai-npcs
- https://www.okgames.site/ai/ai-npc-dialogue/
- https://kurums.com/ai-npcs-co-playable-characters-games/
- https://games.thisisdelightful.com/trend/the-rise-of-ai-companions-and-co-playable-npcs
- https://shortfling.com/blog/ai-npcs-and-game-storytelling
- https://www.techpowerup.com/330824/nvidia-redefines-game-ai-with-ace-autonomous-game-characters
- https://playtested.guide/make-games/guides/ai-npcs-and-dialogue/
- https://yumina.io/blog/llm-in-your-game-who-pays
- https://syntheticrapport.com/guides/inworld-vs-convai/
- https://vibecodereviewer.net/blog/skyrim-ai-mods
- https://forgepc.co.uk/how-to/how-to-run-mantella-skyrim-local-llm
- https://telli.sh/blog/ubisoft-motherbrain-npc-memory-gameplay
