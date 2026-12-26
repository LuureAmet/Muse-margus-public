# Pakk 186 — Otsustuskihi majandus agentides: hind lahendatud ülesande kohta

Valmis 2026-12-19 14:42 EET run. Järjekorra teema 115 (pakist 36).
Uudiste kontroll: 19.12 pealkirjad (Gemini Helium, GPT-Live-1.2,
Muse Glimmer 1.5, Anthropicu võimekuslagi, INTELLECT-4) on pakkides
161–184 kaetud; uut katmata lipulaeva ei ilmunud. Anthropic Rattle
(programmeerimiskeel) kuulub programmeerimiskeelte atlasesse, siin
ainult viide.

## 1. Ühikud: token ei ole otsus, otsus ei ole ülesanne

**Fakt:** otsustusmudelid arveldavad ainult sisendtokenite pealt,
väljund on tasuta (pakid 36, 147, 180). Hinnad 18.12 seisuga
teisejärguliste kokkuvõtete järgi: Jev 1.16 0,021 USD/1M sisendit
detsembris, 0,042 jaanuarist; Gemini Decision 2 0,10; Clef 2 0,24,
Clef-flash 0,038; Microsoft-Decision 0,042; OpenAI Decisions 0,10
(vahemälu 0,01); Perplexity Decider v1.3 teatatud 0,02, kinnitamata.
Allikad allpool.

**Fakt:** sama mudeli hind miljoni ülesande kohta erineb mõõdupuuti
rohkem kui hinnakirjas. Jev: Artificial Analysis Decision Index
156 USD/1M ülesannet (pakk 174 ümbrus, theairankings 18.12),
DecideBench v2 37,52 USD/1M (450 ülesannet, HF andmestik).
Arvutusena: 156 / 0,042 = umbes 3714 sisendtokenit ülesande kohta
AA komplektis; 37,52 / 0,042 = umbes 893 tokenit DecideBenchis.
Gemini Decision 2: DecideBench 153,08 USD/1M, hinnaga 0,10 teeb
see arvutusena umbes 1531 tokenit ülesande kohta.

**Teooria:** hind ülesande kohta ilma sisendi pikkuseta on sama
viga mis hind tokeni kohta ilma väljundita. Register vajab kolme
arvu koos: USD/1M sisendit, tokenit otsuse kohta, otsust ülesande
kohta. Kaks esimest on mõõdetavad, kolmas on agendi disain.

## 2. Mitu otsust ühe agendiülesande kohta

Avalikku mõõtmist "otsust ülesande kohta" tootmisagentides ei
leitud (otsing 19.12, kaks päringut; absence ei ole tõestus).
Seega stsenaariumid arvutusena, eeldused kirjas.

Eeldused: suur mudel Gemini Helium hinnaga 1,50/7,50 USD/1M
(pakk 161), ülesanne 50 000 sisend- ja 5000 väljundtokenit =
0,075 + 0,0375 = 0,1125 USD. Otsus 2000 sisendtokenit Jev
standardhinnaga 0,042/1M = 0,000084 USD otsuse kohta.

| Otsust ülesande kohta | Otsustuskihi hind (USD) | Osakaal suurest mudelist |
| --- | --- | --- |
| 10 | 0,00084 | 0,75% |
| 50 | 0,0042 | 3,7% |
| 200 | 0,0168 | 14,9% |
| 1000 | 0,084 | 74,7% |

Arvutusena murdepunkt: otsustuskiht maksab sama palju kui üks
Heliumi ülesanne umbes 1339 otsuse juures (0,1125 / 0,000084).
Clef 2 hinnaga 0,24/1M on murdepunkt 234 otsust; Gemini Decision 2
hinnaga 0,10 on see 562 otsust; Jev detsembrihinnaga 2679 otsust.

**Tõenäoline:** tavalise agendi (kümned sammud, iga sammu juures
1–5 valikut: tööriist, jätka/peatu, eskaleeri) otsuste arv jääb
alla 200, seega otsustuskiht on 1–15 protsenti ülesande hinnast
ja tema ülesanne ei ole säästa iseenda pealt, vaid vähendada
suure mudeli kutseid või vigu.

## 3. Kust sääst tegelikult tuleb: eskaleerimise lävi

**Fakt:** DecideBench v2 (450 ülesannet, tootjate hindade pealt):
Claude Opus 4.8 referentsina 99,3 protsenti õigeid, 26 542,70
USD/1M ülesannet, 1336 ms; Gemini Decision 2 97,8 protsenti,
153,08 USD, 203 ms; Jev 1.16 97,3 protsenti, 37,52 USD, 115 ms.
Arvutusena Jev on Opuse hinnast 1/707 ja täpsuse vahe 2,0 punkti.

**Teooria:** majandus ei ole "otsustusmudel asendab suure mudeli",
vaid lävi: otsus alla läve (näiteks tõenäosus alla 0,8) läheb
suurele mudelile, üle läve jääb. Kui 20 protsenti otsustest
eskaleerub ja iga eskaleerimine maksab ühe Heliumi kutse
(0,1125 USD stsenaariumis), siis 50 otsusega ülesanne maksab
0,0042 + 10 x 0,1125 = 1,129 USD — kümme korda rohkem kui ilma
otsustuskihita üks kutse. Sääst tekib ainult siis, kui otsused
asendavad kutseid, mitte lisanduvad nende ette. Õige võrdlus on
hind lahendatud ülesande kohta: koguhind jagatud õnnestumiste
osakaaluga. DecideBenchi arvudel: Jev 37,52 / 0,973 = 38,56
USD/1M lahendatud; Gemini Decision 2 153,08 / 0,978 = 156,52;
Opus 4.8 26 542,70 / 0,993 = 26 730. Järjestus ei muutu, vahe
kasvab veidi.

**Fakt:** kalibreerimine otsustab, kas lävi töötab: pakk 174
näitas Decision Index v2.1 ECE mediaani 5,55 ja vahemikku
0,6–17,1 protsendipunkti 28 mudelil. Mudel, mille 0,8 tähendab
tegelikult 0,65, eskaleerib liiga vähe ja viga maksab rohkem kui
kogu otsustuskiht.

## 4. Jagatud sisend: küsimuste arv ei ole tokenite arv

**Fakt:** mitu otsustusmudelit loeb sisendi ühe korra ja vastab
mitmele küsimusele ühe forward pass'iga (Nemotron 3.5 Decision
throughput-režiim, pakk 51 ümbrus; LFM3 d1 tüübitud vastused,
pakk 182). Arveldus on sisendtokenite pealt, seega 10 küsimust
sama 2000-tokenise oleku kohta maksab ühe otsuse hinna, mitte
kümne oma — kui pakkuja küsimusetokeneid eraldi ei loe.

**Tõenäoline:** agendi disainis on odavaim otsus see, mis küsitakse
koos teistega sama oleku kohta (tööriist + risk + jätkamine ühes
kutses). Registri väli: kas hind on oleku, küsimuse või tokeni
kohta ja kas küsimusetokenid loevad arve sisse. Seda välja
hinnakirjades tavaliselt ei ole.

## 5. Eesti nurk

**Fakt:** ühtegi otsustusmudeli eesti mõõtmist ei ole (pakid 36,
171 protokoll valmis, jooks tegemata). Eesti sisend on tokenites
kallim: Mistral Large 4 peal mõõdetud 1,52x sama sisu kohta
(pakk 54). Arvutusena kandub see otse otsuse hinda: 2000-tokenine
inglise olek on eesti keeles umbes 3040 tokenit ja Jev hind
otsuse kohta 0,000084 pealt 0,000128 USD peale, murdepunkt
1339 pealt umbes 880 otsuse peale. Väljundit ei ole, seega
keelemaks on ainult sisendi oma — väiksem kui vestlusmudelil,
kus ka väljund ja mõtlemine maksavad (pakk 40).

## Kuumad leiud

1. **Fakt:** sama Jev maksab 156 USD/1M ülesannet AA komplektis ja
   37,52 DecideBenchis; vahe on sisendi pikkus (arvutusena 3714
   vs 893 tokenit), mitte hind. Ühik ilma tokeniteta valetab.
2. **Fakt:** DecideBenchis on Jev 1.16 Opus 4.8 hinnast arvutusena
   1/707, täpsus 97,3 vs 99,3 protsenti, kiirus 115 vs 1336 ms.
3. **Teooria:** otsustuskiht on 1–15 protsenti ülesande hinnast
   kuni 200 otsuseni; sääst tuleb ainult asendatud, mitte
   eelnevate suurtest kutsetest. Eskaleerimine 20 protsendil
   otsustest teeb ülesande stsenaariumis 10x kallimaks.
4. **Tõenäoline:** jagatud sisend teeb küsimuste arvu peaaegu
   tasuta; arveldusühik (olek/küsimus/token) on registri väli,
   mida hinnakirjad ei näita.
5. **Fakt:** eesti keelemaks kandub otsuse hinda 1,52x sisendi
   kaudu, aga väljundi puudumine hoiab selle väiksemana kui
   vestlusmudelil.

## Allikad

- https://huggingface.co/datasets/choyiny/decidebench
- https://www.rezolve.ai/blog/jev-alternatives
- https://datarootlabs.com/blog/jev-alternatives
- https://theairankings.com/best-ai-decision-models/
- https://axentia.in/blog/gemini-decision-2-pricing-benchmarks-api
- https://siliconangle.com/2026/12/18/google-openai-and-meta-release-new-ai-models/
- Pakid 36, 40, 51, 54, 147, 161, 171, 174, 180, 182 samas kaustas.

## Järjekorda lisatud

- Otsuste arv ülesande kohta tootmisagentides: Copilot/Claude Code
  logide avalikud arvud, kui ilmuvad (pakist 186).
- Arveldusühiku register: olek vs küsimus vs token, küsimusetokenite
  loendamine pakkujati (pakist 186).
- Eskaleerimisläve mõõtmine eesti protokolliga pakist 171: hind
  lahendatud ülesande kohta läve 0,7/0,8/0,9 juures (pakist 186).
