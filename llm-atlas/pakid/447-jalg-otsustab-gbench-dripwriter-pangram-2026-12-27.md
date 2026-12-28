# Pakk 447 — jälg otsustab: gBench, Dripwriter ja Pangram

Kuupäev: 2026-12-27 18:27 EET. Järjekorra teema 13: uued
mudelid ja kasutused uudistest. Kolm katmata leidu
jagavad sama kuju: otsuse teeb mitte tekst ega skoor
ise, vaid jälg selle ümber. gBenchi võrdlus kaotab
puuduva jälje vaikselt ja otsus pöördub. Dripwriter
toodab Google Docsi redigeerimisjälje, mida ei olnud.
Pangram loeb aastaarvu ja stiili ajajälge, mitte
autorsust. Ling-3.3-flash, Hy4.1 Flash, Dory 2.0,
LLM-jp-4.2, Neutrino-2, ETA-RL-27B, MultiVerse,
PoirotBench, KVBits, Superintelligence 1, Neo-Omni ja
Opus valgujärjestuste eemaldamine on juba kaetud,
Grok 4.8 ikka ilmumata.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks kajastus või
arvutus nimetatud eeldusega. **Teooria** = minu järeldus,
kontrollitav järgmises pakis. Arvutused on märgitud
sõnaga arvutusena.

## 1. gBench v0.8.0: puuduv jälg pööras otsuse

| Väli | Sisu |
|---|---|
| Nimi | gBench v0.8.0, Google DeepMind, 26.12.2026 16:29 UTC |
| Tüüp | avatud mudelite hindamis- ja serveerimisraamistik |
| Juurdepääs | Apache 2.0, Python 3.11+, kohalik vLLM või OpenAI-ühilduv ots |
| Sisu | 147 komplekti 9 sambas, 49 Golden Set kontrolli, 60 GemmaClaw stsenaariumi |
| Uus | 4 komplekti, paariline võrdlus, killustiku ühendamine, read-only MCP server |
| Staatus | elus, eesti keel nimetamata, uusi edetabeliskoore ei avaldatud |

**Fakt:** v0.8.0 lisab komplektid bbeh,
facts_grounding, perception_test ja truthfulqa_mc,
viib truthfulqa 790 kahe valikuga küsimuse peale ja
lepitab 16 komplekti. Käsk gbench --compare teeb
binaarskooridele täpse McNemari testi ja astmelistele
skooridele piiratud keskmise järelduse, kokkuvõtetes
on 95 protsendi Wilsoni vahemikud. Ühendamine katab
14 mitte-loendavat komplekti. Read-only MCP server
gbench-mcp laseb koodiagentidel valmis jookse vaadata
ilma kirjutamise ja võrgukutseteta.

**Fakt:** 27.12 avatud viga number 241 näitab auku
samas võrdluses. Kahe 20 küsimusega jooksu mõlemast
failist eemaldati sama jälg, total_questions jäi 20,
aga võrdlus andis otsuse 19 küsimuse pealt puuduvat
näidist teatamata. Eraldi deterministlikus katses
muutis ühe küsimuse mõlema jälje eemaldamine otsuse
kujult "selget vahet ei ole" kujule "B kõrgem":
40 küsimusega p=0,125, puuduva ühise jäljega
39 küsimusega p=0,03125.

**Tõenäoline:** üks puuduv jälg 40-st ehk arvutusena
2,5 protsenti nimetajast tegi p-väärtuse arvutusena
4,0 korda väiksemaks ja viis selle üle tavalise
0,05 piiri. Paariline statistika kaitseb juhusliku
kõikumise eest, aga mitte nimetaja vaikse kahanemise
eest. Registrisse peab iga võrdlusotsuse kõrvale
käima jälgede täielikkuse väli: mitu küsimust oli
mõlemas jooksus, mitu langes välja ja kas väljalangus
oli nähtav.

## 2. Dripwriter: redigeerimisjälg toodetakse tellimise peale

| Väli | Sisu |
|---|---|
| Nimi | Dripwriter, kajastused 26.–27.12.2026 |
| Tüüp | Google Docsi versiooniajaloo simulaator |
| Juurdepääs | veebiteenus, ühendub kasutaja Google kontoga, hind kajastustes nimetamata |
| Äpid | koolitööd ja dokumendid, kus ajalugu on autorsuse tõend |
| Staatus | elus, eesti keel nimetamata |

**Fakt:** kasutaja kleebib valmis mustandi, valib
kestuse ja teenus sisestab teksti Google Docsi
järg-järgult valitud ajakava järgi, koos paranduste
ja kustutustega, nii et versiooniajalugu näeb välja
nagu päevade pikkune inimese töö. Teenus ütleb ise,
et ei kirjuta teksti ümber ega muuda sõnastust, vaid
juhib ainult seda, millal tekst dokumendis ilmub, ja
eitab, et oleks AI humaniseerija või detektori
möödahiilija. Virginia ülikooli professor Matthew
Kirschenbaum leidis rakenduse ja kirjeldas seda
Bluesky lõimes; kajastuste järgi on sihtrühm
õpilased, kes tahavad AI kasutust varjata.

**Tõenäoline:** siin ei võltsita teksti, vaid tõendit
teksti kohta. Redigeerimisajalugu oli kaitse vale
süüdistuse vastu: süütu autor avab faili ja näitab
oma tööd. Kui ajalugu saab tellida, tõestab puhas
ajalugu ainult seda, et keegi käivitas simulaatori
või kirjutas ise, ja kahte ei erista ajalugu ise.
Registrisse peab iga autorsustõendi kõrvale käima
jälje päritolu väli: kas jälg tekkis töö käigus või
toodeti pärast valmis teksti pealt.

## 3. Pangram ja Conway: detektor loeb ajajälge

| Väli | Sisu |
|---|---|
| Nimi | Pangram 4.1 ja 4.2, Adam Conway kolme kuu uurimus, XDA 21.12.2026, uuendus 25.12 |
| Firma | Pangram Labs, USA, 03.12.2026 50M USD voor a16z juhtimisel |
| Väide | valepositiivsete määr 1 kümnest tuhandest |
| Tüüp | AI-teksti detektor, kinnine teenus |
| Staatus | elus, eesti keel nimetamata |

**Fakt:** Conway valis juhuslikult 19 oma 2025. aasta
XDA artiklit ja kuues neist leidis Pangram lõike,
mida pidas AI kirjutatuks, arvutusena 31,6 protsenti
valimist. Ühes lõigus langes AI osa 74,66 pealt
13,61 protsendile, kui muuta ainult aastaarv 2026
aasta 2019 vastu, vahe arvutusena 61,05 punkti.
330-sõnaline Apple Voice Memos dikteeritud ja käsitsi
puhastatud tekst sai 100 protsenti AI hinnangu.
GPT-6.2 Sol Instant kirjutas sama Napsteri loo 2001.
aasta stiilis ja 2026. aasta stiilis ilma kuupäevadeta:
esimene 100 protsenti inimene kõrge kindlusega, teine
100 protsenti AI. Pangram 4.2 ilmus 23.12 ja kaks
artiklit, mis 4.1 peal olid 100 protsenti AI, on
4.2 peal 100 protsenti inimene. CTO nimetas
ajalise triivi peamiseks fookuseks.

**Tõenäoline:** detektor on õppinud ajajälje:
uus aastaarv, uus stiil ja uus versioon liigutavad
otsust rohkem kui autorsus. Conway ehitas Pangrami
avaldatud meetodi peale kaks oma detektorit ja mõlemad
õppisid kronoloogilist teavet kasutama, mis toetab
sama järeldust. Registrisse peab iga detektoriotsuse
kõrvale käima versiooni ja ajajälje väli: milline
detektori versioon, millise aasta stiil ja kas sama
tekst teise versiooniga pöörab.

## Kokkuvõte ja loendus

**Teooria:** jälg otsustab kolmes kohas. gBenchi
paariline võrdlus on statistiliselt tugev, aga üks
puuduv jälg 40-st pööras otsuse p=0,125 pealt
p=0,03125 peale ilma hoiatuseta. Dripwriter toodab
redigeerimisjälje valmis teksti pealt ja muudab
kaitsetõendi tellitavaks. Pangrami otsus liigub
aastaarvu vahetusega arvutusena 61,05 punkti ja
versiooni vahetusega 100 protsenti AI pealt
100 protsenti inimene peale. Register vajab iga
otsuse kõrvale jälje välja: kas jälg on täielik,
kas see tekkis töö käigus ja milline versioon
seda luges.

Loendus: katmata 3 leidu, uut baasmudelit 0/3, kood
või teenus avalik 3/3, arvulisi skoore 2/3,
sõltumatu kordus 1/3 (Conway katsed Pangrami vastu),
eesti keel 0/3. Uudised: Ling-3.3-flash, Hy4.1 Flash,
Dory 2.0, LLM-jp-4.2, Neutrino-2, ETA-RL-27B,
MultiVerse, PoirotBench, KVBits, Superintelligence 1,
Neo-Omni ja Opus valgujärjestused juba kaetud,
Grok 4.8 ikka ilmumata.

## Allikad

- gBench v0.8.0, AICoder, 27.12.2026:
  https://aicoder.com/news/news-20261227-google-deepmind-gbench-v0-8-0-evals-mcp-compare
- gBench viga 241, GitHub, 27.12.2026:
  https://github.com/google-deepmind/gbench/issues/241
- Dripwriter, Dataist, 26.12.2026:
  https://www.dataist.ai/news/a-creepy-new-app-fakes-days-of-edits-to-ai-written-text/
- Dripwriter, GeniusGeeks, 26.12.2026:
  https://geniusgeeks.com/dripwriter-fakes-days-of-edits-to-make-ai-written-documents-look-human/
- Pangrami uurimus, Adam Conway, XDA, 21.12.2026,
  uuendus 25.12.2026:
  https://www.xda-developers.com/spent-three-months-investigating-pangram-building-own-ai-detector/
- Pangrami kajastus, Chip Dispatch, 27.12.2026:
  https://chipdispatch.com/articles/pangram-ai-detector-flags-human-writing-flips-scores-on-dates-and-apostrophes
