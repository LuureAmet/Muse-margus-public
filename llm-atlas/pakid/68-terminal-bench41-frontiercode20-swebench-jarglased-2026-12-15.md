# Pakk 68 — Terminal-Bench 4.1 ja FrontierCode 2.0 kui SWE-bench järglased

Kuupäev: 2026-12-15 22:57 EET. Järjekorra teema 47 (pakist 20).
Uudiste kontroll: viimase 45 minuti uut keelemudelit ei leitud; 15.12
release'id (Sage-Decision-1.5, Fugu Max v2, PixVerse V7, Nemotron 3.5
Decision, Dubbing v2.5, Kumo-Labs TLP) on juba järjekorras või eelmistes
pakkides. Tracker loeb 533 release'i, 121 pakkujat, 285 open-weight
(spacesheep tracker, loetud 15.12.2026; meetod: trackeri enda loendus).

## 1. Miks SWE-bench enam ei kanna

**Fakt:** SWE-bench Verified on 500 inimese sõelutud Pythoni ülesannet.
OpenAI lõpetas selle raporteerimise 23.02.2026: edenemine aeglustus
(74,9 pealt 80,9 peale kuue kuuga), 138 raskeima ülesande audit leidis
59,4 protsendil vigase testi või alapetsifitseeritud kirjelduse ja
mudelid suutsid kuldplaastreid peaaegu sõna-sõnalt taastoota
(saastumine). Vals AI arhiveeris oma tabeli: viimane kirje Claude
Opus 5 97,0 protsenti (01.09.2026), ametlik tabel pole uut tulemust
võtnud alates 26.02.2026, külmutatud tipp 79,2 protsenti.
**Fakt:** SWE-bench Pro (1865 ülesannet: 731 avalikku, 858 held-out,
276 privaatset, 41 repot) pidi olema järglane, aga 2026 auditid
hindavad umbes 30 protsenti selle ülesannetest vigaseks; Epoch AI
sildistab selle vigaseks. Septembri 2026 re-audit sulges lekkekanalid
(tulevased commitid, referentsfailid) ja skoorid langesid 14,5–26,2
punkti (Kimi K3 89,1 pealt 62,9 peale, GLM-5.3 81,1 pealt 58,8 peale).
**Teooria:** ühte järglast ei ole; töö jagunes kolme klassi: avalik
versioneeritud terminalitöö (Terminal-Bench), privaatne
hooldaja-hinnang (FrontierCode) ja ühtse scaffoldi sõltumatu jooks
(Vals, Artificial Analysis). Iga klass mõõdab eri asja ja nende
numbrid ei liitu.

| Benchmark | Ülesandeid | Juurdepääs | Kontrollija | Seis 15.12.2026 |
| --- | --- | --- | --- | --- |
| SWE-bench Verified | 500 | avalik | peidetud testid | küllastunud, arhiveeritud |
| SWE-bench Pro | 1865 (731 avalik) | osalt privaatne | peidetud testid | umbes 30% vigaseid |
| Terminal-Bench 4.1 | 66 (63 CPU-only) | avalik, Apache-2.0 | RewardKit, all-pass | elav, 72 rida |
| FrontierCode 2.0 | 132 | privaatne | hooldaja rubriik + blokeerijad | elav, 33–36 rida |
| FrontierCode-AA 2.0 | 132 (samad) | privaatne, AA jooks | GPT-6 Luna kohtunik | 189 konfiguratsiooni |

Loendusmeetod: iga tabeli enda ridade loendus lugemiskuupäeval
15.12.2026; rida on mudel + agent + pingutus, mitte mudel üksi.

## 2. Terminal-Bench 4.1: samad ülesanded, uus kohtunik

**Fakt:** 4.1 ilmus 09.11.2026 (v4.1.0 tag 03.11). Ülesandeid ei
lisatud ega eemaldatud: samad 66, kõik 66 kontrollijat muudetud, igaühel
oma changelog. Kolm parandust: reward-hack kõvendus (44 ülesannet
käivitas 4.0-s agendi kirjutatud koodi kontrolli ajal; nüüd eemaldab
Harbor ohtlikud symlinkid ja õigused, RewardKit käivitab koodi
usalduseta kasutajana eraldi protsessis, skoorib usaldatud kohtunik;
auditid Epoch AI, Tokenless, Preference Model), valenegatiivsete
parandus (CAD nõustub nüüd ka 3D-primitiividega, muusikaülesanne
hilinenud juhttooni lahendusega) ja korratavus koos uue 63 ülesande
CPU-only komplektiga. Milestone sulgus 06.11, 163 issue't, kuus nädalat
hilja.
**Fakt:** Ümberhindamine liigutas vähe: 11 550 katsest (35 kirjet x 330)
muutus 162 skoori, neist 134 oodatud (89 valenegatiivset läks nüüd
läbi, 45 valepositiivset kukkus), 28 mõõtmiserinevust jäid 4.0 skooriga.
Suurim tõus GPT-6.1 Sol +2,73 punkti, suurim langus GPT-6 Luna -1,21.
**Fakt:** Ülesanded seitsmes kategoorias: Software 18, Science 14,
ML 11, Operations 9, Security 5, Hardware 5, Media 4; kolm vajab
H100 GPU-d; eksperdi aja hinnang 45 minutit kuni 60 tundi, mediaan
4 tundi. Agendil on 8 tundi ülesande kohta, kontrollijal 60 sekundit
kuni 5 tundi, masin 2–16 CPU-d ja 4–32 GB mälu. Skoor on all-pass:
üksainus kontroll kukub, ülesanne on 0.
**Teooria:** 4.1 õppetund registrile: kontrollija on oma versiooniga
komponent nagu kaitsekiht pakis 34. Skoor ilma kontrollija versioonita
on poolik kirje; 4.0 ja 4.1 numbrid on võrreldavad umbes 3 punkti
täpsusega, mitte täpselt.

### Tabel 15.12.2026 (ametlik, mudel + oma agent)

| Koht | Mudel / süsteem | Agent | Skoor | Lahendatud ülesande hind |
| --- | --- | --- | --- | --- |
| 1 | Copilot Fusion (max) | GitHub Copilot | 71,21% | 8,46 USD |
| 2 | GPT-6.3 Astra (max) | Codex | 68,18% | avaldamata |
| 3= | Claude Opus 5.5 (max) | Claude Code | 65,76% | 21,74 USD |
| 3= | Claude Fable 5.2 (max) | Claude Code | 65,76% | 76,00 USD |
| 5 | Gemini 4 Carbon (high) | Antigravity CLI | 64,55% | 6,38 USD |
| 8 | GPT-6.2 Sol (max) | Codex | 61,52% | 1,72 USD |
| 14 | Kimi K3.1 Pro (max, avatud) | Claude Code | 59,70% | 5,52 USD |
| 39 | DeepSeek V4.1 Flash 1017 (avatud) | Claude Code | 38,48% | 1,46 USD |

**Fakt:** Hind on tuletatud: avaldatud jooksu kogukulu jagatud
lahendatud katsetega (235/330 Fusionil, 217/330 mõlemal Claude'il);
tbench.ai seda ise ei avalda. Fable 5.2 kasutas 15,73 miljardit
tokenit, Opus 5.5 8,03 miljardit, sama 217 lahendust, hind 3,5 korda
erinev. Kogu tabeli hinnaulatus 0,40 USD (Hy4 Flash, 11,82%) kuni
405,68 USD (Gemini 3.1 Pro, 2,73%), umbes 1000-kordne; üle 60
protsendi klassis 1,72–76,00 USD.
**Fakt:** Tipp on ruuter, mitte mudel: Copilot Fusion on GitHubi
dokumentatsiooni järgi intelligentne runtime-ruuter ja orkestreerija
Anthropicu ja OpenAI mudelite vahel; milliseid mudeleid Max tase
jooksul kasutas, pole avaldatud. Fusion edestab Claude paari 5,45
punktiga, intervallid kattuvad umbes pool punkti, vahe on suurem kui
ühine veapiir umbes 4,2 punkti. Pass@5: Fusion 83,3%, Opus 5.5 80,3%.
**Tõenäoline:** Ruuteri võit kordub siin sama mustriga nagu Fugu Max v2
pakis 61: orkestreerimine on oma mudeliklass ja selle koht tabeli
tipus ei ütle ühegi üksikmudeli kohta midagi. Registris vajab ruuter
oma rea tüüpi, muidu loetakse süsteemi skoor mudeli skooriks.

### Ühtne scaffold: Valsi rida

**Fakt:** Vals AI avaldas 12.12.2026 tabeli, kus iga rida on
mini-swe-agent ja keskmine kolmest katsest ülesande kohta (43 rida):
GPT-6.3 Astra 71,72%, Fable 5.2 66,16%, GPT-6.2 Astra 65,66%,
Gemini 4 Carbon ja Kimi K3.1 Pro mõlemad 64,14%, Opus 5.5 62,12%,
DeepSeek V4.1 Flash 1017 30,30%, Mistral Large 4 27,27%.
**Fakt:** Scaffold liigutab skoori mõlemas suunas: Kimi K3.1 Pro
59,70 ametlikus Claude Code'is versus 64,14 Valsi mini-swe-agentis
(+4,44), Opus 5.5 65,76 versus 62,12 (-3,64), DeepSeek 38,48 versus
30,30 (-8,18). Ühtne scaffold ei ole neutraalne mõõdupuu, see on
teine mõõdupuu.
**Fakt:** Tootja enda numbrid on kolmas rida ja ei liitu kummagagi:
OpenAI GPT-6.3 Astra 67,3% (ametlik tabel 68,18), Google Gemini 4
Neon 65,2% cheating-adjusted (tabel 61,21), DeepSeek V4.1 Flash-1214
61,1% enda Claude Code jooksul katsete arvu nimetamata (tabelis on
vana 1017 versioon 38,48; versioonivahe ja meetodivahe korraga).
**Fakt:** Roder CLI teatas 09.12 73,0% (46/63) ja esikoha väite, aga
jooks oli CPU-only 63 ülesande komplektil ühe katsega ülesande kohta
ja ruuter Fable 5.2 / GPT-6.2 Astra vahel; ametlik tabel on 66
ülesannet, viis katset. Väide on tõene oma komplekti kohta ja
võrreldamatu tabeli kohta — sama lõks nagu Step 5 63,9% 12 ülesande
ML alamkomplektil.
**Teooria:** Atlase register vajab iga koodiskoori juurde viis välja:
benchmarki versioon, kontrollija versioon, scaffold, katsed ülesande
kohta, alamkomplekt või täiskomplekt. Ilma nendeta on number
reklaam, mitte mõõtmine.

## 3. FrontierCode 2.0: kas hooldaja võtaks plaastri vastu

**Fakt:** FrontierCode 2.0 (Cognition, alates 27.10.2026) on 132
privaatset ülesannet päris avatud lähtekoodiga repodest, rubriigid
kirjutanud repo hooldajad ise (20+ hooldajat, 40+ tundi ülesande
kohta), viis katset ülesande kohta igal pingutustasemel. Skoor on
kaalutud rubriigi koond; üks blokeeriv kontroll kukub, katse on 0;
puhas katse maandub 70–100 protsendi vahele. Internet on lubatud nagu
inseneril, aga skanner nullib jooksu, mis avab algse PR-i või
referentslahenduse.
**Fakt:** 2.0 versus 1.1: 55% rohkem reposid, 43% rohkem blokeerivaid
kriteeriume, referentslahendused puudutavad 67% rohkem faile ja 89%
rohkem ridu, 80% referentsidest erineb upstream PR-ist. Põhjalikkuse
kontrollid kolmekordistusid (168 pealt 501 peale) ja on nüüd suurim
blokeerijate osa; põhjalikkuse veamäär 19,2%, tuumkäitumise 14,9%,
ulatuse kontrollid lõdvendati (9,0 pealt 3,8 protsendile). Iga mudel
langes 1.1 pealt 2.0 peale (Grok 4.7 -18,7, SWE-2 -25,9, Kimi K3
-25,3, Opus 5.5 kõige vähem -7,3): komplekt läks raskemaks, mudelid
ei läinud halvemaks. Numbrid ei ole versioonide vahel võrreldavad.
**Fakt:** 11.11.2026 ehitas Cognition petmisskanneri ümber
(reeglipõhised kontrollid + filtreeriv kohtunik valepositiivsete
vähendamiseks) ja hindas kõik tulemused ümber: kümme kohta liikus
0,3–1,8 punkti üles. Oktoobri tabelite koopiad loevad madalamalt.

### Kolm rida, mida ei tohi liita

| Rida | Scaffold | Tipp 15.12.2026 | Ridade loendus |
| --- | --- | --- | --- |
| Cognition ametlik | iga labori oma agent | Fable 5.2 50,2% (17,73 USD/katse) | 33–36 |
| Artificial Analysis | Stirrup, 500 vooru lagi, GPT-6 Luna kohtunik | Fable 5.2 high 49,1%, GPT-6.2 Astra 49,0% | 189 konfiguratsiooni |
| Labori enda väide | labori valik | 12 mudelit launch-postis, 4 raportis | 12 |

**Fakt:** Cognitioni tabelis (07.12 lugemine): Fable 5.2 50,2%,
Opus 5.5 47,3%, Gemini 4 Neon 46,2%, GPT-6.2 Astra 44,2%,
GPT-6.2 Sol 43,8% hinnaga 1,29 USD katse kohta (juht 13,7 korda
kallim 6,4 punkti eest), mediaan 26,5%, põhi 1,3%. Anthropicu enda
süsteemikaart annab sama konfiguratsiooni kohta 49,1% mean@5 ja
max pingutusel ainult 45,7%.
**Fakt:** Scaffoldi efekt on mõõdetud: Claude Haiku 5.5 loeb AA reas
34,9% ja Cognitioni tabelis 28,9% — 6,0 punkti puhast scaffoldi ja
kohtuniku erinevust samal mudelil. AA rida on Intelligence Index v5
üks üheksast hindamisest.
**Fakt:** Rohkem mõtlemist võib skoori langetada: rakenduse kontrollid
lähevad max pingutusel paremini läbi, ulatuse kontrollid halvemini
(mudel puudutab rohkem faile kui küsiti). Fable 5.2 ja Gemini 4 Neon
tipnevad high/xhigh tasemel ja kaotavad max tasemel punkte, makstes
1,7–3,2 korda rohkem. Opus 5.5 tõuseb 14,8% põrandalt low tasemel
47,3% peale max tasemel. Kuus kontrollitüüpi: klassikalised testid,
käsukontrollid, pöördklassikalised testid, adaptiivsed testid,
ulatuse kontrollid, LLM prompt-review; igaüks blokeeriv või mitte.
**Fakt:** Avatud kaalude vahe on siin suurim mõõdetud: parim avatud
DeepSeek V4.1 Flash 1017 20,2%, GLM 5.3 20,2%, Kimi K3.1 Pro 19,9%,
Mistral Large 4 19,7% — umbes 30 punkti juhist maas ja allpool iga
kinnist frontier-mudelit. Võrdluseks Terminal-Benchis on avatud Kimi
K3.1 Pro 59,70% juhist 11,51 punkti maas ja SWE-bench Verifiedis oli
vahe 0,6 punkti. Mõõdupuu valib vahe suuruse.
**Tõenäoline:** FrontierCode premeerib konventsioone ja ulatuse
distsipliini päris repo kontekstis; see on koht, kus lühema horisondiga
treenitud avatud mudelid kaotavad. Cognitioni väitel on vahe lääne
avatud mudelite puhul veel suurem kui Hiina omade puhul (tootja väide,
sõltumatu kontroll puudub).
**Fakt:** Hindamise hind: 0,17 USD (GPT-6 Luna) kuni 56 USD (Fable 5.2
max) katse kohta listihindadega; Sonnet 5.5 põletab 514,7k väljund-
tokenit 19,94 USD eest, Luna 79,7k tokenit 0,17 USD eest. Hinnaveerg
on ühtlasi tokenitõhususe tabel.

## 4. Mida see atlasele tähendab

**Fakt:** Kaks järglast mõõdavad vastupidiseid voorusi: Terminal-Bench
annab 8 tundi ja nõuab kõigi kontrollide läbimist pikal terminalitööl
(71,21% tipp), FrontierCode nõuab hooldaja heakskiitu ja karistab
liigset ulatust (50,2% tipp, mediaan 26,5%). Kumbki ei ole küllastunud.
**Teooria:** SWE-bench ajastu üks number asendus mõõtmisvektoriga:
versioon + kontrollija + scaffold + katsed + hind lahendatud ülesande
kohta. Mudeli kaart pakist H vajab koodivälja juurde need viis
alamvälja, muidu korratakse sama viga, mis tegi Verifiedi numbrid
võrreldamatuks juba enne küllastumist.
**Teooria:** Eesti koodiülesannete komplekt (järjekorra teema 48) peaks
kopeerima FrontierCode rubriigi, mitte SWE-bench testi: eesti
kommentaarid, käändevormid stringides ja hooldaja stiil on just see
kiht, mida testid ei näe ja kus avatud mudelid mõõdetavalt kaotavad.

## Allikad

- Terminal-Bench 4.1 tabel ja 15.12.2026 snapshot:
  https://benchlm.ai/benchmarks/terminal-bench
- Terminal-Bench 4.1 muutused, ümberhindamine, hinnad:
  https://capitalandcompute.net/blog/terminal-bench-4-1/
- Terminal-Bench ülesehitus ja kategooriad:
  https://lizard.build/blog/terminal-bench
- Roder CLI CPU-only väide:
  https://roder.sh/blog/terminal-bench-4-1-benchmark/
- Vals AI Terminal-Bench 4.1 metoodika:
  https://www.vals.ai/benchmarks/terminal-bench-4-1
- FrontierCode 2.0 tabel, kolm rida, blokeerijad:
  https://codingfleet.com/blog/frontiercode-2-leaderboard-2026/
- FrontierCode 2.0 AA rida:
  https://www.benchleader.com/benchmarks/aa_frontiercode_20
- FrontierCode peegel 14.12.2026:
  https://benchlm.ai/benchmarks/frontiercode-2
- SWE-bench Verified küllastumine ja Pro audit:
  https://agentmarketcap.ai/blog/2026/11/13/swe-bench-verified-97-retire-solved-benchmark
- SWE-bench perekonna võrdlus:
  https://orkio.si/blog/ai-coding-benchmarks
- Uudiste kontrolli tracker:
  https://spacesheep.dev/@osomishka/ai-model-releases-tracker
