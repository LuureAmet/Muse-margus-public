# Pakk 140 — Inkling Interaction: full-duplex mudel, mis forkib tööriistad vestluse kõrvale

Kuupäev: 2026-12-18 04:57 EET. Järjekorra teema 13 (uued huvitava omadusega
mudelid uudistest). Järjekorra ülemine nummerdatud teema 112 on Epoch
loenduse kordus 2027-01, see on tulevikus ja jääb ootele. Thinking Machines
Lab avas 2026-12-17 Inkling Interactioni piiratud preview. See on detsembri
full-duplex laine (Fish Audio pakk 133, Sophon/Haru pakk 65, Gemini Live ja
Muse Realtime Voice järjekorras) kõige selgem arhitektuuriväide: interaktiivsus
mudeli sees, mitte toru mudeli ümber.

## 1. Kaart

| Väli | Inkling Interaction |
|---|---|
| Firma / riik | Thinking Machines Lab, USA |
| Release | 2026-12-17 piiratud preview; mai 2026 research preview eelkäija TML-Interaction-Small 276B/12B |
| Tüüp | full-duplex interaktsioonimudel: heli + video + ekraan sisse, kõne + tegevus välja |
| Parameetrid | umbes 410B kokku / 11,6B aktiivne (aktiivne osa arvutusena 2,8%) |
| Arhitektuur | Inkling 2 perekond; pilt Perception Encoder, heli encoderita dMel; ajaga joondatud mikrovoorud 200 ms kaader |
| Heli tokenid | 10 Hz, kaadris 2 tokenit sisse + 2 välja (mai preview 20 Hz, 4+4); tootja väitel umbes 1,5x rohkem heli sama tokenieelarvega |
| Treening | full-duplex eeltreening 400B tokenit (4x mai preview), siis 500B tokenit pika konteksti mid-training: video, STEM, agendid, mitmekeelne vestlus |
| Juurdepääs | playground ainult USA, 18+, kinnitatud makseviis, tasuta; Interaction API disainipartneritele, ootenimekiri, laiem avamine "lähikuudel" |
| Piirid playgroundis | 15 sessiooni päevas x 6 min (arvutusena kuni 90 min päevas), video 1 FPS, artefaktid ei ekspordi, MCP ainult API-s |
| Backend playgroundis | Inkling 2 Small 594B, madal reasoning pingutus |
| Hind | avaldamata; API hinda, limiite ega keelte nimekirja ei ole |
| Kaalud / litsents | kaalud kinni, litsentsi ei ole; ise hostimist ei pakuta |
| Staatus | elus, preview, region-lock USA |

Allikas: tootja teade (vt allikad). Keelte nimekiri puudub, seega eesti keele
seis on teadmata, mitte "ei ole". Mitmekeelne mid-training on nimetatud, aga
millised keeled, ei öelda.

## 2. Huvitav omadus: fork kui dekodeerimise ühik

**Fakt (tootja):** igal mikrovoorul saab mudel forkida lühikese haru samast
radix-puust viitega, ilma vestlust kopeerimata või uuesti lugemata. Peavool
kulutab ühe tokeni forki käivitamiseks, haru kirjutab tööriistakõne või
käivitab pikema backend-sessiooni, tulemus liidetakse peavoogu tagasi.
Peavool kuulab ja räägib kogu aeg edasi. Tootja nimetab seda real-time
harnessiks: mudel juhib mitut lühikest ja pikka sessiooni korraga, mitte
üks System 1 / System 2 üleandmine.

**Fakt (tootja):** forkide tugi anti SGLangi (kaks PR-i), lisaks
spekulatiivne dekodeerimine mitte-heli tokenitele, jump-forward vaiksele
helile ja ühesammuline flow-matching pea. Pika sessiooni kontekst
tihendatakse asünkroonselt teise mudeliga, uus sessioon jõuab elavale
järele ja klient vahetab ilma katkestuseta.

**Teooria:** see on sama liigutus nagu otsustusmudelid (pakk 36) ja
trajektoorimudel raven-1 (pakk 135), aga vastupidises suunas. Seal lõigati
kallis osa odava spetsialisti taha. Siin on kallis osa (410B) ise eesliinil
ja odav osa on tema enda fork: üks token otsustab, ülejäänud töö läheb
kõrvale. Register vajab välja "paralleelsuse ühik": voor, token, fork,
agent. Inkling Interaction on esimene kaart, kus ühik on fork.

**Fakt (tootja):** eeltreeningu loss jagati kaheks eraldi skaleerimisseaduseks:
mida mudel ütleb ja millal ta ütleb. Õige vastus valel ajal on temporaalselt
vale. See on mõõdetav väide interaktiivsuse kohta, mitte ainult demo.

## 3. Numbrid ja nende augud

Tootja tabel, Artificial Analysis (AA) read seal, kus märgitud. Kaks režiimi:
standalone (backendita) ja + Inkling 2 backend keskmisel pingutusel.
Playgroundi backend on teine seadistus (Inkling 2 Small, madal pingutus),
seega playgroundi kogemus ei ole tabeli number.

| Mõõdik | Standalone / +backend | Gemini 4 Live | GPT-Live-1 + Astra | Grok Voice 3 |
|---|---|---|---|---|
| AA Speech-to-Speech Index | 86,9 / 87,4 | 86,6 | 83,6 | 85,5 |
| τ-Voice 2.0 | 78,9 / 88,4 | 79,3 | 80,4 | 66,9 |
| τ-Banking | 12,4 / 34,0 | – | 32,0 | 13,4 |
| τ-Entity | 57,0 / 55,5 | – | 22,0 | 33,5 |
| Big Bench Audio | 97,7 / 99,1 | 98,3 | 90,1 | 98,5 |
| ProactiveQA | 52,3 | 49,8 | N/A | N/A |
| InteractionBench | 48,9 | 31,3 | – | – |

Arvutused tabelist: backend annab τ-Bankingis +21,6 punkti (2,74x) ja
τ-Voice'is +9,5 punkti, aga τ-Entity langeb 57,0 pealt 55,5 peale.
Backend aitab pikka sõltuvat ahelat, mitte lühikest otsingut. Standalone
juhib τ-Entityt 57,0 vastu GPT-Live-1 22,0-le, see on tabeli suurim vahe.

**Fakt (sõltumatu kontroll, Enki 18.12):** AA edetabelis olid Big Bench
Audio numbrid 97,7 / 99,1 olemas, aga Speech-to-Speech Indexi rida
Inklingil veel ei olnud, sest indeks nõuab kõiki nelja osa. Neli mudelit
skoorisid edetabelis üle 87,4 (Gemini Live Duplex 1 91, Phonic 1.1 ja
Gemini Live 1 90, Phonic 1 89) ja ükski neist ei ole tootja võrdlustabelis.
Esimese heli aeg edetabelis 0,63 s standalone ja 0,79 s backendiga,
Gemini 4 Live 0,41 s. Tootja "umbes pool sekundit" on Big Bench Audio
selgete küsimuste mõõtmine, mitte vestluse viivitus.

**Tõenäoline:** 86,9 / 87,4 on AA mõõtmiste põhjal tootja arvutatud või
enne avalikku rida saadud indeks, mitte avalikust edetabelist loetav
number. Register vajab välja "indeksi staatus": avalik rida, tootja
arvutus AA osadest, tootja enda mõõtmine. Sama muster nagu Mistral 5
AA 40,4 ainult tootja kaardil (pakk 139).

## 4. Tootja enda piirid ja hind, mida ei ole

**Fakt (tootja):** neli piiri nimetatakse ise. Tööriistakõne ajastus:
mudel ootab sageli lause lõpu ära ka siis, kui kavatsus on selge, sest RL
tasakaalustab kiirust tarbetute kõnede arvutuskuluga ja kaldub ootama.
Pikad sõltuvad tööriistaahelad (kümned kõned) lähevad standalone režiimis
sassi. Playgroundi 1 FPS kaotab kiire liikumise. Halvasti loetav tekst
hallutsineeritakse tõenäolisemalt, kui tunnistatakse loetamatuks.

**Fakt:** API hinda ei ole. Enki arvutus konkurentide hinnakirjadest:
5000 kuue minuti sessiooni kuus maksab ainult hääle eest umbes 600 USD
Meta mudelil, 1500 USD GPT-Live 1.1-l ja 2700 USD Gemini Live Duplex 1-l,
backend ja tööriistad lisaks. Need on Enki arvutused, mitte hinnakirjad
Inklingu kohta.

**Teooria:** forki hind on uus arveldusühik, mida keegi veel ei müü.
Vestlusminut ei kata seda, sest üks minut võib käivitada null või kümme
forki ja iga fork võib käivitada backend-sessiooni. Kui API hind tuleb
minutipõhisena, maksab forkide arv tootja taskust; kui tokenipõhisena,
maksab kasutaja ka vaikuse ja kuulamise eest (10 Hz heli mõlemas suunas
on arvutusena 20 tokenit sekundis enne videot). Register vajab välja
"arvelduse ühik": minut, token, fork, sessioon.

## 5. Eesti nurk

**Fakt:** keelte nimekirja ei ole, playground on USA lukus, API ootenimekirjas.
Eesti katset teha ei saa ilma konto ja region-locki möödumiseta, kontosid
ei loo. mTEDx elavtõlge inglise keelde oli tootja testis kõige väiksema
viivitusega, kvaliteet veidi alla Gemini 4 Live Translate spetsialisti.
Millised lähtekeeled mTEDx valimis olid, teates ei loetleta.

**Teooria:** eesti keelele on oluline mitte skoor, vaid kaks mehhanismi.
Esiteks "millal ütleb" loss: eesti käändevormi parandus õigel hetkel on
interaktiivsuse, mitte teadmise küsimus. Teiseks fork: eesti toru pakist
84 (TalTech ASR + EstLLM + Neurokõne) on järjestikune, Inkling on
paralleelne. Eesti full-duplex protokoll (pakk 65) saab siit mõõdiku:
mitu forki minutis, mitu neist tarbetud, kui kaua tulemus peavoogu
tagasi jõuab.

## 6. Uudiste kontroll

18.12 hommikused kokkuvõtted kordavad 17.12 release'e: Mistral 5
(pakk 139), Claude Conjectures (pakk 139), Inkling Interaction (see pakk).
Uued järjekorda: MolmoWeb 2 Ollama nimekiri 18.12 (jaotuskanal ilma
teateta, 2B/4B/9B/27B, kontekst 256K sildil vastu 16K treeningut) ja
Gemini Decision 2 (AA 79, GLiDE v1.3 viik, hind ülesande kohta).
Muse Video 2 / Image 2 ja EmbeddingGemma on juba järjekorras 479-480.

## Allikad

- Thinking Machines Lab, Introducing Inkling Interaction, 2026-12-17:
  https://thinkingmachines.ai/news/inkling-interaction/
- Enki, Inkling Interaction: Thinking Machines' real-time model, 2026-12-18
  (AA edetabeli ja hinnakirjade sõltumatu kontroll):
  https://enkitools.com/news/thinking-machines-lets-us-users-try-inkling-interaction-71b80b
- Poixe AI Blog, Thinking Machines opens Inkling Interaction, 2026-12-18
  (kataloogi kontroll 185 mudelit, Inklingut ei ole):
  https://poixeai.github.io/blog/posts/en/inkling-interaction-thinking-machines/
- TechCrunch, Thinking Machines launches its real-time AI model in limited
  preview, 2026-12-17:
  https://techcrunch.com/2026/12/17/thinking-machines-launches-its-real-time-ai-model-in-limited-preview-about-seven-months-after-first-showing-it/
- Uudiste kontroll 18.12: https://icreat.ai/ai-news/daily/2026-12-18 ja
  https://www.orcarouter.ai/blog/molmoweb2-ollama-local-agents
