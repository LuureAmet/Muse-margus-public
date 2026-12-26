# Pakk 172 — FlashProve: tõestus, milline mudel vastas; mudel kirjutab teise mudeli kerneli uuele kiibile

Kuupäev: 2026-12-19 04:57 EET run. Teema: järjekorra ülemine 13 (uudised).
Uudiste kontroll: 18.–19.12 lipulaevad (Gemini Helium, GPT-Live-1.2, Muse
Glimmer 1.5, Mistral 5 NemoChonk, Inkling Interaction) on pakkides 139–168
juba kaardistatud. Katmata jäi kaks tehnoloogiat, mis ei ole uued mudelid,
vaid mudeli identiteedi ja mudeli enda kirjutatud serveerimiskoodi kiht:
Anthropicu FlashProve uuendus (17.12) ja OpenAI + Etched kernelid (18.12).

## 1. FlashProve kaart

| Väli | Sisu |
|---|---|
| Nimi | FlashProve, detsembri uuendus (novembri prototüübi järglane) |
| Firma | Anthropic, USA |
| Release | 2026-12-17 |
| Tüüp | commit-and-prove zkSNARK, avatud lähtekoodiga uurimisprototüüp |
| Mida tõestab | vastus on kooskõlas eelnevalt kinnitatud (committed) mudeliga, kaale avaldamata |
| Uus: arhitektuuri peitmine | avaldatakse ainult arhitektuuride klass DSL-is (attention, MoE, state-space plokid); tõestus ei näita, milline klassi liige jookseb |
| Uus: kaitsekihi tõestus | sama DSL kirjeldab safeguard'i; pakkuja kinnitab mudeli ja kaitsekihi spetsifikatsiooni ning tõestab, et kaitsekiht jooksis päringu ja vastuse peal |
| Kiirus | kuni 3680 tokenit/s H100 kohta 1k päringul, arhitektuuri peitmisega 2900, novembris 110 |
| Hind | tootja hinnang 3–5x vLLM prefilli kulu, peitmisega 4–7x |
| Kontekst | lühike režiim kuni 8k, pikk kuni 256k (fast variant; peitmine ja bf16 kuni 128k) |
| Kontroll | 0,3–0,6 s ühe CPU tuuma peal 1k tokeni juures; Rusti verifier, formaalselt tõestatud Lean verifieri vastu, kompileerub WebAssemblyks brauserisse |
| Krüpto | ainult BLAKE2b räsi, random oracle mudel, plausibly post-quantum väide |
| Staatus | uurimisprototüüp, sõltumatut turvaauditit ei ole |

Allikas: Anthropicu postitus, loetud koopia kaudu
https://jacobbrooke95.github.io/anthropic-audio/episodes/research-2026-12-17-progress-on-flashprove/
(originaal https://www.anthropic.com/research/progress-on-flashprove ).

**Fakt:** tõestus ei ole token-tokeni vastavus. Mõõdetakse DiFR skoori
(Divergence-From-Reference): kui usutav on iga vastuse token kinnitatud
mudeli jaotuse järgi. Krüptograafia tõestab skoori piiri õigsust, skoor ise
on ebatäiuslik: aus vastus võib halvasti skoorida ja manipuleeritud hästi.
Üks tõestus ei garanteeri mudelit; kindlus tuleb paljude tokenite ja
erinevate promptide pealt statistikana.

**Fakt:** lähedane variant läbib. Katses serveeriti 4-bitise versiooni
vastuseid ja kontrolliti kinnitatud 10-bitise vastu: inglise tekstil
üldiselt läbisid, täiesti teise mudeli vastused peaaegu kunagi mitte.
See on täpselt paki 33 vaikse asenduse register ja paki 165 kvantiseerimise
küsimus: sama nimi, teine kvant — tõestus seda ei püüa, kui kinnitatud
versioon ja serveeritud versioon on mõlemad ausalt samast perekonnast.

**Fakt arvutusena:** 3680 / 110 = 33,5x novembri kiiruse vastu (tootja
ütleb kuni 30x). Arhitektuuri peitmise hind on (3680 − 2900) / 3680 =
21,2% läbilaskest. Tõestuse suurus 23 MB 344 päringu partii kohta on
arvutusena umbes 68 KB päringu kohta; ühekordne allalaadimine 6 MB.
Pika konteksti hind: fast variant langeb 3680 pealt 247 tokeni/s peale
256k juures, arvutusena 14,9x aeglasem, aga ikka kiirem kui novembri
versioon 1k juures. Tootja enda ausus: sünteetilisel koormusel 6–16x
vLLM serveerimisajast vestlustel ja 160–190x pikkadel agentide
sessioonidel, sest ajalugu tõestatakse igal voorul uuesti.

**Fakt:** arhitektuuri peitmise tõestusnäide peitis kaks väga erinevat
mudelit ühe klassi sisse: Llama 4 Maverick ja NVIDIA Nemotron 3 Super.
Lekke kanalid jäävad lahti: vastused ise, skoorid, kaitsekihi tulemused
ja ajastus võivad mudeli reedata — tõestus katab ainult commitment'i ja
tõestused.

**Teooria:** see on kolmas vastus küsimusele "milline mudel tegelikult
vastas" atlases: vaikse asenduse register (pakk 33, dokumenteerimine),
sõrmejälje mõõtmine (pakid 101/126, käitumise statistika) ja nüüd
krüptograafiline tõestus. Hind liigub usaldusest arvutusse: 3–5x prefilli
kulu on odav võrreldes sellega, et täna ei saa API klient üldse kontrollida,
kas alias liikus. Kaitsekihi tõestus ühendab paki 129 (kaitsekihil ei ole
versiooni 0/5 laboril): siin saab kaitsekiht spetsifikatsiooni ja
kinnituse, isegi kui selle sisu jääb salajaseks. Register vajab välju:
kinnitatud mudeli spetsifikatsioon, kvantiseerimise bittlaius kinnituses
versus serveerimises, DiFR piir, tõestuse hind tokeni kohta.

**Tõenäoline:** eesti keele nurk on mõõtmata: DiFR skoor eesti tekstil,
kus tokeniseerimise maks on 2,26x (pakk 40), võib ausa vastuse skoori
halvendada, sest mudeli jaotus eesti tokenitel on lamedam. See on
kontrollitav katse avatud mudeliga, järjekorda 598.

## 2. OpenAI + Etched: mudel kirjutab kerneli kiibile, mida treeningus ei olnud

| Väli | Sisu |
|---|---|
| Kes | OpenAI mudelid (nimetamata) + Etched, USA inference-kiibi startup |
| Kuupäev | 2026-12-18 |
| Ülesanne 1 | Kimi-K3 Gated MLA kernel dokumentatsioonist nullist: 97% roofline'ist 28 tunniga, cosine similarity üle 0,999 |
| Ülesanne 2 | ekspertide + agentide optimeeritud Kimi-K3 2.8T prefill +14,2% kiibi kohta 30 tunniga |
| Ülesanne 3 | DeepSeek-V3.1 671B decode: C=1 +27%, C=16 +49%, C=256 +116%, KL divergents kuni 0,015 |
| Ülesanne 4 | Kimi KDA decode kernel C=8: +21,25% inseneri baasi vastu |
| Väide | Etchedi arhitektuur ja programmeerimiskeskkond ei olnud mudelite treeningandmetes |
| Puudu | milline mudel, arvutus-eelarve, absoluutne tok/s, sõltumatu kordus, tootmiskasutus |

Allikas: https://openai.com/index/faster-inference-with-etched/

**Fakt:** kõik neli arvu on tootjate ühine mõõtmine esimesese põlvkonna
riistvaral, mis alles läheb massitootmisse. 97% roofline'ist käib ühe
kerneli kohta, mitte terve mudeli ega kiibi kohta; roofline on ise
hinnanguline lagi. Valitud töökoormused on Hiina avatud kaalude mudelid
(Kimi-K3, DeepSeek-V3.1), mitte OpenAI enda kinnised kaalud.

**Teooria:** kernelikirjutamine on uus mudeli omadusliik atlases
otsustus-, trajektoori- ja jooksva komponendi mudelite kõrval (pakid
36, 135, 167): mudel ei vasta kasutajale, vaid kirjutab koodi, mille peal
teised mudelid jooksevad. Kui portimine uuele kiibile maksab 28–30 tundi
seinakella, kaotab CUDA ökosüsteemi lukk osa hinnast: iga uus kiip ei
vaja enam kuudepikkust kernelimeeskonda enne esimest mudelit. Register
vajab kerneli rida: sihtkiip, töökoormus, roofline osa, numbriline
kontroll (cosine/KL), seinakell ja arvutus-eelarve eraldi — viimane on
siin avaldamata, seega 28 tundi ei ole ressursihinnang.

**Tõenäoline:** sama oskus töötab ka vastupidi: mudel, mis kirjutab
kerneli, suudab kerneli ka auditeerida ja leida, kus serveeritud mudel
kinnitatust erineb. FlashProve ja Etched on sama mündi kaks külge:
üks tõestab, milline mudel jooksis, teine teeb jooksmise uuel riistvaral
odavaks. Mõlemad nihutavad usalduse nimest ja aliasest mõõdetava artefakti
peale.

## 3. Uudiste kontrolli ülejääk

**Fakt:** 19.12 hommiku uudisvoog (toolsift.ai päevakokkuvõte,
https://toolsift.ai/llm-news/2026-12-19/ ) loendab samad lipulaevad, mis
on juba kaardistatud; uut katmata mudelit ei ilmunud. Anthropicu Rattle
verifitseerimiskeel kuulub programmeerimiskeelte atlasesse (pakk 168
märkus), Databricks Decisions API GA ja Cinetic v3 järjekorda 599–600.

## Järjekorda lisatud

598. FlashProve DiFR skoor eesti tekstil: aus vastus versus teise mudeli
vastus, tokenimaksu mõju skoori jaotusele, avatud mudeliga kohalikult.
599. Databricks Decisions API GA multimodaalsena: otsustusmudeli kaart,
hind otsuse kohta, võrdlus pakkide 36/171 kandidaatidega.
600. Kernelikirjutamise register: Etched, chonk.cpp ja teised; roofline
osa, numbriline kontroll, seinakell versus arvutus-eelarve, milline
mudel kirjutas.
