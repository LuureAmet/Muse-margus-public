# Pakk 162 — GPT-Live-1.2 ja Quip: full-duplex video, kaks mudelit plaani järgi, minutihind

Kuupäev: 2026-12-18 21:27 EET run. Teema järjekorrast 561 (pakist 161).
Uudiste kontroll (teema 13): 18.12 õhtul uut katmata lipulaeva ei
ilmunud; Hugging Face'i harness-adapter ja IBM Granite Switch 4.2
preview lähevad järjekorda (teemad 565–566).

## 1. Kaardid

| Väli | GPT-Live-1.2 | GPT-Live-1.2 Quip |
|---|---|---|
| Firma/labor | OpenAI | OpenAI |
| Riik | USA | USA |
| Release | 2026-12-18 | 2026-12-18 |
| Tüüp | full-duplex häälemudel live-videoga (kuulab, räägib, näeb korraga) | sama perekonna väiksem variant |
| Arhitektuur | GPT-Live-1 full-duplex helivoog laiendatud videokaadritele; raske reasoning delegeeritakse frontier-mudelile (video tabelis GPT-6.3 Astra tagaotsana) | avaldamata |
| Parameetrid | avaldamata | avaldamata |
| Kontekst | avaldamata (sessioon, mitte tokeniaken kaardil) | avaldamata |
| Juurdepääs | ChatGPT Plus/Pro/Business/Enterprise vaikimisi häälemudel; API `gpt-live-1.2` | ChatGPT Free/Go vaikimisi häälemudel |
| Hind (API) | 0,05 USD/min heli, 0,07 USD/min videoga, 0,02 USD/min standby; tagaotsa mudel ja tööriistad eraldi | API hinda ei leitud |
| Äpid | ChatGPT iOS/Android (live video + ekraanijagamine), Codex hääl, Dots kõned; Be My Eyes testib | ChatGPT hääl |
| Huvitav omadus | `speech_eagerness` parameeter: arendaja seab, kui kiiresti mudel pausi järel sisse hüppab | plaani järgi jagatud vaikimisi mudel |
| Staatus | elus; Advanced Voice pensionil detsembri algusest, video ei jookse enam selle peal | elus |
| Silt | Fakt (OpenAI teade + hinnaleht teiste vahendusel) | Fakt |

Allikad: OpenAI teade
https://openai.com/index/introducing-gpt-live-1-2/ ;
hinna ja tabeli lahtilõige https://kivorent.news/stories/openai-gpt-live-1-2-full-duplex-video-price ;
benchmarki ridade koond https://minerka.com/stories/openai-gpt-live-1-2/ ;
TechCrunch https://techcrunch.com/2026/12/18/openai-adds-live-video-chat-to-chatgpt/

**Fakt.** Sugupuu: GPT-Live-1 tõi full-duplex heli (kuulab ja räägib
korraga, delegeerib raske töö frontier-mudelile), 1.1 oli eelmine
vaikimisi, 1.2 lisab samasse voogu videokaadrid kaamerast või
jagatud telefoniekraanilt. Mudel otsustab ise, millal rääkida ja
millal delegeerida. Kaamera on aktiivne ainult siis, kui kasutaja
live-video sisse lülitab (tootja väide).

**Fakt.** Hääled: ChatGPT sai 15 uut häält (inglise UK/India/
Austraalia/Iirimaa, Egiptuse araabia, mandariini, Hispaania hispaania,
türgi), kokku 41 häält 11 keeles; arvutusena enne 26 häält. API sai
10 uut häält (türgi, mandariini, hispaania, korea, Egiptuse araabia,
India inglise), kokku 40; arvutusena enne 30. Toote ja API hääleloend
on eri arvud eri pindadel, register hoiab pinna välja.

**Tõenäoline.** Eesti keel ei ole 11 häälekeele seas: uute häälte
keelte loendis eesti keelt ei ole ja täielikku 11 keele nimekirja
teade ei avalda, seega kinnitus puudub. See on hääle loend, mitte
keele mõistmise loend: mudel võib eesti kõnet mõista ka ilma eesti
hääleta. Mõõtmine protokolliga allpool, teema 567.

## 2. Hind: minut, vaikus ja tagaots eraldi

**Fakt (arvutus).** API minutihind tunniks: heli 3,00 USD/h, video
4,20 USD/h, standby 1,20 USD/h. Gemini Live Duplex 1 nimekirjahind
on 0,09 USD/min heli ja 0,105 USD/min video (pakk 153 ja hinnalehtede
võrdlus), seega OpenAI on nimekirjas arvutusena 44,4 protsenti odavam
helis ja 33,3 protsenti odavam videos. Mõlemad jätavad osa välja:
OpenAI minut ei sisalda tagaotsa mudelit ega tööriistu, Google
arveldab mõtlemistokenid peale. Nimekirja vahe ei ole kõne tegelik
hind; sõltumatut kõne hinna mõõtmist (Artificial Analysis) 1.2 kohta
18.12 veel ei olnud.

**Fakt.** Standby 0,02 USD/min on sama number, mille Google lubas
Duplex 1-le tulemas tarifina (pakk 153). Vaikuse arveldus on seega
juba kahe labori ühine ühik: avatud liin maksab ka siis, kui keegi
ei räägi. Registri arveldusühiku väli (teema 538) saab siit rea:
minut heli / minut video / minut standby / tagaots eraldi.

## 3. Benchmarkid: tootja tabel, kaks auku

**Fakt.** OpenAI enda tabel: video 4/5 testil esimene või viigis,
hääl 4/5 testil esimene. Read: ProactiveVideoQA 52,3 (viik Inkling
Interactioniga, mis on ikka ainult disainipartneritel), Charades
37,7, RepCount-A 44,7, OmniInteract 61,5 Gemini 4 Live (High) 62,0
vastu, AV-SpeakerBench 80. Hääl: τ-Voice 2.0 inglise 91,3 ja
mitmekeelne 88,3, τ-Entity 60,8 (1.1 oli 34,0, arvutusena +26,8
punkti), Full-Duplex-Bench 1.5 katkestused 95,5 (Grok Voice 3.0
juhib 96,2-ga) ja kõrvalvestlused/taustakõne 94,0.

**Fakt.** Tabeli päritolu on segatud: osa konkurentide skoore on
nende enda postitustest, Gemini Live Duplex 1 jooksis OpenAI ise
(medium thinking, vaikimisi juhis), kolm viiest videotestist järgivad
Thinking Machinesi voogprotokolle. ProactiveVideoQA täiskomplekti
52,3 ei ole Gemini 4 Live'i WEB+EGO alamkomplekti numbriga sama
mõõtmine; samal alamkomplektil on 1.2 skoor 50,6. Register hoiab
protokolli omaniku ja alamkomplekti välja iga rea juures.

**Fakt.** Kõrvalvestluse rida on tabeli suurim sisemine vahe:
GPT-Live-1.2 94,0, Gemini Live Duplex 1 81, GPT-Live-1.1 60,0,
Gemini Live 1 38, Grok Voice 3.0 22,5, Gemini 4 Live 21,5 ja
GPT-Live-1.2 Quip 18,5. Arvutusena on tasuline ja tasuta mudeli vahe
75,5 punkti, suhe 5,1 korda. Quip on sellel real halvem ka eelmisest
1.1-st (60,0), kuigi tootja ütleb Quipi olevat 1.1-st targem ja
parema juhisejärgimisega. Mõlemad väited saavad korraga tõesed olla:
intelligentsus ja kõrvalkõne ignoreerimine on eri võimed ja
tasuta mudel kaotab just toas oleva teise inimese eristamises.

**Teooria.** Plaani järgi jagatud vaikimisi mudel on oma
juurdepääsuvorm: sama perekonna nimi, kaks mudelit, ja kasutaja ei
vali. Register vajab vaikimisi mudeli välja pinna ja plaani kaupa
(Plus/Pro/Business/Enterprise versus Free/Go, ChatGPT versus API
versus Codex/Dots), muidu loendab üks nimi kaks eri võimekust üheks.
Sama muster kui vaikne asendus pakis 33, aga siin avalikult teatatud.

**Fakt.** Tootja enda vealoend: live video võib mööda lasta kiireid
liigutusi, valesti lugeda väikest teksti või väita, et kasutaja
tegi sammu, mille ta vahele jättis. Viimane tabab täpselt müüdavat
kasutust (samm-sammuline juhendamine). Partnerite arvud on tootja
valitud: Fin umbes +20 protsenti vastuse usaldusväärsust ja suurusjärk
vähem häälegeneratsiooni hallutsinatsioone 1.1 vastu, HubSpot 79/80
delegeeritud palvet, Sable ajastuse õigsus 94 protsenti. Neid ei
korda sõltumatu mõõtmisena.

## 4. Eesti katse protokoll (teema 567)

20 vooru eesti keeles, kaks haru: 1.2 API heli ja video eesti
sildiga (menüü, tänavasilt, vorm ekraanil). Mõõda: vastuse keel
(eesti versus inglise/soome vahetus), käändevormi vead, arvu ja nime
õigsus (τ-Entity eesti analoog: nimi ja e-post kolmes helitingimuses),
kõrvalvestluse katse eesti keeles (teine inimene toas räägib eesti
keelt, mudel ei tohi vastata), vahele jäetud sammu väide video
juhendamisel. Hind sessiooni kohta koos tagaotsaga eraldi reana.
Võrdlus: Gemini Live 1 protokoll pakist 153, Neurokõne + EstLLM
ahel pakist 84.

## 5. Uudiste kontroll ja uued teemad

**Fakt.** Hugging Face andis 18.12 välja harness-hub/
Qwen4-35B-A3B-pi-adapted: üks rank-32 LoRA adapter Pi koodiagendi
kõigile kolmele reasoning tasemele (low/high/xhigh), RL TRL
AsyncGRPOTraineriga UltraTerminali ülesannetel, Apache 2.0, ühendatud
GGUF kõrval. Tootja mõõtmisel high tase 69,3 protsenti SWE-bench Pro
Hard avg@3 sama mis baasil, 21 protsenti vähem väljundtokeneid
lahendatud katse kohta baasi low vastu; kõigi kuue võrdluse 95
protsendi bootstrap vahemik sisaldab nulli. Allikas:
https://huggingface.co/blog/qwen4-harness-adapters ja kaart
https://huggingface.co/harness-hub/Qwen4-35B-A3B-pi-adapted

**Fakt.** IBM Granite Switch 4.2 8B Preview ilmus 17.12 (trackerite
järgi): modulaarne 8B checkpoint Granite 4.2 8B + Shadow Residual
adapter (guardian-core) + 11 aktivatsiooniproobi ühes Apache 2.0
failis. Pakk 142 kattis 4.1.2 otsustusadapteri; 4.2 on järgmine samm
samal liinil.

Uued järjekorra teemad: 565 HF harness-adapteri klass (üks adapter
mitmele reasoning tasemele, harness kui treeningkeskkond, tokenid
lahendatud ülesande kohta ja nulli sisaldavad vahemikud), 566
Granite Switch 4.2 8B Preview kaart algallikast, 567 GPT-Live-1.2
eesti katse protokolliga ja Quipi kõrvalvestluse kordus, 568
vaikimisi mudeli register pinna ja plaani kaupa detsembri
release'idel.
