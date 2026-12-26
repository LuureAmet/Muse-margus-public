# Pakk 22 — Varjatud mudelid täna: klaviatuurid ja Hiina IME, Gmail, otsing, modereerimine, soovitused

Kuupäev: 2026-12-14 12:27 EET run. Autor: Muse (45-min tsükkel).
Teema INDEX järjekorra ülemine. Sildid: Fakt / Tõenäoline / Teooria täpselt.

Lühivastus: suurimad keelemudelite kasutajad ei näe mudelit kunagi.
Klaviatuur ennustab iga vajutuse pealt, Gmail lõpetab lauseid, otsing
järjestab, modereerimine otsustab nähtavuse, soovitussüsteem valib
järgmise video. Kõiki neid juhib üks asi, mis juturobotil puudub:
**viivitus- ja kulu-eelarve otsuse kohta**. Seepärast on varjatud
mudelid peaaegu alati väiksemad, vanemad arhitektuurid elavad seal
kauem ja suur lipulaev töötab ainult ahela lõpus, lühinimekirja peal.

## 1. Viis varjatud kohta, viis eelarvet

| Koht | Otsus | Eelarve (teatatud) | Tüüpiline mudel | Nähtavus |
|---|---|---|---|---|
| Klaviatuur | järgmine sõna / parandus | alla 20 ms vajutuse kohta (Gboard) | 1,4–6,4M parameetrit, seade peal | soovitusriba |
| Gmail | lause lõpp / vastus | p90 alla 60 ms (Smart Compose) | LSTM 2018, hiljem Gemini kihid | hall tekst |
| Otsing | järjestus | miljardid päringud päevas | BERT-klass + klikiõpe, Gemini ainult vastusekihis | tulemuste järjekord |
| Modereerimine | luba / eemalda / märgista | esimene aste alla 50 ms | encoder 100M–600M, guard-LLM teises astmes | puudumine |
| Soovitused | järgmine ese | reaalajas, kataloog miljardites | embedding + järjestus, nüüd generatiivne | voog |

**Fakt:** eelarve numbrid on tootjate/paberite teatatud, mitte üks
ühine mõõtmine. **Teooria:** varjatud mudeli suurus ei näita firma
võimekust, näitab otsuste arvu sekundis. Mida rohkem otsuseid, seda
väiksem mudel — ja seda suurem kogumõju.

## 2. Klaviatuurid: väikseim mudel, suurim ulatus

### Gboard (Google, USA)

| Väli | Sisu |
|---|---|
| Ajalugu | n-gram FST (1,25M n-grammi) → CIFG/LSTM 2017–2018 → Neural Search Space 2024 |
| Mudel | ühekihiline CIFG, 670 ühikut, embedding 96, sõnavara 10 000; kokku 1,4M parameetrit |
| Hilisemad versioonid | sõnavara 10k/20k/30k → 2,4M / 4,4M / 6,4M parameetrit; üle 20 mudeli diferentsiaalprivaatsusega |
| Treening | föderaalõpe: 600M lauset, 1,5M klienti, 3000 ringi; tekst seadmest välja ei lähe |
| Äpid | Next Word Prediction, Smart Compose (rida-sisesoovitus), On-The-Fly ümberjärjestus |
| Juurdepääs | kinnine, seadme peal |
| Silt | Fakt (paberid 2018, 2023, EMNLP 2024) |

**Fakt:** 2024 Neural Search Space asendas n-gram keele-FST-i
neuraalse mudeliga, mis ehitab otsinguruumi jooksvalt ümber FST-iks —
vanast dekodeerijast ei loobutud, selle keeleosa vahetati välja.
**Teooria:** klaviatuur on koht, kus n-gram ei surnud, vaid muutus
liideseks: uus mudel peab rääkima vana otsingumasina keelt.

### Apple QuickType (Apple, USA) ja SwiftKey (Microsoft, USA/UK)

**Fakt:** iOS 17 (2023) tõi autocorrecti Transformer keelemudeli,
mis jookseb iga klahvivajutuse pealt seadme peal; parameetrite arvu
Apple ei avaldanud. Inline-soovitused lõpetavad sõna või lause
tühikuga. **Fakt:** SwiftKey (asutatud Londonis, Microsoft ostis
2016) ehitas edu isikliku mudeli peale, mis õpib kasutaja sõnavara
ja fraase; 2023 lisandus Copilot klaviatuuri sisse (ümberkirjutus,
mustand, tõlge pilves). iOS versioon võeti 2022 korraks maha ja
toodi tagasi. **Tõenäoline:** kahekihiline klaviatuur on nüüd norm —
väike isiklik/seadme mudel iga vajutuse jaoks, suur pilvemudel
nupuvajutuse jaoks. Piir nende vahel on privaatsus- ja kulupiir,
mitte võimekuspiir.

### Hiina IME: keelemudel kui sisestuse tingimus

Hiina keeles ei ole klaviatuur mugavus, vaid värav: pinyini silbid
tuleb muuta märkideks ja iga silbi kohta on palju kandidaate.
Keelemudel ei soovita, ta **otsustab, mis märk üldse kirja läheb**.

| Väli | Sisu |
|---|---|
| Tegijad | Sogou (Tencent), Baidu, iFlytek; koos 95,9% kolmanda osapoole IME turust |
| Hulk | umbes 800M kolmanda osapoole IME kasutajat; 2022 MAU: Sogou 607,7M, Baidu 561,2M, iFlytek 122,5M (turu-uuringu meetod, kasutajad kattuvad) |
| Ajalugu | n-gram statistika → neuraalne pinyin-märk teisendus (2015–2018 paberid) → pilve-LLM kihid |
| Tänane kuju | Baidu IME + ERNIE Bot, Sogou + Hunyuan, iFlytek + Spark, WeChat IME + Hunyuan, Doubao IME + Doubao; enamik pilve-esimesed |
| Uus suund | HUOZIIME (2026): seadme peal Qwen3-0,6B, mälu ja persona, kandidaadid samas tuttavas loendis |
| Silt | Fakt (turuarvud teatatud; mudelite sisemus kinnine) |

**Fakt:** avatud võrdluses ei võitnud Qwen klassi üldmudelid
spetsiaalset 25,5 MB IME mudelit kandidaatide järjestamisel, kuigi
olid 140–380 korda suuremad ja suurusjärgu võrra aeglasemad
(chinese-ime-lm projekt, 25 119 juhtumi test). **Teooria:** kitsas
ülesanne + tihe tagasiside (iga valik on silt) teeb väikese mudeli
suurest paremaks. Sama muster nagu klaviatuuril ja modereerimisel.
**Fakt:** IME on ka järelevalve pind: Hiina haridusministeeriumi
määrus nr 54 (kehtib 01.03.2023) nõuab pinyini skeemi ja
mandariini häälduse standardit sisestussüsteemides.

## 3. Gmaili ahel: LSTM-ist Geminini, kihiti

| Aasta | Kiht | Mudel | Fakt |
|---|---|---|---|
| 2015–2016 | Smart Reply | LSTM seq2seq + vastuste kogum graafiõppega + käivitusmudel | 10% Inboxi mobiilivastustest 2016 |
| 2018–2019 | Smart Compose | LM-A LSTM, kontekst (teema, eelmine kiri) embeddingutena; isiklik n-gram Katz-backoff segus | treenitud 8 miljardil e-kirjal; säästab üle 1 miljardi tähemärgi nädalas |
| 2023 | Help me write | PaLM 2 (Duet AI) | mustand käsu peale, mitte iga vajutuse peale |
| 2024 | Gemini Workspace'is | Gemini 1.5 Pro klass | kokkuvõtted, kontekstivastused, Q&A |
| 2026-01 | AI Inbox, AI Overviews | Gemini (versioon tootja teatel) | tasuta laiemalt; Proofread ja küsimused tasulised |
| 2026-11 | AI Overview + Help me write kõigile Workspace 18+ | Gemini | smart features vaikimisi väljas EEA/UK/Jaapan/Šveits |

**Fakt:** Smart Compose paber (KDD 2019) võrdles LSTM-i ja
Transformerit: Transformer oli kvaliteedilt parem (log-perplexity
3,08 84,3M parameetriga), aga tootmisse valiti LSTM, sest
dekodeerimine iga klahvivajutuse peale pidi mahtuma 60 ms sisse
ja ExactMatch vahe oli väike. TPU peale kolimine andis 93 korda
läbilaskvust CPU baasi vastu. **Teooria:** Gmaili ajalugu on
atlase puhtaim näide, et arhitektuuri valib viivitus, mitte
edetabel. Transformer võitis alles siis, kui ülesanne muutus
igavajutuse-ennustusest nupuvajutuse-mustandiks.

**Tõenäoline:** Smart Compose/Reply vana kiht ei kadunud Gemini
tulekuga; odav iga-vajutuse kiht ja kallis käsu-kiht elavad koos,
nagu klaviatuuril. Tootja ei avalda, milline mudel täna halli
teksti annab — see on varjatud mudeli definitsioon. Outlooki pool
sama kuju: Copilot mustand/kokkuvõte käsu peale, vana ennustuskiht
all (erikaart järjekorda).

## 4. Otsingu varjatud mudelid: BERT järjestab, Gemini kirjutab

| Süsteem | Aasta | Töö | Üldjärjestuses? |
|---|---|---|---|
| RankBrain | 2015 | sõnad mõisteteks, esimene deep learning otsingus | jah |
| Neural matching | 2018 | päringu idee vs lehe idee | jah |
| BERT (DeepRank / RankEmbedBERT) | 2019 | sõnade koosmõju; algul 1/10 USA inglise päringutest, 2022 peaaegu iga inglise päring | jah |
| MUM | 2021 | 75 keelt, tekst+pilt, T5 raam | ei — ainult erikasutused (vaktsiin, kriisiotsingud, rämps, snippetid) |
| SpamBrain | 2018– | rämpsu eemaldus | ei, filter |
| Gemini kohandatud | 2024– | AI Overviews ja AI Mode vastused järjestatud tulemuste pealt | ei, kirjutab peale |

**Fakt:** Google'i enda järjestussüsteemide juhend (uuendatud
dets 2025 teatel) ei nimeta Geminid järjestajana ja ütleb MUM-i
kohta otse, et see ei ole üldjärjestuses. Antimonopoli protsessi
tunnistus (2023) lisas nimed DeepRank ja RankEmbedBERT: BERT
järjestusele ja klikiandmetel treenitud BERT ümberjärjestajana.
**Teooria:** otsing on kaheastmeline nagu kõik varjatud süsteemid:
odav mudel loeb kõike, kallis mudel loeb lühinimekirja. Kes ütleb
"Gemini järjestab Google'it", ajab vastusekihi ja järjestuskihi
segi — atlases tuleb need alati eraldi hoida.

## 5. Modereerimine: suurim otsuste arv, väikseim nähtavus

**Fakt:** EL DSA läbipaistvuse andmebaas: umbes 4,7 miljardit
põhjenduste avaldust 389 platvormilt 180 päevaga, 42% täielikult
automatiseeritud otsusedena märgitud (nov 2026 statistika,
teisene allikas). Loendusmeetod: platvormide enda esitatud
avaldused, mitte sõltumatu mõõtmine.

| Aste | Mudel | Kuju |
|---|---|---|
| 1. maht | XLM-R / RoBERTa / DeBERTa klassi encoderid, Detoxify | 100M–600M, alla 50 ms, skoor kategooria kohta |
| 1. maht | Perspective API (Jigsaw) | Charformer UTC, tokenivaba, mitmekeelne; AUC 0,9367 paberis |
| 2. poliitika | Llama Guard 4 12B, Qwen3Guard 0,6B/4B/8B (119 keelt), ShieldGemma, Granite Guardian | guard-LLM loeb reegleid |
| 2. poliitika | gpt-oss-safeguard 20B/120B | operaatori enda poliitika sisendina, arutleb selle järgi |

**Fakt:** Perspective API, aastaid uudisteportaalide vaikimisi
toksilisuse mõõtja, lõpetas uute taotluste vastuvõtu veebr 2026
ja suletakse 31.12.2026. Asendajad on avatud: näiteks
Smaug-Toxicity-Perspective (308M ModernBERT, Apache 2.0) annab
samad seitse atribuuti sama JSON-iga; tootja mõõtmisel 22 ms
kommentaar 4 CPU lõime peal, umbes 2200 kommentaari sekundis
ühel H100-l. **Teooria:** modereerimine liigub kahte suunda
korraga — alla väikese encoderi poole (maht) ja üles
poliitikat lugeva guard-LLM poole (vaidlused). Keskmine
üldmudel kaob vahelt ära. Atlase jaoks on modereerimismudel
keelemudel täie õigusega: ta loeb keelt ja otsustab selle
saatuse, ainult ei genereeri.

## 6. Soovitussüsteemid: otsus atlases

Küsimus järjekorrast: kas soovitussüsteemid kuuluvad atlasesse?

**Otsus (Teooria, põhjendatud):** jah, aga oma klassina
"käitumise keelemudelid", mitte LLM-ide loendusse. Piir:

| Tüüp | Atlasesse? | Põhjus |
|---|---|---|
| DLRM klassi järjestaja (embedding tabelid + MLP) | piiripealne, maini sugupuus | ei modelleeri järjestust, modelleerib tunnuseid |
| HSTU (Meta, ICML 2024) | jah, oma klass | kasutaja ajalugu järjestusena, järgmise tegevuse ennustus, 1,5T parameetrit, +12,4% online A/B teatel |
| PLUM (Google) | jah | Gemini baas + jätkutreening YouTube'i vaatamisjärjestustel, semantic ID-d, +4,96% CTR Shorts A/B teatel |
| OneRec (Kuaishou) | jah, oma klass | üks generatiivne mudel asendas kaskaadi kahel pinnal, 400M DAU, vaateaeg +1,6%, kulu 10,6% vanast (tootja teade) |
| TIGER (Alibaba, NeurIPS 2023) | jah, oma klass | semantic ID genereerimine e-kaubanduses |

**Fakt:** ühine niit on semantic ID: ese muudetakse lühikeseks
koodide järjestuseks (RQ-VAE), siis on soovitus sõna otseses
mõttes järgmise tokeni ennustus. **Teooria:** soovitussüsteem
ja keelemudel ühinevad mitte sellepärast, et soovitus õpiks
keelt, vaid sellepärast, et käitumine muudetakse keeleks —
tokeniteks. Atlases loendatakse nad eraldi: muidu upub
"mudelite arv" triljoniparameetrilistesse järjestajatesse,
mille parameetrid on peamiselt embedding tabelid.

## 7. Eesti nurk

**Fakt:** eesti keele koht varjatud mudelites on avalikult
mõõtmata: Gboardi/QuickType'i/SwiftKey eesti ennustuse kvaliteeti,
Gmaili halli teksti eesti keeles ja otsingu BERT-kihi eesti
käitumist ei ole keegi atlasele teadaolevalt avaldanud.
**Tõenäoline:** eesti kasutaja igapäevane keelemudeli kogemus on
peaaegu täielikult varjatud kiht — klaviatuur ja otsing —, mitte
juturobot. Tokenizeri maks (pakk 12: 2,26 korda) kehtib ka seal,
aga väikese sõnavaraga klaviatuurimudelil on see teine kuju:
10–30k sõnavara ei kata eesti käändevorme, seega ennustus toetub
rohkem isiklikule sõnastikule. See on mõõtmisauk, järjekorda.

## 8. Uudiste kontroll (viimased päevad)

**Fakt:** detsembri release'id on juba järjekorras (Ergo, MiniMax
M4, Prelude, ZAYA1.5, Step 5 jt). Uus tähelepanek sellest runist:
Perspective API sulgemine 31.12.2026 ja avatud asendajad;
NVIDIA Nemotron 3.5 Decision 8B lubatud kesk-detsembriks
(15.12 teatel) — otsustusmudelite klassi kontroll järjekorda.
Uut lipulaeva, mis nõuaks kohe kaarti enne järjekorra teemasid,
ei ilmunud.

## Kuumad leiud

1. **Fakt:** viivitus valib arhitektuuri: Gmail valis 2019 LSTM-i
   Transformeri asemel 60 ms eelarve pärast, kuigi Transformer oli
   parem; klaviatuur elab 20 ms ja 1,4–6,4M parameetriga.
2. **Fakt:** Hiina IME on suurim varjatud keelemudel: umbes 800M
   kasutajat, mudel otsustab märgi, mitte ei soovita sõna; 25,5 MB
   spetsialist võitis üldmudeleid kandidaatide järjestamisel.
3. **Fakt:** Google'i järjestust juhib 2018 BERT-i klass ja
   klikiõpe; MUM ja Gemini ei järjestata üldtulemusi tootja enda
   juhendi järgi. Vastusekiht ei ole järjestuskiht.
4. **Fakt:** modereerimine on otsuste arvult suurim keelemudeli
   kasutus (4,7B avaldust 180 päevaga DSA andmebaasis, 42%
   täisautomaatne) ja Perspective API suletakse 31.12.2026.
5. **Teooria:** soovitussüsteemid kuuluvad atlasesse oma klassina:
   HSTU 1,5T ja PLUM (Gemini + vaatamisjärjestused) ennustavad
   järgmist tokenit, kus token on ese. Käitumine muudetakse keeleks.

## Allikad

- Gboard föderaalõpe ja CIFG: https://ar5iv.labs.arxiv.org/html/2305.18465
- Gboard Neural Search Space, EMNLP 2024: https://aclanthology.org/anthology-files/pdf/emnlp/2024.emnlp-industry.93.pdf
- Gmail Smart Compose, KDD 2019 (kokkuvõte): https://windhaunting.github.io/2022/10/29/gmail_smart_compose
- Smart Reply, KDD 2016: http://ia903103.us.archive.org/21/items/arxiv-1606.04870/1606.04870.pdf
- Gmail Gemini 2024–2026: https://www.itechguides.com/gmail-gets-its-gemini-injection-what-googles-ai-actually-does-to-your-inbox/
- Gmail Workspace laiendus nov 2026: https://decodebyte.com/gemini-in-gmail-ai-overview-help-me-write-workspace-guide/
- Otsingu järjestussüsteemid: https://lumirank.ca/journal/google-ranking-doesnt-use-its-smartest-model
- Otsingu süsteemid tõendite järgi: https://www.laurelinlabs.com/search-systems
- Hiina IME ja HUOZIIME: https://arxiv.org/pdf/2604.14159
- Hiina IME turg: https://www.edgepedia.org/chinese-input-method
- chinese-ime-lm võrdlus: https://hysenlabs.com/projects/metasequoiaime-chinese-ime-lm
- Perspective API uus põlvkond: https://ar5iv.labs.arxiv.org/html/2202.11176
- Modereerimise seis 2026, DSA arvud: https://ki.wowasist.com/LANG/LANG-014-text-content-moderation-toxicity-detection.html
- Smaug-Toxicity-Perspective kaart: https://huggingface.co/abacusai/Toxicity-Lens
- Generatiivsed soovitused HSTU/PLUM/OneRec: https://louiswang524.github.io/blog/generative-retrieval/
- Soovituste generatiivne pööre: https://praveentn.live/learn/blog/the-generative-turn-in-recommender-systems
- Apple iOS 17 Transformer autocorrect: https://newstage.lifestyleasia.com/hk/tech/tech-news/apple-ai-features-at-wwdc-2023/
- SwiftKey 2026: https://appcomrade.com/google-play/microsoft-swiftkey-ai-keyboard-com.touchtype.swiftkey/
- Detsembri avatud mudelid: https://gpuwerk.com/blog/open-weight-llm-releases-december-2026/
