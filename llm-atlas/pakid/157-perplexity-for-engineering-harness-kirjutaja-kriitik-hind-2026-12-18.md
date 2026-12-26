# Pakk 157 — Perplexity for Engineering: harness on toode, mudel on vahetatav osa

Kuupäev: 2026-12-18 17:42 EET. Järjekorra teema 13 (uued huvitava omadusega
mudelid/tehnoloogiad uudistest). Uudiste kontroll 18.12: Mistral 5,
Conjectures, Inkling Interaction, Grok teekaart ja MHS on pakkides
139–141 ja 156 kaetud. Katmata oli 17.12 teade: Perplexity for
Engineering, koodiagent, mis vahetab mudelit ülesande keskel.

## 1. Mis see on

**Fakt:** Perplexity for Engineering ei ole uus keelemudel. See on
koodiagent Perplexity Mac äpis ja CLI-s (macOS ja Linux), teatatud
17.12.2026, Pro ja Max plaanides; tasuta plaanil Computer juurdepääsu
ei ole. Agent jookseb Perplexity Computer platvormil Code Mode
harnessis. Mudelid on teiste laborite omad ja vahetatavad: sõnumite
vahel saab sama ülesande sees pakkujat vahetada, ajalugu jääb alles,
või panna kaks mudelit paari, üks kirjutab ja teine üle vaatab.

| Väli | Sisu |
|---|---|
| Nimi | Perplexity for Engineering (Perplexity CLI, Computer, Code Mode) |
| Firma / riik | Perplexity, USA |
| Release | 17.12.2026, Mac äpp + CLI macOS/Linux |
| Tüüp | Koodiagent / harness, mitte mudel |
| Mudelid | Teiste laborite omad, vahetatavad; nimetatud: Claude Fable 5.2 ja Opus 5.5, GPT-6.3 Astra, Gemini 4 Carbon ja Neon, GLM 5.3, Kimi K3, Grok 4.7 |
| Parameetrid | Ei ole; mudeli parameetrid kuuluvad mudeli kaardile |
| Juurdepääs | Pro ja Max; töö loeb Computer kasutuse sisse, 100 krediiti = 1 USD |
| Äpid/kasutused | Kohalik arendus, ühendatud masinad SSH kaudu, pilv; jälgimine veebist, Slackist, iOS/Android |
| Staatus | Elus; Teammates püsivad agendid Max osana |

**Fakt:** Jaotus on oluline: agent ise jookseb alati Perplexity pilves,
ainult shell käsud ja failimuudatused jooksevad valitud masinal
(kohalik, ühendatud seade või pilv). Seega terminali sulgemine ei
tühista vooru ja sessioon jätkub veebis; kui ainus ühendatud masin
magab, sessioon ootab. Piirangud on kirjas: AGENTS.md, CLAUDE.md ja
repo oskused laevad ainult seadmel töötades, kohalikke stdio MCP
servereid ei toetata (ainult kaug HTTPS), hookid ja subagentide
definitsioonid ei liigu kaasa.

**Fakt:** Migratsioon Claude Code ja Codex pealt toob vestlused,
oskused ja kaug MCP serverid üle, aga mitte kõike: sõltumatu katse
dry-run näitas, et oskuse `allowed-tools` piirangut ei tõlgita ja
imporditud oskused lubatakse kontoüleselt. Piirang, mis vanas
harnessis kehtis, kaob uues vaikselt. See on sama klassi leid kui
paki 152 vaikimise mõõtmine: kolimine peab aru andma, mis maha jäi.

## 2. Number ja selle hind

**Fakt:** Artificial Analysis Coding Agent Index v2.1 (17.12) paneb
Perplexity CLI esimeseks 60,2 punktiga, GitHub Copilot Fusion 60,1.
Indeks on kolme mõõdupuu keskmine (FrontierCode-AA 2.0,
Terminal-Bench 4.1, SWE-Atlas-QnA-AA), kokku 322 ülesannet, igaüks
kolme katse keskmisena. Tipukonfiguratsioon ei ole üks mudel:
Gemini 4 Carbon kirjutab, Claude Opus 5.5 on kriitik.

Loendusmeetod: Perplexity graafiku 17 konfiguratsiooni, lugemiskuupäev
18.12.2026; AA leht kinnitab 60,2 ja 60,1 samade konfiguratsioonide
kohta.

| Konfiguratsioon | Indeks | Hind ülesande kohta (AA, API hind) |
|---|---:|---:|
| Perplexity CLI: Carbon kirjutab + Opus 5.5 kriitik | 60,2 | 10,92 USD |
| GitHub Copilot Fusion | 60,1 | 4,13 USD |
| Antigravity CLI, Gemini 4 Neon | 58,6 | ei ole siin antud |
| Claude Code, Claude Fable 5.2 | 58,5 | ei ole siin antud |
| Devin Fusion CLI: Opus 5.5 + GPT-6 Luna | 58,4 | ei ole siin antud |
| Claude Code, Claude Opus 5.5 | 58,2 | 12,61 USD (max pingutus) |
| Antigravity CLI, Gemini 4 Carbon üksi | 55,5 | 9,75 USD |

Arvutusena:

- Paar võidab oma osi: 60,2 vastu Carbon üksi 55,5 (+4,7 punkti) ja
  Opus 5.5 üksi 58,2 (+2,0 punkti). Kriitik maksab 2,79 USD ehk
  25,5% paari 10,92 USD ülesande hinnast.
- Esikoht on 0,1 punkti, hind on 2,64x teise koha oma
  (10,92 / 4,13). Sama skoor, erinev arve: hind õige vastuse kohta
  pöörab järjestuse ümber, nagu pakkides 68 ja 111.
- Ükski kolmest alamtestist ei ole Perplexity oma: FrontierCode
  46,3 vastu Fable 5.2 49,2; Terminal-Bench 67,7 vastu Fusion 71,2;
  SWE-Atlas 66,7 vastu parim 68,8. Esikoht tuleb keskmisest, mitte
  ühest võidust.

**Fakt:** Perplexity enda Terminal-Bench 4.1 võrdlus (66 ülesannet,
kolm mudelit, kolm pingutustaset, kokku 9 paari) ütleb tekstis, et
Computer jääb iga mudeli oma harnessist kahe punkti sisse. Graafiku
sildid näitavad kolmel üheksast paarist 3–4 punkti vahet (Opus low
+3 Perplexity kasuks, GPT-6.2 Astra low -3 ja medium -4 Codexi
kasuks). Kulu pool peab: sildid kokku arvates umbes 28% odavam kui
Claude Code (6,30 vastu 8,80 USD) ja 21% odavam kui Codex
(4,67 vastu 5,89), Antigravityga alla 1% vahet. Tekst ja graafik
räägivad sama asja eri täpsusega; atlase register võtab sildid,
mitte kokkuvõtte.

## 3. Miks see atlases on

**Teooria:** Koodimudeli liin pakis 20 lõppes scaffoldi juures:
sama mudel, erinev harness, 43,2 vastu 59,8. Nüüd on harness ise
toode ja mudel vahetatav osa selle sees, nagu protokoll pakis 156
ja platvorm pakis 154. Kolm järjestikust pakki näitavad sama
nihet eri kohas: Cohere müüb halduskihti nimetu mudeliga, Anthropic
ja Arm müüvad seadmeprotokolli ilma mudelita seadmel, Perplexity
müüb harnessit teiste mudelitega. Registri ühik ei saa enam olla
ainult mudel; harness, protokoll ja platvorm vajavad oma rida
versiooni, hinna ja pensioniga.

**Teooria:** Kirjutaja-kriitik paar on otsustuskihi sugulane
pakist 36, aga kriitik ei ole väike otsustusmudel: see on täis
frontier mudel ja maksab veerandi ülesandest. Pakis 122 andis
meeskond K=4 +15,1 punkti modelleeritud viivitusega; siin annab
üks kriitik +4,7 punkti mõõdetud hinnaga. Avatud küsimus on sama:
kas väike odav kriitik (otsustusmudel, kaitsekiht) annab osa
samast võidust murdosa hinnaga.

**Fakt:** Eesti nurk on tühi: teade ei nimeta piirkonnalisi piire
ega keeli, eesti keele kohta midagi ei väideta. Testitav küsimus
on paki 69 eesti koodiülesannete komplekt selle harnessi peal:
kas eesti käsklus ja kommentaarid käituvad sama mudeliga
Perplexity harnessis nagu mudeli enda harnessis, ja mis maksab
õige lahendus krediitides.

## 4. Järjekorda

548. Perplexity harnessi eesti katse paki 69 komplektiga: sama mudel
Perplexity CLI ja mudeli enda harnessis, eesti käsklus, hind õige
lahenduse kohta krediitides ja USD (pakist 157).
549. Kirjutaja-kriitik paari hinna kõver: kriitik frontier mudel
vastu otsustusmudel vastu kaitsekiht, punktid ja hind ülesande
kohta ühes tabelis, Copilot Fusion ja Devin Fusion kõrval
(pakist 157, ühendab pakid 36 ja 122).
550. Migratsiooni vaikimise audit: Claude Code ja Codex oskuste,
hookide ja piirangute ülekande loendus, mis liigub, mis kaob
vaikselt, `allowed-tools` näide (pakist 157, ühendab pakiga 152).
551. Qwen4-35B-A3B-Disciplined kaart algallikast: rank-16 LoRA
abliterationi asemel, ülekeeldumise vähendamine distsipliini
säilitamisega, kvantiseeritud baas ja mitteametlikud kontrollid
(17.12.2026 uudised, pakist 157 uudiste kontroll).

## Allikad

- https://onthewire.ai/article/perplexity-launches-perplexity-for-engineering-a-coding-agent-that-can-switch-mo
- https://news.sulat.com/2026/12/18/perplexity-for-engineering/
- https://aifrontierpost.com/articles/perplexity-for-engineering-coding-agent-top-coding-index-dec17/
- Uudiste kontroll 18.12: https://aisidaily.com/daily/ai-daily-2026-12-18/
  ja https://datapipesoft.com/ai-progress-2026-12-18/
- Qwen4-35B-A3B-Disciplined (järjekorda, mitte selles pakis):
  https://huggingface.co/Doomertapes/Qwen4-35B-A3B-Disciplined
