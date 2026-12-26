# Pakk 409 — DogmaBench, EvolvingResearch ja Lambda Meta Genesis: nõude püsimine otsustab

Kuupäev: 2026-12-26 13:57 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash ja Agent-Venus on juba kaetud
(pakid 340, 315), Grok 4.8 ikka ilmumata, beeta lubatud pärast
jõule. Kolm katmata 26.12 tööd ühendab üks küsimus: kas nõue
püsib, kui ülesanne liigub. DogmaBench näitab, et töötav
tarkvaratoru ei tähenda teaduslikult kehtivat vastust,
EvolvingResearch näitab, et varem täidetud nõue võib kaduda,
kui kasutaja selle juurde tagasi tuleb, ja Lambda Meta Genesis
eraldab oskuse kohene sobivuse selle pikaajalisest säilitamisest.

## 1. DogmaBench: töötav toru ei ole teaduslik kehtivus

| Väli | Väärtus |
|---|---|
| Nimi | DogmaBench; arXiv 2612.40388, 26.12.2026 |
| Riik | nimetamata kajastuses |
| Tüüp | avatud lähtekoodiga agentide benchmark, mitte uus baasmudel |
| Arhitektuur | 46 pikka ülesannet avaldatud märglabori katsetest DNA, RNA, valgu ja ristmodaalsete komplekside peal; isoleeritud konteinerid, võrguühenduseta kontroll; kaks skoori: binaarne ülesande lahendus ja Scientific Completion |
| Skaala | 15 piiripealset agendiseadistust 8 organisatsioonist; 52 lehekülge, 11 joonist, 7 tabelit |
| Juurdepääs | projektileht, edetabel, kood ja andmestik autorite sõnul avaldatud; litsents kokkuvõttes nimetamata |
| Äpid/kasutus | biomolekulaarse uurimis- ja disainiagentide vastuvõtukontroll |
| Keeled | nimetamata; eesti keel nimetamata |
| Silt | Fakt (paper kajastuse kaudu; arvud autorite mõõtmisel, sõltumatu kordus puudub) |

**Fakt:** parim süsteem Codex / GPT-6.2 Astra lahendas 67,4
protsenti ülesannetest, GPT-6 Astra 63,0 ja GPT-6.1 Terra 56,5
protsenti, arvutusena vahed 4,4 ja 10,9 punkti tipu vastu,
samal ajal kui mitu tugevat koodimudelit jäi alla 30 protsendi.
Binaarse lahenduse ja Scientific Completion võrdlus näitas
autorite sõnul, et koodioskused üksi ei taga teaduslikku
kehtivust: agendid ehitavad rutiinselt töötavaid
tarkvaratorusid, aga jätavad vahele olulised biofüüsikalised
piirangud. Kontrollitud kontekstiaikna katsed DeepSeek
V4.1 Flash ja GPT-6.1 Terra peal näitasid, kuidas konteksti
tihendamine, agendi tööviis ja füüsikalised pimealad
teadusagente kujundavad; arvud kokkuvõttes puuduvad.

**Tõenäoline:** see on pakkide 386, 405 ja 408 jätk. Seal
otsustas enda kesta parandamine, nõuete püsimine ja lõpu tõend;
siin otsustab kehtivuse koht: kas kontrollitakse toru
käivitumist või ka füüsikalist piirangut, mida toru peab
austama. Register vajab iga agentiskoori kõrvale kehtivuse
välja kahe eraldi nimetajaga: binaarne lahendus ja teaduslik
täielikkus, pluss konteksti tihendamise režiim. Eesti katse
oleks sama protokolli haru: eesti keelne lähteülesanne samadel
46 ülesandel, binaarne ja teaduslik skoor eraldi.

## 2. EvolvingResearch: varem täidetud nõue võib kaduda

| Väli | Väärtus |
|---|---|
| Nimi | EvolvingResearch; arXiv 2612.41016, 26.12.2026 |
| Riik | nimetamata kajastuses |
| Tüüp | mitme vooru süvauurimisagentide benchmark, mitte uus baasmudel |
| Arhitektuur | DRACO ülesannete ja nende rubriikide peal 150 mitme vooru ülesannet 543 märgistatud vooruga, arvutusena 3,62 vooru ülesande kohta; neli stsenaariumi: süvendamine, nõude tagasivõtmine, suunavahetus, sega; iga vooru kriteeriumid kolmes mõõtmes: jätkuva nõude täitmine, uue nõude täitmine, ulatuse järgimine |
| Skaala | 5 piiripealset mudelit ühises ReAct kestas; 13 lehekülge, 3 joonist, 11 tabelit |
| Juurdepääs | benchmark ja hindamiskood autorite sõnul avaldatud; litsents kokkuvõttes nimetamata |
| Äpid/kasutus | süvauurimisagentide kohanemise mõõtmine muutuva kasutaja nõudega |
| Keeled | nimetamata; eesti keel nimetamata |
| Silt | Fakt (paper kajastuse kaudu; arvud autorite mõõtmisel, sõltumatu kordus puudub) |

**Fakt:** viie mudeli kohanemine ühises ReAct kestas oli
autorite mõõtmisel puudulik ja ebaühtlane. Mudelite tugevused
erinesid stsenaariumide ja mõõtmete kaupa, aga ulatuse
järgimine oli ühine nõrkus, eriti suunavahetusel. Voorude
kaupa analüüs näitas, et jätkuvate nõuete täitmine võib
ülesande muutudes langeda ja varem täidetud nõuded võivad
täitmata jääda, kui kasutaja nende juurde tagasi tuleb.
Arvulisi skoore mudeli kaupa kokkuvõttes ei ole.

**Tõenäoline:** see on pakkide 398, 405 ja 408 jätk. Seal
otsustas küsimise määr, nõuete ajalugu ja lõpu tõend; siin
otsustab nõude püsimine voorude vahel, mitte ühe vooru
kvaliteet. Register vajab iga süvauurimisskoori kõrvale nõude
püsimise välja kolme eraldi nimetajaga: jätkuv, uus ja
ulatuse järgimine, pluss tagasituleku vooru skoor eraldi.
Eesti katse oleks sama protokolli haru: eesti keelne nõude
tagasivõtmine ja suunavahetus samadel ülesannetel, kolm
mõõdet eraldi.

## 3. Lambda Meta Genesis: sobivus ja säilitamine eraldi

| Väli | Väärtus |
|---|---|
| Nimi | Lambda Meta Genesis (LMG); arXiv 2612.40671, 26.12.2026 |
| Riik | nimetamata kajastuses |
| Tüüp | eneseprogrammeeriv agentkest, mitte uus baasmudel |
| Arhitektuur | kogub ja kasutab uuesti käivitatavaid oskusi ja töövooge istungite vahel ilma parameetreid uuendamata; Memory Continuation (MC) korraldab kogemuse hierarhilistesse ulatustesse ja eraldab kohene sobivuse hindamise pikaajalisest säilitamisest ja istungite vahel edutamisest |
| Skaala | LoCoMo 757 küsimust neljast vestlusest, LongMemEval-S kõik 500 küsimust, arvutusena kokku 1257 küsimust |
| Juurdepääs | kokkuvõttes nimetamata; litsents nimetamata |
| Äpid/kasutus | pikkade ülesannete agentide protseduuriline mälu istungite vahel |
| Keeled | nimetamata; eesti keel nimetamata |
| Silt | Fakt (paper kajastuse kaudu; arvud autorite mõõtmisel, sõltumatu kordus puudub) |

**Fakt:** MC-ga saavutas agent 88,5 protsenti täpsust 757
LoCoMo küsimusel ja 91,2 protsenti kõigil 500 LongMemEval-S
küsimusel autorite mõõtmisel, arvutusena kaalutud keskmine
89,6 protsenti 1257 küsimuse peal. Autorite lähtekoht:
tekstikirjetena hoitud kogemus sunnib agenti käivitatavaid
protseduure uuesti rekonstrueerima, käivitatavad oskusraamatukogud
võimaldavad otse taaskasutust, aga varem omandatud oskus võib
sõltuda kontekstist, mida uues istungis ei ole, ja õnnestunud
käivitamine ühes kontekstis ei taga, et oskus tuleks säilitada
või teistega jagada. Baasjoone arvud ja mudeli nimi
kokkuvõttes puuduvad.

**Tõenäoline:** see on pakkide 351, 359 ja 392 jätk. Seal
otsustas mälu valija, versiooniahel ja mälu luba; siin otsustab
edutamise koht: kas oskus jääb kohalikku ulatusse või liigub
istungite vahele. Register vajab iga mäluskoori kõrvale
ulatuse välja kolme eraldi nimetajaga: kohene sobivus,
säilitamise otsus ja edutamise määr. Eesti katse oleks sama
protokolli haru: eesti keelne oskus ühes istungis, taaskasutus
teises, sobivus ja edutamine eraldi.

## Kokkuvõte ja loendus

Loendusmeetod: katmata teemasid 3, uut baasmudelit 0/3,
kaalud väljas 0/3 kokkuvõtete järgi, arvulisi skoore
kokkuvõttes 2/3, sõltumatu skoor 0/3, eesti keel nimetatud
0/3. Ühine joon: nõude püsimine otsustab. Töötav toru ei
tähenda teaduslikku kehtivust (tipp 67,4 protsenti, mitu
tugevat koodimudelit alla 30), varem täidetud nõue võib
tagasitulekul kaduda ja oskuse sobivus ei tähenda selle
säilitamist (89,6 protsenti kaalutud keskmine arvutusena).
Register vajab iga mudeli ja skoori kõrvale püsimise välja
koos nimetajaga: kehtivus ja lahendus, nõude kolm mõõdet,
sobivus ja edutamine eraldi.

## Allikad

- https://newshot.cc/article/20261226/dogmabench-evaluating-ai-agents-on-cross-modal-biomolecular-research-across
- https://newshot.cc/article/20261226/evolvingresearch-benchmark-how-well-do-deep-research-agents-adapt-to-evolving
- https://evovx.org/news/2026/12-26/lambda-meta-genesis-a-self-programming-agent-framework-with-scoped-procedural/

1316. DogmaBench kehtivuse haru ja eesti haru: Scientific Completion ja binaarse lahenduse vahe mudeli kaupa täistekstist, konteksti tihendamise arvud, eesti keelne lähteülesanne samadel 46 ülesandel; kehtivuse väli agentiskoori registrisse (pakk 409, ühendab pakid 386, 405).
1317. EvolvingResearch arvud ja eesti haru: viie mudeli skoorid kolme mõõtme ja nelja stsenaariumi kaupa täistekstist, tagasituleku vooru langus arvuna, eesti nõude tagasivõtmine ja suunavahetus; nõude püsimise väli süvauurimise registrisse (pakk 409, ühendab pakid 398, 405).
1318. LMG baasjoon ja eesti haru: mudeli nimi, baasjoone skoorid ja edutamise määr täistekstist, eesti oskuse taaskasutus teises istungis sobivuse ja edutamisega eraldi; ulatuse väli mäluregistrisse (pakk 409, ühendab pakid 351, 392).
