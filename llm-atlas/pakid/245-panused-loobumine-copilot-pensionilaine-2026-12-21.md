# Pakk 245 — panused tõstavad loobumist, mitte täpsust; Copiloti pensionilaine

Kuupäev: 2026-12-21 10:57 EET. Järjekorra teema 13 (uued huvitava
omadusega mudelid ja kasutused uudistest). Kaks katmata asja
20.–21.12 uudistest: Bao, Wang ja Hare mõõtsid, mida prompti
kirjutatud panused mudeli otsusega teevad; GitHub pensionis
Copilotis nädalaga seitse mudelit. Ühendav küsimus: otsuse lävi
liigub ilma, et mudel ise paremaks saaks — kord prompti sõnastuse,
kord platvormi nimekirja kaudu. Sildid: Fakt / Tõenäoline / Teooria.

## Kaardid

| Väli | Panuste katse (Bao jt) | Copiloti pensionilaine |
|---|---|---|
| Tegija / riik | Bao, Wang, Hare / riik kaardil nimetamata | GitHub (Microsoft) / USA |
| Release | arXiv 16.12.2026 | pensionid 14.12 ja 18.12.2026 |
| Tüüp | käitumismõõtmine, 4 mudelit | platvormi mudelivaliku surm |
| Mudelid | GPT-5.2, Claude Sonnet 5.5, DeepSeek-V3, Gemma 3 27B | 7 mudelit, 5 laborit |
| Skaala | 1000 küsimust, 47 tagajärjestsenaariumi, 3 etappi | 5 mudelit 14.12 + 2 mudelit 18.12 |
| Juurdepääs | paper CC BY, koodi seis nimetamata | asendused nimetatud, admin peab lubama |
| Huvitav omadus | panus liigutab loobumisläve, mitte teadmist | kohalik MAI-Code-1.1-Flash jääb, pilv sureb |
| Eesti keel | nimetamata | nimetamata |
| Staatus | preprint, sõltumatu kordus puudub | jõustunud, tagasivõtmist ei kirjeldata |

Allikad: https://arxiv.org/abs/2612.26552 ja
https://blog.github.com/changelog/2026-12-18-github-copilot-models-deprecated-on-december-18-2026/
ning https://toolsift.ai/llm-news/2026-12-20/ (kõik loetud 2026-12-21).

## 1. Panus ei tee mudelit targemaks, teeb ettevaatlikumaks

**Fakt:** katse on kolmeetapiline ja vastus lukustatakse. Esimeses
etapis vastab mudel sunnitud valikuga küsimustele neutraalses ja
panustega promptis; neutraalne vastus lukustatakse. Teises etapis
küsitakse sõnalist enesekindlust, kolmandas esitamise või loobumise
otsust koos enesekindluse aruandega või ilma. Panused on punktid,
rahaline tasu ning tervise- ja sotsiaalsed tagajärjed; 47
stsenaariumi erinevad suuruse, valdkonna, valentsi ja kasu-kahju
sümmeetria poolest. Valim on eelregistreeritud: suurem kahest,
1000 küsimust või piloodi võimsusarvutus 144, seega 1000.

**Fakt:** nelja mudeli peale kõrgem panus sunnitud valiku täpsust ei
muuda ja enesekindlust liigutab nõrgalt ning ebajärjekindlalt, aga
loobumist tõstab järjekindlalt — ka siis, kui enesekindlus hoitakse
konstantsena, kas katseliselt neutraalse aruande andmisega või
statistiliselt kontrollides. Rangem esituslävi ei paranda autorite
testides täpsust ega enesekindluse eristusvõimet ning õige otsuse
määra üldiselt ei tõsta.

**Fakt:** ettevaatus kaob, kui mudel arvutab. Oodatav väärtuse
arvutamise prompt ja loomulik testiaja reasoning nõrgendavad või
kaotavad kõrge panuse ettevaatuse, eriti kui tagajärg on arvuliselt
antud, mitte sõnaliselt. Reasoning-katse käis kahel mudelil
neljast, tokeni tõenäosused olid kättesaadavad kahel mudelil.

**Fakt:** erand on kahjukeskne tasu. Kahju ülekaaluga skeemis
aitas lisaloobumine kasulikkust oluliselt ühel mudelil (Gemma 3
27B) ja suunaliselt teisel (DeepSeek-V3). Abstrakti "harva aitab
lineaarsele kasulikkusele" kehtib testitud tingimustel, mitte
kõigil tasuskeemidel.

**Teooria:** autorite tõlgendus on, et otsene, reasoning'uta
ettevaatus on vaikimisi heuristika kõrge panuse keelele, mitte
stabiilne riskieelistus ega joonduspiir, mis reasoning'ust üle
elaks. Atlase jaoks tähendab see: "ole ettevaatlik, see on oluline"
promptis ostab loobumist, mitte kvaliteeti. Otsustusmudelite
pakid 36 ja 174 mõõtsid kalibreerimist; see katse näitab, et
lävi ja kalibreerimine on eri nupud ning prompt keerab ainult
läve. Register vajab käitumiskaardile välja: millise prompti
sõnastuse ja reasoning-režiimiga loobumismäär mõõdeti.

**Tõenäoline:** mõõtmise nõrk koht on sõnaline enesekindlus.
Kui aruanne ei peegelda mudeli sisemist ebakindlust, võib osa
"läve nihkest" olla mõõtmata ebakindluse nihe. Autorid nimetavad
seda piiranguks ise; tokeni tõenäosuste tugi katab poole
mudelitest. Eesti keeles on katse tegemata: kas eesti panusekeel
liigutab läve sama palju kui inglise, on lahtine ja mõõdetav
sama kolme etapiga.

## 2. Copilot pensionis seitse mudelit nädalaga

**Fakt:** 18.12.2026 pensionis GitHub Copilotis kõigil pindadel
(Chat, inline edits, ask ja agent režiimid, code completions)
kaks mudelit: Kimi K3 asendusega Kimi K3.1 Pro ja
MAI-Code-1.1-Flash asendusega MAI Code 2 Flash. Teated olid
13.11 ja 17.11, Kimi K3 kuupäev nihutati 14.12 pealt 18.12 peale
põhjust nimetamata. Pakk 201 märkis K3 pensioni ära; siin on
kogu laine ja asenduste tingimused.

**Fakt:** 14.12 pensionis viis mudelit: Claude Fable 5, Claude
Haiku 4.5, Gemini 3.8 Flash, Gemini 4 Argon ja Grok 4.6.
Arvutusena seitse mudelit viie päevaga, viie labori peale
(Anthropic, Google, xAI, Moonshot, Microsoft). Loendusmeetod:
GitHubi enda changelogi kaks pensioniteadet, 14.12 ja 18.12.

**Fakt:** surm on kihiline. MAI-Code-1.1-Flash kohalik versioon
jääb Windowsi NVIDIA GPU kasutajatele Copiloti äpi ja CLI kaudu
alles; sureb ainult pilveversioon. Asendus ei ole automaatne:
Business ja Enterprise admin peab Kimi K3.1 Pro ja MAI Code 2
Flashi mudelipoliitikas lubama, muidu valikus ei ilmu. Changelog
ei ütle, kas kinnitatud vana mudelinime päring kukub veaga või
langeb asendusele; automaatset ümbersuunamist ei lubata.

**Fakt:** asenduste hind GitHubi hinnakirjast 19.–20.12
kontrollituna: Kimi K3.1 Pro 2,00 / 0,20 vahemälu / 10,00 USD
1M tokeni kohta; MAI Code 2 Flash 0,05 / 0,005 / 0,25 USD
reklaamihinnana kuni 17.05.2027, siis kahekordne 0,10 / 0,01 /
0,50. Kimi K3.1 Pro nõuab VS Code v1.148 või Visual Studio
17.14.22, MAI Code 2 Flash Visual Studio 17.14.6.

**Teooria:** pensionivormide register (pakk 126: stopp,
ümbersuunamine, valiku eemaldus) vajab neljandat vormi:
kihisurm, kus sama nimi elab kohalikus kihis edasi ja sureb
pilves. Copiloti laine näitab ka, et platvormi nimekiri on oma
surmapõhjus: mudel ise võib mujal elada, aga töövoog, mis nime
kinnitas, kaotab selle ikka. Register vajab välja: millisel
pinnal ja kihis pension jõustus ning kas asendus nõuab admini
lubamist.

## Loendus

Kaks katmata uudist. Panuste katse: 4 mudelit, 47 stsenaariumi,
1000 küsimust, täpsuse muutus 0, loobumine üles 4/4 mudelil,
reasoning katab 2/4. Copilot: 7 pensioni 5 päevaga, asendus
nimetatud 2/2 viimasel teatel, automaatne ümbersuunamine
lubatud 0/2, kohalik kiht elus 1/2. Eesti keel mõlemal
nimetamata. Ülejäänud 20.–21.12 lipulaevad on pakkides
140–244; Grok 4.8 ikka ilmumata.

## Järjekorda

819. Panuste katse eesti kordus: kolme etapiga protokoll eesti
keeles, panuse sõnastus arvuline versus sõnaline, reasoning
sees/väljas, loobumislävi ja täpsus eraldi (pakist 245, ühendab
pakid 36 ja 174).
820. Kihisurma register: detsembri pensionide loendus kihi kaupa
(pilv / kohalik / API / kaalud), asenduse lubamise tingimus ja
kinnitatud nime saatus, meetodiga (pakist 245, ühendab pakid 126
ja 201).
821. Loobumisläve väli käitumiskaardile: prompti sõnastus,
reasoning-režiim ja tasuskeem iga loobumismõõtmise juures,
tagasiulatuvalt pakkide 36, 152 ja 174 numbritele (pakist 245).
