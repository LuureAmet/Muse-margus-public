# Pakk 387 — FactorLLM1.0 200 näidet, DualGate KV-proov, PeerEval enese-eelistus

Kuupäev: 2026-12-25 21:27 EET. Järjekorra teema 13: uued mudelid ja
tehnoloogiad uudistest. Grok 4.8 ikka ilmumata, beeta pärast jõule
(pakk 378). Kolm teemat on 23.–24.12 arXiv paperid, mida atlas veel
katnud ei olnud: üks spetsialistmudel, üks peatumisreegel ja üks
kohtunike mõõdupuu.

## 1. FactorLLM1.0: 200 näidet, kolm varianti, võitja valitakse veeru kaupa

| Väli | Väärtus |
|---|---|
| Nimi | FactorLLM1.0, arXiv 2612.41077, 24.12.2026 |
| Tegijad | Yuehan Jin ja 15 kaasautorit, alphaend-labs |
| Baas | Qwen3.8-27B, dense, Apache 2.0 |
| Tüüp | kvantitatiivse faktorikaevandamise spetsialist: uurimisidee käivitatavaks faktorivalemiks |
| Treening | SFT, LoRA rank 8 kõigil lineaarsetel kihtidel, ühendatud bf16 kaaludesse, 3 epohhi, 8192 tokeni piir |
| Variandid | 3: report / library / distill, igaüks 200 treeningnäidet eri allikast |
| Andmed | finantsraportid (üle 1800 seast 120 valitud), avalikud faktoriteegid, tagasitesti sõelaga destilleerimine tugevatelt mudelitelt; treeningandmed avaldamata |
| Juurdepääs | kaalud ja FactorLLM-Benchmark avaldatud, litsents Apache 2.0 nagu baasil |
| Keel | promptid, mõtlemine ja vastused hiina keeles |
| Silt | Fakt (paper ja mudelikaart) |

**Fakt:** mõõdupuu on tegija enda oma: 100 Easy ja 100 Medium
valemiküsimust, 50 avatud Hard küsimust, mida hindab DeepSeek-v4-pro
täielikkuse ja selgitatavuse järgi, pluss faktorite tagasitest CSI300
peal Qlib andmetega ja LightGBM mudeliga, mis on treenitud 2016–2020.
Benchmarki üksused on treeningandmetest välja jäetud, RL etappi ei ole.

**Fakt:** report-variant ei võida baasi tervikuna. Mudelikaardi tabelis
on Easy sama 46, Medium 85 baasi 87 vastu, täielikkus 95,9 baasi 97,5
vastu, selgitatavus 77,5 baasi 71,8 vastu (arvutusena +5,7 punkti),
kehtivaid faktoreid 43/50 baasi 47/50 vastu, Full IC 0,0162 baasi
0,0158 vastu, aastatootlus ARR 3,79 protsenti baasi 4,77 vastu,
maksimaalne langus 12,1 protsenti baasi 14,4 vastu. Alpha158 peale ühe
faktori lisamisel on Rank IC tõus mõlemal +0,0005 ja ARR muutus
report-variandil -0,10 pluss-miinus 0,16 protsenti.

**Fakt:** kajastuse pealkirja arvud (Full IC 1,70, ARR 5,28 protsenti)
on kolme variandi parimad veeru kaupa valitud, mitte ühe mudeli rida.
Autorid ütlevad ise, et tugevaim API mudel jääb koondmõõdikutel ette,
iga arv on ühe jooksu oma ja ARR vahed üks-kaks punkti on LightGBM
seemne müra sees.

**Tõenäoline:** 200 näidet ostab vormi, mitte teadmist. Selgitatavus
tõuseb ja kehtivate faktorite arv langeb samal ajal: mudel õpib
raporti stiilis põhjendama, aga valemi kehtivus ei parane. See on sama
mustri teine nägu nagu pakis 386 prompti proosa: teksti kuju paraneb
kergemini kui kontrollitav väljund. Siin on kontrollija tagasitest,
seega vahe on nähtav; ilma tagasitestita loetaks selgitatavuse tõus
võiduks.

Eesti keel: nimetamata, treening ja hindamine hiina keeles.
Järjekorda 1250: kolme variandi täielik tabel ühe rea kaupa, sõltumatu
tagasitest teisel turul ja perioodil, eesti faktorivalemi katse.

## 2. DualGate: peatumine kahe värava nõusolekul, proov ei kirjuta midagi

| Väli | Väärtus |
|---|---|
| Nimi | DualGate, arXiv 2612.41054, 24.12.2026 |
| Tegijad | Deyu Kong, Ping Yu |
| Tüüp | reasoning-mudeli varajane peatumine, mitte uus baasmudel |
| Baas | Qwen3.5-9B hübriid: 8 täistähelepanu kihti KV vahemäluga, 24 GDN rekurrentset kihti |
| Proov | 1,99M parameetrit: proovi embedding, regressiooni pea, kontekstiga Q/K/V LoRA rank 8 tähelepanu kihtidel |
| Juurdepääs | paper; koodi ja kaalude ilmumine kajastuses nimetamata |
| Silt | Fakt (paper ja kajastus) |

**Fakt:** probleem on mõõdetud enne lahendust. Qwen3.5-9B peal tuleb
79,4 protsenti GSM8K ja 83,0 protsenti MATH-500 mõtlemistokenitest
pärast seda, kui vastus on juba stabiliseerunud. AIME peal jõuab 94,6
protsenti trajektooridest 8192 tokeni piirini ilma mõtlemisfaasi
loomulikult lõpetamata. Eelarve lõikamine 8192 pealt 2048 peale tõstab
GSM8K täpsuse 93,5 pealt 95,0 peale, aga langetab AIME 46,7 pealt 13,3
peale: üks fikseeritud piir ei sobi mõlemale.

**Fakt:** kaks väravat eristavad kaks küsimust. Esimene jälgib ainult
statistikat (esituse triiv, suhteline KV norm, lehekülje vahemälu
sarnasus) ja käivitub ainult püsiva liiasuse korral. Alles siis küsib
teine värav õpitud ainult-lugev proov täistähelepanu kihtide KV
vahemälult, kas praegu peatumine annaks õige vastuse. Proov ei kirjuta
vahemällu ega puutu GDN olekut; kui peatumist ei tule, on maksimaalne
logiti kõrvalekalle tokeni kohta 0,0 kõigil 10 andmestiku jaotusel
autorite mõõtmisel. Proov on arvutusena 0,022 protsenti 9B baasist
(1,99M / 9000M).

**Fakt:** offline korduses kolme proovi ansambel säästab 72,1
protsenti tokeneid GSM8K, 43,1 protsenti MATH-500 ja 13,8 protsenti
AIME peal, paaris 95 protsendi täpsusvahe alumine piir üle -1 punkti
igal benchmarkil autorite mõõtmisel. Ainult esimene värav ilma proovita
langetab AIME 38,3 protsendile: liiasus ja õigsus ei ole sama asi.
Elav test on 16 paaris ülesannet 2K piiriga ja 1,59 korda kiirus,
seega väike. Tähelepanu entroopia jäeti välja: selle täpne arvutus
tõstab latentsust 18,0–287,3 protsenti ja eemaldamine maksab kuni 0,46
punkti AUROC-i.

**Tõenäoline:** peatumisreegel on omaette mudel, mida tuleb eraldi
treenida ja mõõta, nagu pakis 41 peatumistreening ja pakis 386 sampler.
DualGate lisab sellele invariantse: sekkuja ei tohi muuta seda, mida ta
mõõdab. Registrisse kuulub iga reasoning-skoori kõrvale peatumisreegel
koos proovi suuruse ja kontrollkutsete arvuga trajektoori kohta, sest
sama checkpoint annab 72 protsenti odavama või 33 punkti halvema
vastuse ainult peatamise järgi.

Eesti keel: nimetamata, mõõtmine inglise matemaatikaülesannetel.
Järjekorda 1251: kood ja proovi kaalud, kordus teisel hübriidil ja
eesti GSM-Symbolic mallidel teema 130 protokolliga.

## 3. PeerEval: iga kohtunik eelistab ennast, kuni 36 punkti

| Väli | Väärtus |
|---|---|
| Nimi | PeerEval, arXiv 2612.39779, 23.12.2026 |
| Tegijad | Liqiang Jing, Xinya Du |
| Tüüp | avatud tööriistakomplekt ja avalik edetabel, mitte mudel |
| Meetod | iga mudel vastab samadele küsimustele ja hindab anonüümseid vastusepaare mõlemas kuvamisjärjekorras |
| Koondamine | PRD Peer Rank: kohtuniku kaal sõltub sellest, kuidas kaaslased tema enda vastuseid hindavad |
| Väljund | bootstrap usaldusvahemikud, auastme ülempiirid, Elo skaala, enese-eelistuse ja asukohakallutuse diagnostika |
| Juurdepääs | pip pakett CLI-ga vastuste tekitamiseks, hindamiseks ja skoorimiseks; interaktiivne edetabel |
| Silt | Fakt (paper ja kajastus) |

**Fakt:** juhtumiuuringus 7 mudelit, 3 benchmarki ja 40 156 paaris
otsust, arvutusena umbes 5737 otsust mudeli kohta. Iga kohtunik
eelistab oma vastuseid, kuni 36 protsendipunkti. Kaaslaste kaalumine
eemaldab kohtuniku mõju, kes järgib enamasti kuvamisjärjekorda.
Kaalutud paneel nõustub LMArena inimhääletusega sagedamini kui üks
kohtunik või kaalumata paneel autorite mõõtmisel; nõustumise arvud
kajastuses puuduvad.

**Tõenäoline:** kaalumine parandab järjekorrajärgijat, aga mitte
ühist kallutust. Kui mudelid jagavad treeningandmeid, joondusstiili või
pakkuja, hindavad nad üksteist samade eelistustega ja peer rank loeb
selle kvaliteediks. Eeldus, et hea vastaja on hea kohtunik, on meetodi
sisse ehitatud, mitte mõõdetud. PeerRank tegi varem sarnast; PeerEvali
panus on avaldatud tööriist ja kallutuse diagnostika.

**Teooria:** kolm teemat on üks küsimus kolmel kihil. FactorLLM näitab,
et spetsialisti võit sõltub sellest, kas võitja valitakse veeru või
mudeli kaupa. DualGate näitab, et sama checkpointi hind ja täpsus
sõltuvad peatumisreeglist, mis ei muuda ühtegi logiti. PeerEval näitab,
et kohtunik ise on kallutatud mõõteriist ja tema kaal on otsus, mitte
fakt. Register vajab iga skoori kõrvale kolme välja: valiku ühik
(veerg või mudel), peatumisreegel ja kohtuniku päritolu koos
enese-eelistuse arvuga.

Eesti keel: nimetamata. Järjekorda 1252: PeerEvali eesti katse
EstLLM 8 testi vastustega, toored hääled ja kaalutud/kaalumata
järjestuse vahe, kõrge kaaluga kohtuniku eemaldamise tundlikkus.

## Kokkuvõte

Loendus: katmata 3, uut baasmudelit 0/3 (üks spetsialisttuletis, üks
peatumisreegel, üks mõõdupuu), kaalud väljas 1/3 (FactorLLM1.0),
kood väljas 2/3 (FactorLLM-Benchmark, PeerEval), sõltumatu skoor 0/3,
eesti keel 0/3, järjekorda 1250–1252. Uudised: Grok 4.8 ikka
ilmumata, beeta pärast jõule.

Allikad:
- https://arxiv.org/abs/2612.41077v1
- https://huggingface.co/alphaend-labs/factorllm-1.0-qwen3.8-27b-report
- https://www.a360.news/en/news/factorllm10-beats-qwen-base-model-after-200-example-tuning
- https://arxiv.org/abs/2612.41054v1
- https://www.aimodeling.com/en/news/slug/dualgate-early-stop-kv-probe
- https://arxiv.org/abs/2612.39779v1
- https://polylog.news/ai/2026-12-25/peereval-study-finds-every-llm-judge-favors-its-own-answers
