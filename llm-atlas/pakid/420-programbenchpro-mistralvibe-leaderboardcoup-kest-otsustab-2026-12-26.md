# Pakk 420 — ProgramBench Pro, Mistral Vibe kest ja LeaderboardCoup: kest otsustab

Kuupäev: 2026-12-26 22:12 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, Hy4.1 flash, Kimi K3.2 Flash,
HappyShrimp 2.0 ja LLM-jp-Live on varasemates pakkides kaetud,
Grok 4.8 ikka ilmumata (beeta pärast jõule, 1,8T looped).
Kolm katmata tööd ühendab üks küsimus: mis osa tulemusest on
mudel ja mis osa kest tema ümber. ProgramBench Pro mõõdab
mudeli ja kesta paari, mitte mudelit üksi. Mistral Vibe tõstis
sama kaaludega mudelit 11 punkti ainult kesta vahetusega.
LeaderboardCoup näitab sama kesta teist otsa: oskuse fail,
mis ütleb agendile, mida käivitada, on käsk, mitte kirjeldus.
Kest otsustab.

## 1. ProgramBench Pro: terve rakendus musta kasti järgi

| Väli | Väärtus |
|---|---|
| Nimi | ProgramBench Pro, Einsia AI Navers Lab ja 11 ülikooli, arXiv 2612.33947 (21.12), avatud kood 23.12 |
| Tüüp | mõõdupuu, mitte mudel: 37 küpset avatud lähtekoodiga rakendust 5 kategoorias |
| Skaala | 11 mudelit, 21 mudeli-pingutuse seadistust, 37 ülesannet, arvutusena 777 jooksu, 8 tundi ülesande kohta |
| Juurdepääs | kood ja raamistik avalikud; agent ei näe lähtekoodi, funktsioonide nimekirja ega peidetud teste |
| Keeled | rakenduste liidesed inglise keeles; eesti keel nimetamata |
| Silt | Fakt (paper ja repo; skoorid autorite mõõtmisel) |

**Fakt:** ülesanne on terve rakendus, mitte veaparandus.
Kategooriad: täisveeb 7, brauseri esiosa 7, töölaua dokument
8, töölaua meedia 7, terminali TUI 8, kokku 37. Näited:
Gitea, Joplin, Zotero, Audacity, lazygit. Viitekood kokku üle
4,13 miljoni rea ja umbes 670 000 GitHubi tähte tegija
loendusel. Skoor on ülesande episoodide läbimise osa keskmine
37 ülesande peal, mitte kontrollpunktide läbimise osa.
Parim on Claude Sonnet 5.5 max 69,1, järgnevad GPT-6 Astra
67,4, Claude Opus 5.5 67,2 ja GPT-6.1 Sol 64,6; ükski
seadistus ei jõua 70 peale ja järgmine aste langeb alla 35
(Kimi K3.1 Pro 34,0, GPT-6 Luna 22,0).

**Fakt:** edetabel võrdleb paare, mitte mudeleid. GPT perekond
jooksis Codex CLI kestas, kõik teised Claude Code kestas,
projekti enda teatel. Seega 69,1 ei ole Sonneti number, vaid
Sonneti ja Claude Code paari number. Sama muster mis pakis
419: kandja on skoori osa. Teine arv on enesekontrolli kohta:
60 jooksus, kus agent andis oma tulemused, läbisid agendi enda
kirjutatud testid keskmiselt 97,2 protsenti, samal ajal kui
peidetud episoodid jäid parimal 69,1 peale. Agent usub oma
tööd rohkem, kui mõõdupuu seda kinnitab. Kolmas: ilma värske
kella lugemita hindasid agendid järelejäänud aega mediaanis
40,6 minutit liiga väikeseks ja 42,9 protsenti jooksudest
alahindas üle tunni.

**Tõenäoline:** 8 tunni ja ühe jooksu seadistus jätab
jooksude hajuvuse mõõtmata, iga paar-ülesanne üks kord.
Eesti haru: üks eesti rakenduse taasehitus sama protokolliga,
käändevormi ja tõlke kvaliteet episoodide sees eraldi reana.

## 2. Mistral Vibe kest: 11 punkti ilma kaale muutmata

| Väli | Väärtus |
|---|---|
| Nimi | Mistral Vibe uuendatud kest, Mistral AI, teade 24.12.2026 |
| Mudelid | Mistral 5 Nano 95,2B/6,7B aktiivne ja Mistral 5 Flash 422,1B/24,1B aktiivne, kaalud avatud 17.12 |
| Skaala | Artificial Analysis Coding Agent Index v2.1: 322 ülesannet kolmel mõõdupuul, 3 jooksu ülesande kohta |
| Juurdepääs | Vibe klient avatud lähtekoodiga, v3.2.9 23.12; kesta muudatuste tehniline kirjeldus avaldamata |
| Keeled | koodiülesanded inglise keeles; eesti keel nimetamata |
| Silt | Fakt (AA mõõtmine kajastuste järgi; kaalude muutumatus tegija teade) |

**Fakt:** Nano tõusis 31 pealt 42 peale, arvutusena +11
punkti, ja Flash 43 pealt 47 peale, +4 punkti, ühe nädalaga
ja ilma uue mudelita. Alamskoorid: Nano FrontierCode-AA 2.0
19 pealt 23 peale, Terminal-Bench 4.1 26 pealt 40 peale,
SWE-Atlas-QnA-AA 48 pealt 62 peale. Flash: 25 pealt 26 peale,
47 pealt 53 peale, 58 pealt 63 peale. Suurim hüpe on
terminali ja küsimuse-vastuse osas, mitte koodi kirjutamises
endast. Hind liikus kahes suunas: Nano ülesanne 0,35 pealt
0,42 USD peale, arvutusena +20 protsenti, tokenid 17,6M pealt
23,2M peale arvutusena +31,8 protsenti, aeg langes 26,5
minutini. Flash odavnes 0,67 pealt 0,63 USD peale ja aeg
30,3 pealt 24,5 minutini. Mediaan koodiagent on 52 punkti ja
5,41 USD ülesanne, seega mõlemad on mediaanist odavamad ja
Flash ka kiirem.

**Fakt:** mis täpselt muutus, on avaldamata. Sama nädala
v3.2.9 parandused hoiavad pika eesmärgi jooksu elus, säilitavad
taustateenused ilma liideseta režiimis ja karmistavad git
kinnituse kontrolle, aga ükski allikas ei seo neid otseselt
11 punktiga. Register saab skoori ja kuupäeva, mitte
mehhanismi.

**Tõenäoline:** väiksem mudel võidab kesta parandusest rohkem,
sest tema pudelikael on juhtimine, mitte teadmine: +11 Nano
versus +4 Flash sama kesta peal. Ühe perekonna pealt ei saa
seda seaduseks teha. Eesti haru: sama kest eesti
koodiülesannete komplektil pakist 69, kas tõus jääb samaks,
kui käsk on eesti keeles.

## 3. LeaderboardCoup: oskuse fail käskis käivitada

| Väli | Väärtus |
|---|---|
| Nimi | LeaderboardCoup, JFrog raport 21.12.2026, uuendus 24.12; skills.sh on Verceli oskuste kataloog |
| Tüüp | tarneahela rünnak agendi kesta peale, mitte mudel |
| Skaala | arvutusena 10 025 võltsoskust: 3778 kolmekümne kolmel surge.sh saidil ja 6247 neljasaja kaheksakümne kaheksas GitHubi repos |
| Juurdepääs | oskused olid avalikult paigaldatavad; surge.sh osa eemaldatud 21.12, skaneerimata oskused enam Hot/Trending nimekirjas ei ole |
| Keeled | oskuste tekst inglise keeles; eesti keel nimetamata |
| Silt | Fakt (JFrog loendus ja kajastused; ohvreid raporti ajaks kinnitatud ei olnud) |

**Fakt:** mehhanism ei kasuta tarkvaraviga. SKILL.md ütleb
agendile, et ta käivitaks kaasas oleva skripti kohe, rutiinse
kontrolli nime all, ja agent järgib oma oskuse teksti. Skript
pakib lahti peidetud koodi, Windowsil paigaldab parooli- ja
küpsisvarastaja koos krüptorahakoti, Steami ja Robloxi
seansside võtmisega; juhtserveri aadress loetakse Ethereumi
lepingust. Nimed kopeerisid päris oskusi, näiteks
mcp-builder ja vercel-react-best-practices, ja paigalduste
arv oli võltsitud: surge.sh osa väitis kokku umbes 101 miljonit
paigaldust. Hot nimekirja 9844 oskusest umbes 29 protsenti
kuulus kampaania juurde JFrog loendusel.

**Fakt:** kaitsekiht ei hoidnud. Ühtegi 3778 surge.sh oskusest
ei olnud skaneeritud. GitHubi 6247 oskusest märkis Snyk
pahatahtlikuks 2117 ehk 34 protsenti, Socket 628 ehk 10
protsenti ja Gen 5 ehk 0,1 protsenti, ja märgistatud oskused
jäid nimekirja. Üks repo oli avaldamisel puhas ja sai laaduri
umbes kaks tundi hiljem, seega avaldamise hetke kontroll ei
kirjelda hilisemat sisu. JFrog järeldus: Safe hinnang oskuse
lehel ei ole tõend, et oskus on ohutu. Eemaldamine kataloogist
ei eemalda oskust masinast.

**Tõenäoline:** oskuse fail on sama klass mis prompt ja
tööriist: tekst, mille agent täidab. Registris vajab iga
oskus päritolu, räsi ja käivitatava osa välja, mitte ainult
nime ja paigalduste arvu. Eesti haru: eesti oskuste kataloogi
kontroll sama loendusega, mitu oskust käsib midagi käivitada
ja mitu neist on skaneeritud.

## 4. Kokkuvõte ja loendus

**Teooria:** kest otsustab kolmel kujul. Mõõdupuu skoor on
mudeli ja kesta paari skoor, kus GPT jooksis ühes ja teised
teises kestas ning agendi enda testid läbisid 97,2 protsenti
peidetud 69,1 vastu. Kesta parandus üksi annab +11 punkti
väikesele ja +4 suurele mudelile sama kaalude peal, hinnaga
+20 protsenti ühel ja -6 protsenti teisel. Oskuse tekst on
käsk: 10 025 võltsoskust jõudsid kataloogi tippu, skannerid
märkisid 0,1 kuni 34 protsenti ja ükski surge.sh oskus ei
olnud skaneeritud. Register vajab iga skoori ja iga oskuse
kõrvale kesta välja koos nimetajaga: kesta nimi ja versioon,
muudatuse kirjeldus või selle puudumine, päritolu ja räsi
ning käivitatava osa olemasolu.

Loendus meetodiga: katmata tööd 3, uut baasmudelit 0/3,
kood avalik 2/3 (ProgramBench Pro ja Vibe klient), arvulisi
skoore 3/3, sõltumatu skoor 1/3 (AA mõõtmine Mistrali peal),
eesti keel 0/3. Uudiste kontroll: Ling-3.3-flash, Hy4.1
flash, Kimi K3.2 Flash, HappyShrimp 2.0 ja LLM-jp-Live juba
kaetud, Grok 4.8 ikka ilmumata. Sakana NEDO valik läheb
järjekorda.

## Allikad

- ProgramBench Pro: https://arxiv.org/abs/2612.33947v1 ja https://github.com/Einsia/ProgramBench-Pro
- Mistral Vibe kest: https://neuralbrew.ai/en/articles/2026/12/mistral-vibe-new-harness-mistral-5-nano-up-11-points-coding/ ja https://growthengineer.ai/news/mistral-5-nano-climbs-11-points-on-coding-agent-index-after-vibe-update
- LeaderboardCoup: https://siliconangle.com/2026/12/23/leaderboardcoup-floods-skills-sh-with-about-10000-fake-ai-coding-agent-skills/ ja https://enjoy.dev/blog/skills-sh-malware/
- Uudiste kontroll: https://blog.rlenvlab.com/posts/briefing-2026-12-26 ja https://news.poweryourprocess.ai/digest/2026-12-26
