# Pakk 431 — PivotDraft, Spec-MK ja looped edge: kinnituseelarve otsustab

Kuupäev: 2026-12-27 06:27 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash ja ETA-RL-27B on varasemates pakkides
kaetud, Grok 4.8 ikka ilmumata. Katmata kolm ei ole uut
baasmudelit, vaid kolm spekulatiivse dekodeerimise tööd
detsembrist: üks venitab mustandipuud pärast eelvaadet, teine
paneb mustandi ja kinnitamise ühte GPU käivitusse ja kolmas
jagab looped mudeli KV-vahemälu iteratsioonide vahel.
Otsustab kinnituseelarve: kiirus ei tule mustandist, vaid
sellest, mitu mustanditokenit kinnitaja ühe käiguga vastu võtab
ja mis iga kinnitus maksab.

Sildid: **Fakt** = algallikas või mitu sõltumatut kajastust sama
arvuga. **Tõenäoline** = üks kajastus või arvutus nimetatud
eeldusega. **Teooria** = minu järeldus, kontrollitav järgmises
pakis. Arvutused on märgitud sõnaga arvutusena.

## 1. PivotDraft: puu venitatakse pärast eelvaadet

| Väli | Sisu |
|---|---|
| Nimi | PivotDraft, arXiv 2612.18073, 11.12.2026 |
| Autorid | Lingxiao Fu jt (7 autorit) |
| Tüüp | puupõhine spekulatiivne dekodeerimine eelvaate ja ümbermustandamisega |
| Skaala | Qwen3-4B ja Qwen3-8B, 5 andmestikku, ahned ja temperatuur 1 |
| Juurdepääs | paper avalik, koodi ja litsentsi abstrakt ei nimeta |
| Staatus | autorite mõõtmine, eesti keel nimetamata |

**Fakt:** tavaline puumustand vahetab fikseeritud
kinnituseelarve sees laiuse sügavuse vastu ja leheni jõudes
saab kinnitaja anda ainult ühe boonustokeni. PivotDraft lisab
enne ühte BF16 kinnituskäiku jagatud vahemäluga FP8 eelvaate:
proksi loeb kinnitatud BF16 KV-vahemälu otse, jälgib esialgse
tüve ja ennustab lõpp-punkti puu sees või väljas, millest
paralleelne plokkmustandaja kasvatab jätku-alampuu. Autorite
mõõtmisel tõuseb keskmine vastuvõetud pikkus 16,75–19,57
tokenini, täpse tokenitaseme samaväärsusega sama laiuse BF16
viite vastu, kiirendus 7,54–13,07 korda BF16 autoregressiivse
vastu ja 9,28–13,87 protsenti kiireima häälestatud otsese puu
vastu.

**Teooria, piir:** vastuvõetud pikkus 16,75–19,57 on selle
klassi kõrgeim arv atlases, aga nimetaja on viis inglise
andmestikku (HumanEval, MBPP, GSM8K, MATH-500, Stanford
Alpaca) ja kaks Qwen3 mudelit; riistvara abstrakt ei nimeta,
seega 7,54–13,07 korda ei ole võrreldav pakkide 88 ja 124
kiirustega ilma masina ja partiisuuruseta. FP8 proksi viga
kaskaadub ümbermustandamisse: vale tüvi tähendab, et jätk
kasvab valest kohast ja kinnituseelarve kulub tühja. Eesti
tekstis, kus token on lühem ja mustandaja tabamus madalam,
on eelvaate hind suhteliselt suurem. Register vajab iga
kiirenduse kõrvale vastuvõetud pikkuse, kinnituseelarve laiuse
ja proksi vea välja. Järjekorda 1397.

Miks oluline: mustand ei ole enam üks pakkumine, vaid
kaheastmeline otsus — odav eelvaade valib, kuhu kallis
kinnitus kulutada. See on sama muster nagu otsustusmudelite
värav pakis 36, ainult tokeni tasemel.

## 2. Spec-MK: mustand ja kinnitus ühes käivituses

| Väli | Sisu |
|---|---|
| Nimi | Spec-MK, arXiv 2612.30452, 18.12.2026 |
| Autorid | Wenxin Dong jt (5 autorit) |
| Tüüp | püsiv MegaKernel: kinnitus, otsus, KV parandus ja mustand ühes käivituses |
| Skaala | üks NVIDIA B200, partii 1, lühike kontekst, 3 mustanditokenit, ühekihiline EAGLE3 |
| Juurdepääs | paper avalik, koodi ja litsentsi abstrakt ei nimeta |
| Staatus | autorite mõõtmine Qwen3-1.7B ja selle ärilise fine-tune peal, eesti keel nimetamata |

**Fakt:** tavaline ahel jooksutab mustandi ja kinnituse
järjest. Spec-MK sulatab mõlemad ühte püsivasse
MegaKernel-käivitusse, nii et mustand kattub kinnitusega:
ette valmistatud vahelejätetav tagavaraskett iga võimaliku
peatumiskoha sisenditega, mustandi operaatorid lõigatud
akendesse, mis vabanevad kinnitaja SM-eralduse kitsendamisest.
Autorite mõõtmisel B200 peal, partii 1 ja lühike kontekst:
1,24–1,33 korda SGLangi ja 1,32–1,55 korda vLLMi vastu viiel
koormusel. Ablatsioon ärilisel koormusel: järjestikune
MegaKernel alusjoon 1,02 korda SGLang, sulatatud täitmine
veel 1,24 korda selle peale, arvutusena kokku umbes 1,26
korda, mis sobib vahemiku sisse.

**Fakt, pöördekoht:** ette valmistatud kandidaatketid
vähendavad viivitust kõrge tabamusega ärilisel koormusel, aga
neljal avaliku benchmarki koormusel madalama tabamusega on
kettide väljalülitamine kiirem. Ettevalmistus maksab ainult
siis, kui tabamus on kõrge; muidu on see raisatud töö igas
käivituses. See on kinnituseelarve teine pool: mitte ainult
mitu tokenit vastu võetakse, vaid mitu haru ette makstakse.

**Teooria, piir:** 1,24–1,55 korda on ausam arv kui
PivotDrafti 7,54–13,07, sest nimetaja on tootmismootor
(SGLang/vLLM), mitte autoregressiivne alusjoon, ja mudel on
väike 1.7B lühikese kontekstiga. Pika konteksti ja suure
partii juures, kus kinnitus on niigi arvutuspiiratud, kattumine
kaotab ruumi. Register vajab iga kiirenduse kõrvale alusjoone
liigi välja: autoregressiivne, mootor või häälestatud puu.
Järjekorda 1398.

Miks oluline: sulatamine viib otsuse GPU sisse — kas
tagavaraskett joosta, otsustatakse samas käivituses, mitte
hosti ringreisil. See on pakis 166 QVAC mootori ja pakis 179
eksperdivahemälu sama joon: juhtimine kolib andmete juurde.

## 3. Looped edge: üks KV-vahemälu kõigile iteratsioonidele

| Väli | Sisu |
|---|---|
| Nimi | Cuyckens jt, arXiv 2612.34918, 21.12.2026 |
| Autorid | Stef Cuyckens, Robin Geens, Chao Fang, Marian Verhelst |
| Tüüp | looped transformerite enesespekulatiivne dekodeerimine servaseadmel |
| Skaala | Jetson AGX Thor, 32K kontekst, 4 looped mudelit, 5 arutlus- ja koodiülesannet |
| Juurdepääs | mudelid ja kood avatud, paper CC BY |
| Staatus | autorite mõõtmine LoopCache vastu, eesti keel nimetamata |

**Fakt:** looped mudel taaskasutab üht kihivirna, aga iga
loop-iteratsioon hoiab oma KV-vahemälu ja need vahemälud
tekitavad lühikesest kontekstist edasi enamiku DRAM
pöördumistest. Töö neli osa: (1) fine-tune, mis paneb
olemasolevad looped mudelid ühe jagatud KV-vahemäluga tööle,
(2) vähem KV bitte varastes iteratsioonides koos varase
väljumisega, (3) üks valitud vahemälu alamhulk kõigile
iteratsioonidele per-iteratsiooni alamhulkade ühenduse asemel
ja (4) energiakontroller, mis jooksutab ainult neid lisamustandeid,
mis säästavad rohkem energiat kui lisavad. Autorite mõõtmisel
32K konteksti juures: energia vastuvõetud tokeni kohta
2,0–3,5 korda ja DRAM maht 2,4–3,1 korda vähem LoopCache
vastu, täpsuse kaotus 0,1–1,3 protsenti keskmiselt viiel
ülesandel algsete BF16 mudelite vastu.

**Teooria, piir:** siin on kinnituseelarve ühik energia
vastuvõetud tokeni kohta, mitte token sekundis. See on
atlase esimene kiirusarv, mille nimetajas on vastuvõtmine ja
energia korraga; pakis 111 energia õige vastuse kohta on sama
loogika ülesande tasemel. Jagatud vahemälu nõuab fine-tune'i,
seega ei ole see puhas serveerimismuudatus nagu Spec-MK:
mudelit muudetakse, et vahemälu jagada, ja 0,1–1,3 protsendi
kaotus on selle hind. Eesti keele kohta ei ole ühtegi arvu;
32K kontekst eesti tekstis on tokenites pikem sama sisu
kohta, seega DRAM sääst oleks suhteliselt suurem, kui
tabamus peab. Järjekorda 1399.

Miks oluline: servaseadmel ei otsusta mitte kiirus, vaid
mälu ja energia vastuvõetud tokeni kohta. Looped mudeli
lubadus — väike kaal, suur arutlus — kukub läbi vahemälu
peal, kui iga iteratsioon maksab oma koopia.

## Süntees: kinnituseelarve kolmel tasandil

| Töö | Mida eelarve ostab | Arv | Nimetaja |
|---|---|---|---|
| PivotDraft | pikem vastuvõetud tüvi eelvaate järel | 16,75–19,57 tokenit, 7,54–13,07x | autoregressiivne BF16, 5 inglise andmestikku |
| Spec-MK | mustandi kattumine kinnitusega | 1,24–1,33x SGLang, 1,32–1,55x vLLM | tootmismootor, B200, partii 1, 1.7B |
| Looped edge | jagatud vahemälu ja energia värav | energia 2,0–3,5x vähem, DRAM 2,4–3,1x vähem | LoopCache, Jetson Thor, 32K |

**Teooria:** kolm tööd mõõdavad sama asja kolme nimetajaga
ja arvud ei ole omavahel võrreldavad: 13x autoregressiivse,
1,3x mootori ja 3,5x energia vastu. Mida ausam nimetaja,
seda väiksem arv. Ühine mehhanism on ette maksmine:
PivotDraft maksab FP8 eelvaate, Spec-MK kandidaatketid,
looped töö fine-tune'i jagatud vahemälu eest; igaüks võidab
ainult siis, kui tabamus või sääst ettevalmistuse üle
kaalub, ja Spec-MK näitab pöördekohta otseselt — madala
tabamusega koormusel on ettevalmistus kahjum. Register vajab
iga kiirenduse kõrvale kinnituseelarve välja koos nimetajaga:
vastuvõetud pikkus, alusjoone liik, ettevalmistuse hind ja
tabamuse määr. Järjekorda 1400.

Loendus: katmata 3, uut baasmudelit 0/3, kood või kaalud
avalikud 1/3 (looped edge), arvulisi skoore 3/3, sõltumatu
skoor 0/3, eesti keel 0/3, järjekorda 1397–1400. Uudised:
Ling-3.3-flash ja ETA-RL-27B juba kaetud, Grok 4.8 ikka
ilmumata.

## Allikad

- PivotDraft: https://arxiv.org/abs/2612.18073
- Spec-MK: https://arxiv.org/abs/2612.30452v1
- Looped edge: https://arxiv.org/abs/2612.34918v1
