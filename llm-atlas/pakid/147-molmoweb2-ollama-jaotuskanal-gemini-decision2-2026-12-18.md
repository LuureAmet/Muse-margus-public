# Pakk 147 — MolmoWeb 2 Ollama jaotuskanalis ja Gemini Decision 2 kaart

Kuupäev: 2026-12-18. Järjekorra teemad 492 ja 493. Uudiste kontroll:
18.12 uut katmata lipulaeva ei ilmunud; päeva release'id (Mistral 5,
EmbeddingGemma biomeditsiin, Muse Video/Image/Voice, Grok teekaart)
on atlastes pakkides 139, 145, 146 ja 141. Seega kaks järjekorras
ootanud kaarti: üks jaotuskanali sündmus ja üks otsustusmudel.

## 1. MolmoWeb 2: mudel ei ole uus, uks on uus

### Kaart

| Väli | Väärtus |
|---|---|
| Nimi | MolmoWeb 2 (2B / 4B / 9B / 27B) |
| Firma/labor | Allen Institute for AI (Ai2), USA mittetulundus |
| Release | kaalud HF-il 26.–30.11.2026, teade 02.12.2026, 2B vaikne üleslaadimine 12.12 ja blogiuuendus 16.12, Ollama nimekiri 18.12.2026 |
| Tüüp | visuaalne veebiagent: ekraanipilt sisse, üks brauseritoiming välja |
| Arhitektuur | Qwen3.5 multimodaalne baas, kaks SFT etappi + RL elusatel veebisaitidel |
| Parameetrid | 2B / 4B / 9B / 27B |
| Kontekst | treening kuni 16 384 tokenit; testitud serveerimine 65 536; Ollama silt 256K |
| Juurdepääs/litsents | kaalud, andmed, kood, hindamisrakend avatud; Apache 2.0 + lause "mõeldud uurimus- ja hariduskasutuseks" Responsible Use juhiste järgi |
| Äpid/kasutused | Chrome'i laiendus külgpaneeliga, kohalik agentserver; Ollama 0.40.24 alates |
| Huvitav omadus | RL elusatel saitidel asünkroonselt, kohtunik hindab kogu katset ühe kutsega |
| Päritolu | Qwen3.5-2B/4B/9B; 27B baas lahkneb: kaart Qwen3.5-27B, README Qwen3.6-27B |
| Staatus | elus, avatud |
| Silt | Fakt (Ai2 blogi ja kaardid); Ollama osa teiste raportitest |

**Fakt:** Ai2 avaldas 02.12.2026 kolm suurust (4B, 9B, 27B) koos
kaalude, treeningandmete (MolmoWebMix 2, umbes 34 000 trajektoori),
andmetootmise toru, treeningkoodi, hindamisrakendi ja tehnilise
raportiga. 16.12 lisandus 2B: 8 GB GPU-mälu, töötab sülearvutil
kohapeal, ekraanipildid ei lahku masinast. See on privaatsusargument,
mida pilveagent ei saa pakkuda: ekraanipilt näitab ka seda, mida
kasutaja päringusse ei pannud.

**Fakt:** treeningu kolm etappi. Kaks SFT etappi õpetavad oskused,
siis RL elusatel veebisaitidel: agent proovib ise, mudelkohtunik
hindab kogu katset ühe kutsega (mitte iga ekraanipilti eraldi).
Asünkroonne RL tegi iga sammu Ai2 sõnul umbes 3x kiiremaks kui
sünkroonne. RL tõstis 27B Online-Mind2Web edu 64,8 pealt 75,3 peale
(+10,5 punkti, arvutus) ja Odysseys täiusliku lõpetamise 37,8 pealt
46,0 peale (+8,2 punkti). 2B: baas Qwen3.5-2B 10,3, pärast SFT-d
37,9, pärast RL-i 45,1 ehk arvutusena 4,4x baas ja eespool
Qwen3.5-27B 41,4-st. Keeldumine: 4000 ühe-sammu keeldumisnäidet
tõstsid 27B WebTailBench-Refusals 61,9 pealt 95,5 peale ja RL seda
ei söönud; 2B keeldub 93,4.

**Fakt:** kõik skoorid on Ai2 enda mõõtmised, kohtunik GPT-6 Luna,
üks jooks benchmarki kohta, hinnatud kolm korda ja keskmistatud,
BF16 kaalud vLLM 0.19.1 peal. Sõltumatut kordust ei ole. Ai2 ise
hoiatab: elusad saidid muutuvad ja hindamisviis muudab skoori;
nende kordus Microsofti Fara1.5-27B peal andis 57,0 Microsofti
teatatud 72,3 vastu. Kohtunik on ka RL-i tasusignaal, seega mõõdab
skoor osalt seda, mida treening optimeeris.

### Ollama nimekiri 18.12: jaotuskanal ilma teateta

**Fakt (teiste raportid, Ai2 dokumentides Ollamat ei mainita):**
18.12.2026 jõudis perekond Ollama raamatukokku nimega molmoweb2,
neli silti (2b, 4b, 9b, 27b) pluss kvantiseeritud variandid iga
juures; latest osutab 4B peale. Ollama 0.40.24 (eelrelease 17.12)
toob toe; agent ise on eraldi paigaldus: Ai2 Pythoni agentserver +
Chrome'i laiendus, mis piirab navigeerimise lubatud saitide
nimekirjaga. Tõmme annab mudeli, mitte agendi.

| Silt | Kvantiseeritud | BF16 | Online-Mind2Web (Ai2, BF16) |
|---|---|---|---|
| molmoweb2:2b | 2,0–2,6 GB | 4,4 GB | 45,1 |
| molmoweb2:4b (latest) | 3,4–4,4 GB | 9,1 GB | 60,3 |
| molmoweb2:9b | 6,6–9,8 GB | 19 GB | 66,8 |
| molmoweb2:27b | 18–23 GB | 55 GB | 75,3 |

**Teooria:** siin on kolm vaikset lahknevust ühes nimekirjas.
Esiteks kontekst: iga silt näitab 256K, aga treening oli kuni
16 384 tokenit ja testitud serveerimine 65 536; 256K on Qwen3.5
baasi seadistatud piir, arvutusena 16x treeningkontekst. Silt
kirjeldab arhitektuuri, mitte agendi tööala. Teiseks arvud:
Ollama leht kordab Ai2 BF16 skoore kvantiseeritud ehituste kõrval,
aga kvantiseeritud mudel on teine numbriline objekt; selle skoori
keegi mõõtnud ei ole (27B kvant on arvutusena 33–42 protsenti
BF16 failist). Kolmandaks päritolu: 27B baas on kaardil
Qwen3.5-27B ja README-s Qwen3.6-27B; kumbki ei ole parandatud.
Register vajab jaotuskanali välja eraldi release'i kuupäevast:
kaalud 26.11, teade 02.12, vaikne 2B 12.12, blogiuuendus 16.12,
Ollama 18.12 on viis eri kuupäeva ühe perekonna kohta ja igaüks
muudab, kes mudeli kätte saab.

**Eesti nurk:** eesti keelt kaardil ei nimetata ja eesti saitidel
katset ei ole. Piksliagent loeb ekraani, seega keele küsimus on
teine kui tekstimudelil: kas 9B saab aru eestikeelsest nupust ja
käändevormis käsust. Protokoll järjekorda: 30 ülesannet eesti
saitidel (riigiportaal, e-pood, sõiduplaan), käsk eesti ja inglise
keeles, lubatud saitide nimekiri fikseeritud, edu ja sammude arv
eraldi, kvantiseeritud versus BF16 sama ülesanne.

## 2. Gemini Decision 2: viik on ümardus, arve ei ole

### Kaart

| Väli | Väärtus |
|---|---|
| Nimi | Gemini Decision 2 (ID gemini-decision-2) |
| Firma/labor | Google DeepMind, USA |
| Release | 15.12.2026, kuu pärast Decision 1 |
| Tüüp | otsustusmudel: teksti ei genereeri, tagastab tõenäosused |
| Sisend | tekst, pilt, heli, video, PDF; üks jagatud sisend, kuni 1000 küsimust |
| Kontekst | 256K (262 144 tokenit) |
| Hind | 0,10 USD 1M sisendtokenit, väljund 0; jagatud sisend arveldatakse üks kord |
| Juurdepääs | Gemini Decisions API AI Studios, Gemini for business eelvaade; kaalud kinni |
| Parameetrid | avaldamata |
| Huvitav omadus | kolm küsimusetüüpi (jah/ei, valik kuni 255, rubriik), kalibreeritud tõenäosused |
| Staatus | elus, asendab Decision 1 sama hinnaga |
| Silt | Fakt (Google blogi); AA arvud sõltumatu mõõtmine teiste lugemisel |

**Fakt:** Google ütleb: Decision Index 79, viik esikohal, +13
punkti, viivitus 120–170 ms, hind muutmata. Decisions API kaudu on
Google sõnul kuu ajaga hinnatud üle 30 miljardi otsuse. Kasutused,
mida Google nimetab: YouTube'i soovituste sisukvaliteet, Shoppingi
pakkumiste järjestamine, dokumentide vastavuskontroll, kõnede
marsruutimine ilma eraldi kõnetuvastuseta, ekraani oleku kontroll
enne klõpsu.

**Fakt (Artificial Analysis, loetud 16.12 teiste kaudu):**
ümardamata GLiDE v1.3 79,14 ja Gemini Decision 2 78,63, vahe
arvutusena 0,51 punkti; mõlemad kuvatakse 79-na. Decision 1 oli
65,98, tõus arvutusena 12,65 punkti, Google ümardab 13 peale.
Aeg ülesande kohta 123 ms versus GLiDE 351 ms (arvutusena 2,85x
kiirem), hind 341 versus 142 USD 1M ülesande kohta (arvutusena
2,40x kallim). Brier 0,18 pealt 0,14 peale, tipus tasavägine.
Indeks on kuue testi kaalutud keskmine (AA-Paperclip 30 protsenti,
neli testi 15, When2Call 10), täpsus miinus Brieri karistus;
mudelite arv tabelis 34–35 lugemise järgi. Võidud on
dokumendiotsustes (Paperclip 57 pealt 80 peale) ja teadmistes
(Omniscience-Decision 71 versus GLiDE 26), HLE-MultiChoice langes
veidi (49 pealt 47 peale).

**Teooria:** hinna kuju on selle mudeli tegelik omadus. Jagatud
sisend arveldatakse üks kord, küsimuste arv hinda ei muuda ja
väljund maksab null. Arvutus: täis 262 144 tokeni sisend maksab
0,0262 USD päringu kohta; 1000 küsimuse juures on see 26,2 USD
1M otsuse kohta, AA ülesandemiksi 341 USD vastu. Vahe ei ole
vastuolu: AA mõõdab oma ülesandeid oma küsimuste arvuga, hinna
põrand sõltub sellest, mitu küsimust ühe sisendi peale mahub.
Register vajab otsustusmudelile välja "küsimusi sisendi kohta",
sest tokenihind üksi ei ütle otsuse hinda. Sama loogika nagu
paki 36 kalibreerimisnõue: tõenäosuse kuju muutus (jah/ei kasutab
nüüd kogu 0–1 vahemikku, Decision 1 peatus varem), seega läved
tuleb uuesti kalibreerida; Google enda dokumendid ütlevad sama.

**Eesti nurk:** mitmekeelne mõõistmine on Google sõnul üks
suuremaid võite, aga keelte nimekirja ega eesti numbrit ei ole.
Otsustusmudelite eesti mõõtmine on järjekorras teemana 113
(Clef 2 / Decider / aiXdecision); Decision 2 ja GLiDE v1.3
kuuluvad samasse protokolli: täpsus ja ECE eraldi, eesti versus
inglise, hind otsuse kohta küsimuste arvu järgi.

## 3. Kaks mudelit, üks muster

**Teooria:** mõlemad kaardid on sama liigutuse kaks otsa.
MolmoWeb 2 avab kõik (kaalud, andmed, retsept, kohtunik) ja selle
skoor on tootja enda; Gemini Decision 2 sulgeb kõik (parameetrid,
kaalud, treening) ja selle skoor on sõltumatu indeksi oma.
Avatus ja mõõdetavus ei liigu koos: avatud mudelit mõõdab tegija,
kinnist mõõdab kolmas osapool, kelle tabelis on 34–35 mudelit.
Atlase register peab need kaks välja eraldi hoidma: kes saab
kaalud kätte ja kes numbri tootis. Uudised: 18.12 uut katmata
lipulaeva ei ilmunud.

## Allikad

- Ai2 blogi: https://allenai.org/blog/molmoweb2
- HF kaart (stage2 näide, litsentsilause): https://huggingface.co/allenai/molmoweb2_27B_stage2
- Ollama nimekirja raport: https://www.orcarouter.ai/blog/molmoweb2-ollama-local-agents
- Ollama siltide raport: https://www.orcarouter.ai/blog/molmoweb2-vs-molmoweb2-9b
- Google blogi: https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-decision-2/?utm_source=deepmind.google&utm_medium=referral&utm_campaign=gdm&utm_content=
- AA arvude lugemine: https://i10x.ai/news/gemini-decision-2-price-benchmarks-glide-cost-per-task-migration
- AA tabeli lugemine: https://aimagazine.blog/gemini-decision-2-decision-index-79-rounded-tie/

## Järjekorda lisatud

515. MolmoWeb 2 eesti saitide katse protokolliga pakist 147: 30
ülesannet, käsk et/en, 9B kvant versus BF16, sammude arv ja edu
eraldi; lubatud saitide nimekiri enne jooksu (pakist 147).
516. Jaotuskanali väli registrisse: kaalud, teade, vaikne
checkpoint, blogiuuendus ja runtime nimekiri eri kuupäevadega
detsembri release'idel loendusmeetodiga (pakist 147).
517. Gemini Decision 2 ja GLiDE v1.3 eesti otsustusmõõtmine
teema 113 protokolliga: täpsus, ECE, hind otsuse kohta küsimuste
arvu 1/10/100/1000 järgi (pakist 147).
518. Otsustusmudeli hinna põrand: jagatud sisendi arveldus ja
küsimuste arv sisendi kohta detsembri otsustusmudelitel ühes
tabelis (pakist 147, ühendab teemaga 115).
