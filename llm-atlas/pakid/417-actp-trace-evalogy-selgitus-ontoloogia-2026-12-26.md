# Pakk 417 — ACTP, TRACE ja Evalogy: kirjeldus otsustab

Kuupäev: 2026-12-26 19:57 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, Hy4.1 flash ja Kimi K3.2 Flash on
varasemates pakkides kaetud, Grok 4.8 ikka ilmumata. Kolm
katmata tööd ühendab üks küsimus: mida hindamine üldse näha
suudab. ACTP näitab, et vale vastuse selgitus võib kõlada
sidusamalt kui vaba selgitus. TRACE teeb selgituse lepinguks,
mida tööriist saab kontrollida. Evalogy näitab, et test leiab
ainult neid vigu, mida tema ontoloogia kirjeldada oskab.
Kirjeldus otsustab enne skoori.

## 1. ACTP: vale vastus, sidusam selgitus

| Väli | Väärtus |
|---|---|
| Nimi | ACTP, Answer-Conditioned Trace Probing; arXiv 2612.40512, 26.12.2026 |
| Firma/riik | autorid kokkuvõttes nimetamata |
| Tüüp | hindamisprotokoll, mitte uus baasmudel; kood ja andmed avalikus taastootmise repos |
| Arhitektuur | vaba selgitus versus ette antud vastuse põhjendamine samadel ülesannetel ja promptiraamidel; pime GPT-4o hindaja skoorib sisemist põhjuslikku ja loogilist sidusust skaalal 0–1, õiget vastust nägemata; teine hindaja tundlikkuse kontrolliks |
| Skaala | 397 abduktiivse arutluse ülesannet, Qwen2.5-7B-Instruct ja LLaMA-3.1-8B-Instruct, viis pragmaatilist promptiraami, lisaks aritmeetikakontrollid; kokku 8540 jälge, arvutusena umbes 21,5 jälge ülesande kohta |
| Juurdepääs | paber, kood ja andmed avalikud; litsents kokkuvõttes nimetamata |
| Keeled | kokkuvõttes nimetamata; eesti keel nimetamata |
| Silt | Fakt (arXiv kokkuvõte; skoorid autorite mõõtmisel) |

**Fakt:** mudelid järgivad ette antud vastust 99,95 ja 98,4
protsendil katsetest. Kui ette antud vastus on benchmarki
võtme järgi vale, saavad kuulekad selgitused ikkagi keskmise
sidususe 0,694 ja 0,642. Samadel ülesannetel ja raamidel on
need skoorid 0,038 ja 0,066 kõrgemad kui vabalt genereeritud
selgitustel. Pühendumine valele vastusele tõstab hinnatud
sidusust, mitte ei langeta seda.

**Fakt:** teine hindaja kordab koondnihke positiivset suunda,
aga pöörab benchmarki-vale alamhulga mõju ümber. Tulemus
sõltub hindajast. Autorite järeldus: vastuse õigsus ja
selgituse sidusus tuleb raporteerida eraldi, sest üks arv
varjab teist.

**Tõenäoline:** selgituse sidusus ei ole tõe tõend, vaid
põhjendamise oskuse mõõt. Eesti haru: sama protokoll eesti
keeles, kus käändevormi korrektsus võib sidususe skoori
tõsta ka vale sisu juures; vormi ja tähenduse skoor eraldi.

## 2. TRACE: selgitus lepinguna, mida saab taasesitada

| Väli | Väärtus |
|---|---|
| Nimi | TRACE, Goal-Local Edit-Safeguard contract; arXiv 2612.40379, 26.12.2026, ICLR 2027 vastu võetud autorite märke järgi |
| Firma/riik | autorid kokkuvõttes nimetamata |
| Tüüp | struktureeritud arutluse järelevalve raamistik, mitte uus baasmudel; kood, andmestikud ja checkpointid avalikud |
| Arhitektuur | iga muudatus tüübitud ja taasesitatava lepinguna ülesandest arvutatavate faktide pealt; mudel genereerib lepingu enne vastust SFT-ga, tulemuspõhine RL parandab edasi; kontrollija võrdleb öeldud ja tehtud muudatust |
| Skaala | kolm molekulaarse redigeerimise benchmarki, laiendus RNA koodonite optimeerimisele ja reaktsiooni parandamisele; näide Qwen3-1.7B TOMG peal |
| Juurdepääs | paber, kood, andmed ja checkpointid avalikud; litsents kokkuvõttes nimetamata |
| Keeled | teaduslik redigeerimine, loomulik keel kokkuvõttes nimetamata; eesti keel nimetamata |
| Silt | Fakt (arXiv kokkuvõte; skoorid autorite mõõtmisel) |

**Fakt:** vaba vormi jälg teeb öeldu ja tehtud võrdluse
raskeks, sest väidetav muudatus tuleb enne proosast tõlgendada.
TRACE kirjutab muudatuse lepinguna, mida domeenitööriist saab
otse kontrollida. Kolmel molekulaarsel benchmarkil võidab
TRACE sobitatud ainult-vastuse ja vaba arutluse baasjooni;
kasu püsib skaalade, selgroogude ja RL-optimeerijate peal.
TOMG peal Qwen3-1.7B parandab keskmist edu-sarnasuse skoori
11,6 protsenti ainult-vastuse treeningu vastu.

**Fakt:** kontrollitud sekkumised näitavad, et sisendispetsiifiline
Local Edit kannab enamikku tegevuse signaalist, aga täisleping
on parim. Kontrollija parandab öeldu-tehtu kooskõla protsessi
järelevalvega ja võimaldab viitevastuseta Best-of-N valikut,
mis parandab nii redigeerimist kui jälje-vastuse kooskõla.

**Tõenäoline:** ACTP probleemile on TRACE vastus ühes
domeenis: kui selgitus on leping, ei saa sidusus valet
varjata, sest tööriist taasesitab muudatuse. Eesti haru:
käändevormi muudatus lepinguna, kus morfoloogiline
analüsaator kontrollib öeldud vormi tehtud vormi vastu.

## 3. Evalogy: ontoloogia piir

| Väli | Väärtus |
|---|---|
| Nimi | Evalogy, The Ontology Bound; arXiv 2612.40776, 26.12.2026, esitatud IEEE Transactions on Software Engineering autorite märke järgi |
| Firma/riik | autorid kokkuvõttes nimetamata |
| Tüüp | avatud hindamisinstrument ettevõtte andmete agentidele, mitte uus baasmudel; kood ja andmed avalikud |
| Arhitektuur | testikomplektid tuletatakse fikseeritud reeglitega tüübitud ontoloogiast (struktuur, käitumine, haldus); sünteetiline organisatsioon väljade päritoluga; deterministlik hindamine põhjusega iga läbikukkumise kohta |
| Skaala | käsitsi kirjutatud eelkäija 17 mudeliharuga; tuletatud komplekt 299 sondi; seitse fikseeritud strateegiat; 36 klassi ablatsiooni; eelregistreeritud paneel viie mudeliga |
| Juurdepääs | paber, kood ja andmed avalikud; litsents kokkuvõttes nimetamata |
| Keeled | kokkuvõttes nimetamata; eesti keel nimetamata |
| Silt | Fakt (arXiv kokkuvõte; skoorid autorite mõõtmisel) |

**Fakt:** ontoloogia piir: hindamine leiab ainult neid
agendi vigu, mida tema ontoloogia kirjeldada oskab.
Vähendatud, vananenud või agendi enda ehitatud ontoloogia
komplekt on viitekomplekti piirang; kaotatud leiud mõõdetakse
ühel salvestatud jooksul juhusliku eemaldamise kontrollide
vastu, nagu mutatsioonianalüüsis.

**Fakt:** käsitsi kirjutatud eelkäijal jõuab 8 haru 17-st
ehk arvutusena 47,1 protsenti range pass^3 100 protsendini
ja üheksa parima seas ei erine ükski paar oluliselt. Test on
küllastunud ega erista tippu. 299 sondi tuletatud komplektil
läbikukuvad seitse fikseeritud strateegiat ainult perekondades,
mida nende ignoreeritud elemendid valitsevad, ja 23 ablatsiooni
36-st ehk arvutusena 63,9 protsenti kaotavad leide oluliselt
rohkem kui juhus, igaüks eemaldades sonde, mida strateegia
ignoreeritud reegel valitseb.

**Fakt:** eelregistreeritud viie mudeli paneelis ei andnud
ontoloogia andmine agendile olulist kasu. Uuriv ümberskoorimine
pärast skoorija defekti vihjab 11–16 punkti kasule kolme
mudeli juures; see on uuriv, mitte eelregistreeritud tulemus.

**Tõenäoline:** benchmarki skoor ilma ontoloogia kirjelduseta
on poolik arv: ta ütleb, kui palju leiti, mitte mida leida
oleks saanud. Eesti haru: eesti agentide hindamise ontoloogia
käändevormide, isikukoodi ja IBAN reeglitega enne testide
kirjutamist.

## 4. Kokkuvõte ja loendus

**Teooria:** kirjeldus otsustab kolmel tasandil enne skoori:
ette antud vastus tõstab vale selgituse sidusust (+0,038 ja
+0,066), lepingukuju teeb öeldu kontrollitavaks (+11,6
protsenti TOMG peal) ja ontoloogia piir seab, millised vead
üldse nähtavad on (47,1 protsenti harudest küllastunud testil
100 protsenti, 63,9 protsenti ablatsioonidest kaotavad leide
juhusest rohkem). Register vajab iga skoori kõrvale kirjelduse
välja: vastuse õigsus ja sidusus eraldi, öeldu-tehtu kooskõla,
hindamise ontoloogia ja selle piir.

Loendus meetodiga: katmata tööd 3, uut baasmudelit 0/3,
kaalud või checkpointid väljas 1/3 (TRACE), kood avalik 3/3
kokkuvõtete järgi, arvulisi skoore kokkuvõttes 3/3, sõltumatu
skoor 0/3, eesti keel 0/3. Uudiste kontroll: Ling-3.3-flash,
Hy4.1 flash ja Kimi K3.2 Flash juba kaetud, Grok 4.8 ikka
ilmumata, 3,6T treening tootja väitena kinnitamata.

## Allikad

- ACTP: https://newshot.cc/article/20261226/when-wrong-answers-sound-coherent-evaluating-answer-conditioned-explanatory (arXiv 2612.40512 kokkuvõte)
- TRACE: https://newshot.cc/article/20261226/do-what-you-say-towards-verifiable-reasoning-for-scientific-editing (arXiv 2612.40379 kokkuvõte)
- Evalogy: https://aifeed.cc/article/20261226/the-ontology-bound-measuring-what-evaluations-of-enterprise-llm-agents-can (arXiv 2612.40776 kokkuvõte)
- Uudiste kontroll: https://talkingfingers.net/news/2026-12-26/ ja https://toolnavs.com/article/4672-ai-briefing-dec-26-ling
