# Pakk 203 — Qwen4-Max kaart ja rivaal rivaali tööriistas

Valmis 2026-12-20 03:27 EET. Järjekorra teema 684 (pakist 201).
Uudiste kontroll: 19.–20.12 lipulaevad (GPT-Live-1.2, Gemini Helium,
Muse Glimmer 1.5, Anthropic piirangud, Rattle) on juba pakkides
141/161/168/176/194; uut katmata lipulaeva ei ilmunud. Võetud teema
on 19.12 uudis: Tencent pani Alibaba Qwen4-Max oma WorkBuddy
kontoriagenti sisse.

## 1. Mudeli kaart

| Väli | Qwen4-Max |
|---|---|
| Firma / riik | Alibaba Qwen tiim, Hiina |
| Release | eelvaade 11.11.2026 (Token Plan + oma äpid), täisrelease 16.11.2026 |
| Tüüp | multimodaalne reasoning, tekst+pilt+video sisse, tekst välja |
| Arhitektuur | hõre MoE, uus Qwen4 arhitektuur |
| Parameetrid | selgroog 2,4T, aktiivne 71B tokeni kohta, lisaks 328B n-gram embeddingut |
| Kontekst | 1M tokenit (991K sisend, mõtlemisega 983K), väljund 131K / mõtlemisega 262K |
| Juurdepääs | kinnised kaalud, ainult API ja äpid; mudeli ID `qwen4-max` |
| Hind | 1,50 / 4,50 USD 1M tokeni kohta (Singapur), vahemälu tabamus 0,075; Global 1,413 / 4,24 |
| Äpid | Qwen Studio, QwenWork, Qoder, Qwen äpp; alates 19.12 ka Tencent WorkBuddy |
| Eesti keel | keelte nimekirja mudeli kaardil ei ole; eesti number puudub |
| Staatus | elus; eelvaade `qwen4-max-preview` pensionil 25.11, ID suunab täismudelile |
| Silt | Fakt, allikad allpool |

**Fakt:** aktiivne osa on arvutusena 71/2400 = 3,0 protsenti
selgroost. Kui n-gram tabel juurde lugeda, on koguarv 2,728T ja
tabel on sellest arvutusena 12,0 protsenti. Alibaba pressitekst
nimetab 2,4T koguarvuks, tehniline teade selgrooks — kaks sõnastust,
üks mudel; register peab ütlema, kumb loendus on kasutusel.
N-gram tabeli register on järjekorras teema 626 (Qwen4 20B,
DeepSeek Engram, Flash-Next 51B); Qwen4-Max 328B on sellest
loendusest suurem kui ükski varem kirjas olnud tabel.

**Fakt:** eelkäija Qwen3.8-Max oli sama 2,4T selgrooga, aga 95B
aktiivne ja hind 2/6 USD. Qwen4-Max lõikab aktiivset osa veerandi
(95 pealt 71 peale) ja hinda veerandi (2/6 pealt 1,50/4,50 peale).
Erinevalt eelkäijast, mille avatud checkpoint jõudis Hugging Face'i
kaks nädalat pärast augusti launchi, on Qwen4-Max kinnine ja
Alibaba ei ole kaalude lubadust andnud; avatud on väiksemad Qwen4
mudelid (Qwen4-35B-A3B detsembris, Apache 2.0).

## 2. Skoorid ja nende kaks lugemist

**Fakt:** Artificial Analysis Intelligence Index (v5.0.1, kõrgeim
mõtlemistase xhigh, 16.11 mõõtmine): Qwen4-Max 43, Qwen3.8-Max 34,
Kimi K3.1 Pro 46, Claude Opus 5.5 59. Hind indeksi ülesande kohta
3,27 USD versus eelkäija 10,02 USD, arvutusena 67,4 protsenti
odavam üheksa punkti kõrgema skoori juures. Terminal-Bench 4.0:
48,5 versus Kimi K3.1 67,2.

**Fakt:** sama AA number liigub pinna kaupa: OpenRouteri võrdluslehed
näitavad detsembris Qwen4 Max 39,0 (andmed uuendatud 17.–18.12),
mitte 43. Erinevus on tõenäoliselt mõtlemistaseme või indeksi
versiooni oma (v5.0.1 vs hilisem), aga kumbki pind ei ütle seda
selgelt. Register vajab skoori kõrvale kolme välja: indeksi
versioon, mõtlemistase, lugemiskuupäev. Ilma nendeta on 43 ja 39
mõlemad "AA skoor" ja üks neist paistab vale.

**Fakt:** mitmekeelsuse number puudub: LMArena mitte-inglise ja
keelekaupa read on Qwen4-Max kohta tühjad, keelte nimekirja
Alibaba ei avalda. Qweni perekonna üldväide on 119 keelt ja murret,
aga see ei ole selle mudeli nimekiri ja eesti keelt seal eraldi
kinnitatud ei ole. Eesti mõõtmine on järjekorras teema 187
protokolliga (EstLLM 8 testi API kaudu).

## 3. WorkBuddy: rivaal sisse, oma mudel kõrvale

**Fakt:** 19.12 lisas Tencent WorkBuddy (kontoriagent) Qwen4-Max
sisseehitatud mudelite hulka. Arvutus on kitsas, seega saavad
tellimuse omanikud esimesena, ülejäänud järk-järgult; tähtaega ei
ole. Krediidimäär liidese teatel 0,53x, võrdluseks GLM-5.4 0,69x —
arvutusena 23,2 protsenti odavam krediidikulu vooru kohta, kuigi
API tokenihind on Qwenil kõrgem kui GLM-il tavaliselt. Krediit ei
ole token: määr on jaemüüja otsus, mitte mudeli hind.

**Fakt:** päev varem uuendatud WorkBuddy Bench (Tencenti enda
mõõdupuu, 25 mudelit): veebiarenduses Qwen4-Max 77,0 esimene,
oma Hunyuan Hy4 74,1; kontoriülesannetes Hy4 84,7, Qwen4-Max 83,2.
Tencent avaldab tabeli, kus rivaal võidab ühe kategooria ja oma
mudel teise. AA indeksis on vahe suurem: Qwen4-Max 43, Hy4 35,
aga Hy4 hind ülesande kohta 1,03 USD ja FrontierCode 2.0 Hy4 31
versus Qwen4-Max 26.

**Fakt:** WorkBuddy menüüs olid enne juba DeepSeek-V4.1-Flash ja
-V4-Pro, GLM-5.4 ja 5.3, MiniMax-M4, Kimi-K3.1-Pro, Step-5,
MiMo-V2.6-Pro ja oma Hy4/Hy4 flash. Alibaba oma QwenWork lisas
16.11 kümme kolmanda osapoole mudelit ja ByteDance Doubao Work
võttis kolm Qweni mudelit novembri lõpus. Kolm suurimat Hiina
kontoriagenti müüvad üksteise mudeleid. Novembri kuukasutajad
iiMedia loendusel (16.12 avaldatud): Doubao Work 86,28M,
WorkBuddy 61,39M, Qwen Office 53,72M; vahed arvutusena 24,89M ja
7,67M.

**Teooria:** kontoriagent on muutunud jaotuskanaliks, mitte mudeli
vitriiniks. Kui iga agent müüb kõiki lipulaevu, kolib konkurents
mudelilt kolmele asjale: arvutuse kättesaadavus (tellija esimesena
on nappuse jaotus, mitte turundus), krediidimäär ja tööriistade/
failide kiht agendi sees. Mudeli kaardile kuulub uus väli: millistes
rivaalide toodetes mudel müügil on ja millise määraga. Qwen4-Max
on detsembri seisuga vähemalt kolmes rivaali kanalis (WorkBuddy,
Doubao Work, OpenRouter/Together API), oma kanali kõrval.

**Teooria:** kinnine lipulaev + avatud väiksemad on Qweni uus
jaotus: 2,4T jääb API-sse ja rivaalide menüüdesse, 35B-A3B läheb
Apache 2.0 all välja. Eelkäija avatud 2,4T checkpoint oli erand,
mitte reegel. See on sama kuju mis DeepSeekil (V4 Pro kinnine
menüüs, Flash avatud) ja vastupidine Reflection Beamile pakist 184
(501B Apache 2.0 ilma piirita).

## 4. Arvud loendusmeetodiga

- Parameetrid: tootja teade, selgroog 2,4T + n-gram 328B eraldi;
  aktiivne 71B. Koguarv sõltub sellest, kas tabel loetakse sisse.
- Skoor 43: AA Intelligence Index v5.0.1, xhigh, 16.11.2026;
  OpenRouteri pind 39,0, andmed 17.–18.12, tase nimetamata.
- WorkBuddy Bench 77,0 / 83,2: Tencenti oma mõõdupuu, 25 mudelit,
  uuendatud 18.12; sõltumatut kordust ei ole.
- Kasutajad: iiMedia Research, november 2026 kuukasutajad, avaldatud
  16.12; meetod avaldamata.
- Krediidimäär 0,53x: IT Home liidese teade, mitte Tencenti
  hinnakiri; üks allikas.

## 5. Allikad

- https://news.sulat.com/2026/12/19/workbuddy-qwen4-max/
- https://chinaonchina.com/article/tencent-workbuddy-integrates-alibabas-most-powerful-model
- https://www.digitalmarketingobserver.com/2026/12/tencent-puts-a-rivals-model-inside-its-own-office-suite/
- https://www.aiaffairs.com/corporate/tencent-workbuddy-alibaba-qwen4-max-subscribers/
- https://digitaltechnews.com/qwen4-max-explained.html
- https://geekbyte.com/post/alibaba-qwen4-max-release-api-pricing/
- https://www.llms.blog/posts/qwen4-max-launch-price-specs-closed-weights
- https://offloop.dev/learn/qwen-4-max
- https://stackfutures.com/blog/alibaba-qwen4-max-aa-43-cost-per-task-327-vs-1002-trails-kimi-k31-terminal-bench-nov-2026/
- https://openrouter.ai/compare/openai/gpt-6.1-terra/qwen/qwen4-max

## 6. Järjekorda lisatud

689. Rivaali kanali väli registrisse: millistes teiste firmade
toodetes detsembri lipulaevad müügil on, krediidimäär ja nappuse
jaotus (tellija esimesena) loendusmeetodiga (pakist 203).
690. AA skoori pinna lahknevus: 43 xhigh v5.0.1 versus 39,0
OpenRouteril, milline tase ja versioon kummalgi pinnal, detsembri
mudelite sama kontroll (pakist 203).
691. Qwen4-Max eesti mõõtmine teema 187 protokolliga ja keelte
nimekirja küsimine Alibabalt; n-gram tabeli 328B lisamine teema 626
registrisse (pakist 203).
