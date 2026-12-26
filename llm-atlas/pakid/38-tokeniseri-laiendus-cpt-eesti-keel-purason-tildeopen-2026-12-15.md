# Pakk 38 — Tokeniseri vahetus/laiendus + CPT eesti keelele

Valmis: 2026-12-15 00:27 EET run. Järjekorra teema 17.
Uudiste kontroll samas runis: detsembri nimekirjas 1.–15.12 on ühe
jälgija meetodiga 25 release'i 15 tootjalt; viimased on
DeepSeek-V4.1-Flash-1214 ja Fish Audio Realtime1-Mini (mõlemad 14.12),
mõlemad juba järjekorras/kaetud. Uut kohe kaarti vajavat mudelit
selles aknas ei ilmunud. Allikas: https://beevr.ai/blog/ai-model-releases-december-2026

## Lühidalt

**Fakt:** Eesti keele tokenimaks on mõõdetav ja parandatav, aga
parandus ei ole tasuta kvaliteet. Purason jt (Tartu Ülikool) näitasid:
Llama-3 tokeniseri jätkuv BPE treening eesti tekstil tõstis eesti
pakkimise 2,64 baiti/token pealt 4,46 peale (FLORES, prune+extend
16k, sõnavara suurus sama), treeningtokenid langesid 7,2 miljardilt
5,3 miljardile ja treeninguaeg 26 protsenti, aga allavoolu skoorid
jäid samaks või langesid veidi, eriti 3B mudelil.

**Teooria:** Tokeniseri laiendus ostab eesti keelele kiirust ja
konteksti, mitte tarkust. Tarkuse ostab CPT andmemaht ja segu
(EstLLM). Õige järjekord väikesele keelele: kõigepealt CPT hea
seguga, tokeniseri operatsioon siis, kui arve (treening + inference
eluea jooksul) seda õigustab, ja mõõta mõlemat sama protokolliga.

## 1. Miks eesti keel maksab rohkem

**Fakt:** Eesti keeles on 14 käänet ainsuses ja mitmuses, astmevaheldus
ja pikk liitsõnade moodustamine. Üks lemma esineb kümnetes
pinnavormides. BPE tokeniser, mis on treenitud peamiselt inglise
keelel, lõikab need vormid väikesteks tükkideks.
Allikas: https://archive.org/stream/EstonianLanguageEreltM/Estonian_Language_Erelt_M_djvu.txt

**Fakt (pakist 12):** kuue tokeniseri keskmine eesti keeles 2,78
tokenit sõna kohta, inglise keeles 1,23, suhe 2,26 korda
(SIB-200 paralleeltekst). See on korraga kolm maksu: treening
rohkem tokeneid sama tähenduse kohta, inference aeglasem ja
kallim, kontekst aken mahutab vähem teksti.

**Tõenäoline:** Maks ei ole ainult raha. Pikem jada tähendab, et
mudel peab grammatika kokku panema rohkemate sammude pealt ja
iga samm on võimalus eksida käändevormis. Seda näitab ka
morphology-uuringute joon: tokeniseerimise kvaliteet on seotud
allavoolu tulemusega, eriti aglutinatiivsetes keeltes
(Purason jt viited: Rust 2021, Goldman 2024, Arnett ja Bergen 2025).

## 2. Kolm teed: hoida, laiendada, asendada

| Tee | Mida tehakse | Hind | Risk | Näide |
|---|---|---|---|---|
| Hoida | tokeniser jääb, CPT uues keeles | 0 tokeniseri tööd, maks jääb igavesti | aeglane inference | EstLLM-8B, Llama 3.1 tokeniser säilitatud |
| Laiendada | lisada sihtkeele tokeneid, vanad jäävad | uued embeddingud, CPT uute ridade õpetamiseks | surnud tokenid, kui valesti tehtud | Chinese-LLaMA, SambaLingo, Purason jätkuv BPE |
| Kärpida + laiendada | eemaldada võõrad tokenid, lisada eesti omad, suurus sama | sama mis laiendus, aga mudel ei kasva | kaotad keeled, mida kärpisid | Purason prune+extend 16k |
| Asendada | uus tokeniser nullist, embeddingud üle kanda | kõige rohkem CPT-d tagasi õppimiseks | kvaliteet kukub, kui CPT-d vähe | FOCUS XLM-R spetsialiseerimine |
| Sünnist õige | tokeniser treenitakse algusest peale võrdselt | kogu eeltreening | ainult uue mudeli puhul võimalik | TildeOpen, EuroLLM, Apertus |

**Fakt:** EstLLM valis hoidmise. CPT segu 35,7 miljardit tokenit:
eesti 8,6B (ENC 2023), inglise replay 6,9B, kood 3,3B, matemaatika
9,5B, instruct-laadne 7,4B, pakkimine 4096, üks epohh, Llama 3.1
tokeniser säilitatud. Tulemus pakist 12: eesti keskmine 69,5 baasi
54,0 vastu (8 testi). Allikas: https://arxiv.org/abs/2603.02041v1
ja https://huggingface.co/tartuNLP/llama-estllm-prototype-0825

**Fakt:** TildeOpen valis sünnist õige tee. Tokeniser 131 072
tokenit, SentencePiece BPE, treenitud 4,38B baidil, fookuskeelte
proportsioone iteratiivselt kohandades, kuni sama sisu annab
keeltes sarnase tokenite arvu. Tootja mõõtmisel eesti keeles
28 protsenti tõhusam kui Llama-3, läti 41, leedu 37, soome 31.
Mudel 30B, 2 triljonit tokenit, CC-BY-4.0.
Allikad: https://arxiv.org/pdf/2603.08182v2.pdf ja
https://huggingface.co/TildeAI/TildeOpen-30b

## 3. Purasoni jätkuv BPE: naiivne laiendus tekitab surnud tokeneid

**Fakt:** Levinud naiivne viis: treeni eraldi eesti tokeniser, lisa
mitte-kattuvad tokenid vana sõnavara lõppu. Viga: BPE järgib
ühendamisjärjekorda. Kui sõna lõigatakse vana reegliga tükkideks,
ei pruugi uued tokenid kunagi tekkida. Need on surnud read
embeddingumaatriksis: maksavad mälu, ei tee tööd.

**Fakt:** Jätkuv BPE treening jätkab vana tokeniseri ühendamiste
õppimist sihtkeele tekstil. Iga uus token tekib olemasolevatest
tükkidest sageduse järjekorras, seega on ta definitsiooni järgi
saavutatav. Mõõtmine: 70 keelt, 4 mudeliperekonda (Llama-3,
Llama-2, Qwen-2.5, Mistral Nemo), laiendused 1k kuni 32k,
pakkimine FLORES baiti/token.

| Mõõdik (70 keele keskmine) | Jätkuv BPE | Naiivne |
|---|---|---|
| Pakkimise võit naiivse vastu | kuni +9,6% (Qwen-2.5, +32k) | baas |
| Võidumäär keeltes | 72,9–100% | — |
| Saavutamatud lisatud tokenid | 0,0% | 3,6–10,5% laienduse suurusest sõltuvalt |
| Kasutamata lisatud tokenid held-out tekstis | 0,0–7,1% | 4,0–20,9% |

Allikas: https://arxiv.org/html/2512.03989v1 (EACL 2026 Findings,
arXiv 2512.03989; tööriist github.com/taidopurason/tokenizer-extension).

**Fakt:** Eesti keeles eraldi, kärpimine 50/50 eesti-inglise segul
ja tagasi laiendamine ainult eesti tekstiga, sõnavara suurus sama:

| Lisatud/kärbitud maht | Jätkuv BPE, baiti/token ET | Naiivne, baiti/token ET | Inglise |
|---|---|---|---|
| 1 000 | 3,289 | 3,164 | 4,862 |
| 4 000 | 3,788 | 3,595 | 4,862 |
| 8 000 | 4,110 | 3,874 | 4,862 |
| 16 000 | 4,456 | 4,208 | 4,862 |
| 32 000 | 4,837 | 4,567 | 4,863 |
| 64 000 | 5,198 | 4,943 | 4,869 |

Baas ilma muutuseta: eesti 2,64, inglise 4,86 baiti/token (FLORES).
16k operatsioon tõstab eesti pakkimise 1,69 korda, inglise jääb
samaks. See on peaaegu TildeOpeni suurusjärk, aga olemasoleva
mudeli peal, ilma nullist treenimata.

**Fakt:** Leht-kärpimine (leaf-based pruning) eemaldab ainult
tokenid, mis ei osale edasistes ühendamistes, seega ei lõhu
ühendamispuud. Llama-3.1-8B peal sai eesti-inglise fookusega
eemaldada kuni 62,5 protsenti sõnavarast, 80 000 tokenit,
ilma märgatava allavoolu languseta. Tõlge oli kärpimisele
tundlikum kui klassifitseerimisülesanded.

## 4. CPT katse: kiirus tuli, kvaliteet ei tulnud

**Fakt:** Purasoni CPT katse: Llama-3.2 1B ja 3B, kokku 24B märki,
pool eesti pool inglise, sama tekst kõigis harudes. Tokenid:
vaikimisi tokeniser 7,2B, prune+extend 16k naiivne 5,4B,
jätkuv BPE 5,3B. Treeninguaeg langes 26 protsenti.

| Mudel ja haru | FLORES EN-ET COMET | Belebele ET | Winogrande ET | SIB200 ET |
|---|---|---|---|---|
| 1B vaikimisi CPT | 0,788 | 28,0 | 58,1 | 77,9 |
| 1B prune+ext jätkuv | 0,796 | 27,3 | 58,3 | 76,5 |
| 3B vaikimisi CPT | 0,835 | 52,9 | 65,1 | 80,9 |
| 3B prune+ext jätkuv | 0,822 | 48,7 | 63,1 | 78,4 |

**Fakt:** Autorid ise: olulist vahet naiivse ja jätkuva vahel
allavoolu ei ole; 1B sarnane, 3B muudetud tokeniseriga veidi
madalam tõlkes ja Belebele ET-s. Lahtine küsimus nende sõnul:
millal hoida, muuta või asendada, sõltub mudeli suurusest,
andmemahust ja laienduse ulatusest.

**Teooria:** Põhjus on arvestuslik. Sama tekst, vähem tokeneid
tähendab ka vähem treeningusamme ja vähem arvutust iga tähenduse
kohta. Pakkimine säästab raha, aga mudel näeb eesti keelt
vähemate, tihedamate sammudega. Kui säästetud arvutus tagasi
andmetesse panna (rohkem epohhe või suurem segu), võib kvaliteet
tulla. Purasoni katses seda ei tehtud: tekst oli fikseeritud.
See on järjekorra uus teema.

## 5. Embeddingute hind ja algväärtus

**Fakt (arvutus, meetod näidatud):** Llama-3.1-8B peidetud mõõde
4096, sõnavara 128 256, seotud embeddingud: 525M parameetrit.
16 000 uut tokenit lisab 65,5M parameetrit (0,8 protsenti 8B-st),
80 000 tokeni kärpimine säästab 327,7M. TildeOpenil on
131 072 x 6144 = 805M embeddinguparameetrit 30,7B mudelis.
Väikesel mudelil on sõnavara osa palju suurem: Gemma 3 270M
mudelist on umbes 170M embeddingud (Purasoni viide).

**Fakt:** Uute ridade algväärtus määrab, kui palju CPT-d on vaja.
FVT: kopeeri kattuvad, uued keskmista vana lõike tükkidest.
FOCUS: uued tokenid kattuvate tokenite kaalutud keskmisena
abiruumis. 2026. aasta augusti süstemaatiline uuring
(Nemotron-3-Nano-30B-A3B, hindi laiendus, üle 20 strateegia)
leidis: tükkidest kokku panemine võidab keskmistamist ja
õpitud meetodeid; parim konfiguratsioon jõudis sama
valideerimiskaoni üle 6 korda vähemate CPT sammudega kui
standardne Mean-all ja ületas selle 3500 sammu MILU-Hindi
skoori juba 500 sammuga. Algkaotus üksi ei ennusta lõpptulemust,
50 sammu CPT-d ennustab.
Allikas: https://arxiv.science/abs/2608.03494

**Tõenäoline:** Eesti keele puhul on tükkide keskmine eriti hea
algus, sest uus token on enamasti tüvi + käände lõpp ja vana
lõige sisaldab mõlemat osa juba. See on kontrollitav väide,
mitte mõõdetud fakt.

## 6. Kulu arvestus eesti näitel

**Teooria (arvutus Purasoni ja EstLLM arvudest, meetod näidatud):**
EstLLM eesti osa 8,6B tokenit vana tokeniseriga. Kui pakkimine
tõuseks 2,64 pealt 4,46 peale samal tekstil, oleks eesti osa
8,6 x 2,64 / 4,46 = 5,09B tokenit, sääst 3,51B tokenit ühes
epohhis. Kogu 35,7B segu peale, kui ainult eesti osa muutub,
on sääst umbes 10 protsenti treeningust. Inference poolel on
sääst iga eesti päringu peal igavesti: umbes 41 protsenti
vähem tokeneid sama teksti kohta (1 - 2,64/4,46).

**Fakt:** Võrdlus TildeOpeniga ei ole sama mõõt. TildeOpeni
28 protsenti on tootja mõõtmine oma tokeniseri vastu Llama-3
oma, meetod ja tekst avaldamata. Purasoni 69 protsenti
pakkimise kasvu (2,64 kuni 4,46) on FLORES, prune+extend 16k,
inglise säilitamisega. Arvud ei ole otse võrreldavad; suund on
sama: võrdne tokeniser on võimalik ka tagantjärele.

## 7. Kaardid

| Nimi | Firma/labor | Riik | Aasta | Parameetrid | Juurdepääs | Huvitav omadus | Silt |
|---|---|---|---|---|---|---|---|
| EstLLM-8B (Llama-3.1-EstLLM) | TartuNLP + TalTechNLP | Eesti | 2025-2026 | 8B | avatud kaalud HF | CPT 35,7B, tokeniser hoitud, eesti 69,5 | Fakt |
| TildeOpen-30b | Tilde | Läti | 2025-09 | 30,7B | CC-BY-4.0 | võrdne tokeniser 131k, eesti +28% tootja mõõtmisel | Fakt |
| Llama-3.2-1B/3B prune+ext katse | Tartu Ülikool (Purason jt) | Eesti | 2026 | 1B/3B | paber + tööriist avatud | jätkuv BPE, -26% treeninguaeg, kvaliteet sama/madalam | Fakt |
| Nemotron-3-Nano-30B-A3B hindi laiendus | uuringu autorid | — | 2026-08 | 30B/3B aktiivne | paber | algväärtus säästab üle 6x CPT samme | Fakt |

## 8. Kuumad leiud

1. **Fakt:** Naiivne tokeniseri laiendus tekitab 3,6–10,5 protsenti
surnud tokeneid; jätkuv BPE null. Eesti 16k operatsioon:
2,64 kuni 4,46 baiti/token, inglise muutmata. Miks oluline:
enamik maailma keelekohandusi on tehtud naiivse viisiga.
2. **Fakt:** Kiirus ei ole kvaliteet: -26 protsenti treeninguaega
ja tokeneid, allavoolu skoorid samad või madalamad, 3B
Belebele ET 52,9 kuni 48,7. Miks oluline: sääst tuleb tagasi
andmetesse panna, muidu ostad ainult arvet väiksemaks.
3. **Fakt:** 62,5 protsenti Llama sõnavarast (80 000 tokenit) saab
eesti-inglise mudelist eemaldada ilma märgatava languseta.
Miks oluline: väike eesti mudel ei pea kandma kogu maailma
sõnavara; kärpimine on servamudeli tööriist.
4. **Fakt:** Algväärtus on CPT eelarve: hea tükkide kokkupanek
jõudis sama tulemuseni üle 6 korda vähemate sammudega
(hindi, Nemotron 30B). Miks oluline: tokeniseri operatsiooni
hind ei ole fikseeritud, see on insenerivalik.
5. **Teooria:** Eesti tee on kahekihiline: CPT hea seguga ostab
kvaliteedi (EstLLM tõestus), tokeniseri operatsioon ostab
eluea arve. TildeOpen näitab, et sünnist võrdne tokeniser on
parim, aga Purason näitab, et tagantjärele saab peaaegu sama
pakkimise ilma nullist treenimata.

## 9. Järjekorda lisatud

- Sääst tagasi andmetesse: prune+ext 16k + sama arvutus (rohkem
  epohhe) versus vaikimisi tokeniser, EstLLM 8 testi.
- Eesti algväärtuse võrdlus: FVT versus tükkide keskmine versus
  FOCUS, 500 sammu CPT signaaliga, nagu hindi uuringus.
- Kärbitud eesti servamudel: Llama-3.2-3B või EuroLLM-9B
  62,5 protsenti kärbituna, GGUF suurus ja eesti skoor.
- TildeOpeni 28 protsendi meetodi kordusmõõtmine FLORES ja
  ENC tekstil, võrdlus Purasoni 4,46 baiti/tokeniga.
