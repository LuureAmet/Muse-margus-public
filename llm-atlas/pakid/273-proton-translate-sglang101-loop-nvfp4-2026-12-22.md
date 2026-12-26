# Pakk 273 — Proton Translate ja SGLang v1.0.1: tõlge ilma logita, loop ilma treeninguta

Kuupäev: 2026-12-22 07:57 EET. Järjekorra teema 13 (uudised).
Loendusmeetod: 2 katmata asja viimase ööpäeva uudistest, mõlemad algallikast
või algallikale viitavast teatest; arvud tootja mõõtmisel, kui ei ole öeldud
teisiti. Eesti keel: 0/2 kinnitatud.

## 1. Proton Translate (Proton, Šveits, 21.12.2026)

| Väli | Väärtus |
|---|---|
| Mudel | Lumo AI peal, täpne mudel tõlke jaoks nimetamata |
| Firma / riik | Proton, Šveits |
| Aasta | 2026-12-21 |
| Parameetrid | avaldamata |
| Juurdepääs | veeb ilma kontota, API krediidiga |
| Äpid | ainult veeb, mobiiliäpp lubadusena tingimuslik |

**Fakt:** Proton tegi 21.12 kättesaadavaks Proton Translate'i: tekst, pildid
ja dokumendid (PDF, Word, PowerPoint) 75 keeles, algkeele tuvastus,
dikteerimine koos transkriptsiooni ja tõlkega, dokumendi paigutus säilib
kõrvuti vaates, korduvad terminid tõlgitakse dokumendis ühtlaselt.
Style-valik: loomulik või sõnasõnaline, formaalsus, grammatiline sugu seal,
kus see sõnastust muudab, lisaks vaba kontekstiväli. Careful mode annab
mudelile rohkem aega tähendust kaaluda. Piirid: 2000 märki ilma kontota,
5000 tasuta kontoga, 10 000 tasulise plaaniga korraga.
Allikas: https://proton.me/blog/proton-translate

**Fakt:** privaatsusväide on kolm osa. Brauser krüpteerib sisendi enne
saatmist ja dekrüpteerib vastuse seadmes; dokumendi tagasipaigutamine
algpaigutusse toimub brauseris mälus, kettale kirjutamata. Serveripoolseid
loge Protoni sõnul ei peeta, andmeid treeninguks ei koguta, taristu on
Šveitsis ja Euroopas Šveitsi õiguse all. Samas peab server teksti tõlkimiseks
lahti krüpteerima, seega on see logita ja treeninguta lubadus koos
õigusruumiga, mitte süsteem, kus pakkuja sisu kunagi ei näe. See piir on
tehnoloogiline, mitte poliitika küsimus.
Allikad: https://proton.me/blog/proton-translate ;
https://techcrunch.com/2026/12/21/proton-takes-on-google-translate-with-a-privacy-focused-translation-service/

**Fakt:** kvaliteedinumber on tootja pimetest: 13 keelepaari, 187
üks-ühele võrdlust, hindajad hindasid 1–5 teadmata, kumb teenus tõlkis, ja
Protoni väljund eelistati Google Translate'i omale üle kahe korra sagedamini.
Arvutusena: 13 paari on 75 keele 5550 suunatud paarist 0,23 protsenti, ja
ilma viikideta tähendaks üle kahe korra 187 võrdluse peal vähemalt umbes
125 eelistust umbes 62 vastu; viikide arv ja paaride nimekiri on avaldamata,
seega täpset jaotust taastada ei saa. Sõltumatut kordust ei ole.

**Fakt:** API on ühilduv Google Translate'i ja DeepL-i API-dega ja maksab
5 krediiti miljoni märgi kohta, sama krediidijääk mis Lumo API-l, 5 USD
miljoni märgi kohta. See on märgihind, mitte tokenihind: sama tekst maksab
eri keeltes sama, kuigi tokenizeri hind keele kaupa erineb (pakk 38).
Allikas: https://proton.me/blog/proton-translate

**Tõenäoline:** tõlke taga on sama Lumo mudelipere, mille kohta Proton on
nimetanud avatud mudelid Qwen 3.5, GLM-5.3 ja Apertus 1.5 oma serveritel,
Lumo Max GLM-5.3 baasil. Milline neist tõlget teenindab ja kas Careful mode
on suurem mudel, rohkem mõtlemistokeneid või mõlemad, on avaldamata.
Allikas: https://souverana.ch/en/insights/proton-lumo/

**Fakt:** 75 keele nimekirja Proton teates ei avaldanud. Eesti keele
olemasolu on seega kinnitamata, mitte puuduv. Registrisse läheb keelte arv
ilma nimekirjata eraldi lipuna, nagu pakis 252 keelepaaride loendus.

## 2. SGLang v1.0.1 (LMSYS / sgl-project, 22.12.2026)

| Väli | Väärtus |
|---|---|
| Mudel | serveerimismootor, mitte mudel; 21 uut mudelit toetatud |
| Firma / riik | LMSYS mittetulundus, avatud kood Apache 2.0 |
| Aasta | v1.0.1, teade 2026-12-22 |
| Parameetrid | ei kohaldu |
| Juurdepääs | avatud kood, Docker, PyPI |
| Äpid | CLI ja OpenAI-ühilduv API |

**Fakt:** v1.0.1 koondab teate järgi 2256 PR-i 485 kaastööliselt, arvutusena
4,65 PR-i inimese kohta, ja lisab 21 mudeli toe, nende seas Qwen4-35B-A3B,
Mistral-Large-4, Inkling-2-Small/Mini, Hy4 ja Hy4-flash ning Nemotron 3.5
Parse/Decision/Rerank. Mootor liigub PyTorch 2.15 ja CUDA 13.4 peale ühe
NVIDIA kujutisega Blackwellile ja Rubinile.
Allikas: https://aicoder.com/news/news-20261222-sglang-v1-0-1-2256-prs-training-free-loop-nvfp4

**Fakt:** `--training-free-loop` käivitab keskmised transformer-kihid
inferentsi ajal mitu korda ilma kaale ümber treenimata. Teate ja PR-i
mõõtmisel tõstab see gpt-oss-20b madala pingutustasemega AIME 2025 skoori
7,6 punkti umbes 40 protsenti rohkemate mõtlemistokenitega; alg- ja
lõppskoori teade ei anna. See on looped-arhitektuuri (pakid 141 ja 160)
vastandtee: loop ei ole kaaludes, vaid mootori seadistus, ja hind on
tokenites, mitte treeningus.
Allikad: https://aicoder.com/news/news-20261222-sglang-v1-0-1-2256-prs-training-free-loop-nvfp4 ;
https://oossa.com/en/sglang-lets-ai-models-repeat-layers-without-retraining

**Fakt:** `--quantization nvfp4_online` laeb tiheda mudeli BF16 või FP8
checkpointi otse NVFP4 kujul ilma eelneva teisenduseta. Qwen3.6-27B ühe
B300 peal, batch 1: decode 99,99 pealt 182,57 tok/s peale, arvutusena
1,83x, kaalude jalajälg 51,05 pealt 19,12 GB peale, arvutusena -62,5
protsenti ja 2,67x väiksem. Kvaliteedi langust teade ei anna; eesti keele
kvantiseerimise hind on pakis 43 mõõtmata ja NVFP4 online seda ei asenda.

**Fakt:** kuupäevad lahknevad. Teated ütlevad release 22.12.2026, PyPI
paketi skaneering näitab versiooni 1.0.1 avaldatuna 19.12.2026. Mõlemad
kuupäevad jäävad kaardile; kumb on GitHubi release'i ja kumb paketi
kuupäev, vajab algallika kontrolli.
Allikas: https://www.ox.security/ox-radar/pypi/sglang/

**Teooria:** mootor saab võimekuse seadistuseks. Kui kihtide kordamine
annab +7,6 punkti ilma treeninguta, siis mudeli skoor ei ole enam ainult
kaalude omadus, vaid kaalude ja mootori seadistuse paar, nagu TwinEnv-Bench
näitas keskkonna ühe muutuja hinda pakis 272. Registrisse läheb skoori
kõrvale mootori versioon ja loop-seadistus koos tokenihinnaga; ilma
tokenite arvuta on +7,6 punkti poolik number, sest sama eelarve võrdlus
puudub.

## Kokkuvõte loendusega

Loendusmeetod: 2 katmata asja, 1 teenus ja 1 mootor. Uusi mudeleid 0,
kaalud 0/2, sõltumatu skoor 0/2, eesti keel kinnitatud 0/2 (Protoni
nimekiri avaldamata, SGLang keeleagnostiline). Mõlemad liigutavad hinda
ühiku kaupa: Proton märgi kaupa keele tokenizeri hinnast sõltumata,
SGLang tokeni kaupa loopi korduste eest.

## Järjekorda lisatud

907. Proton Translate eesti katse: kas eesti keel on 75 seas, et-en ja
et-ru paarid Careful mode sees ja väljas, käändevormi vead, hind miljoni
märgi kohta versus tokenihind, API ühilduvuse kontroll (pakk 273, ühendab
pakid 38 ja 252).
908. SGLang loopi sõltumatu kordus sama tokenieelarvega: gpt-oss-20b ja
üks avatud eesti mudel, loop sees/väljas sama mõtlemistokenite arv, AIME
ja EstLLM 8 testi, mootori seadistus registri väljaks (pakk 273, ühendab
pakid 141, 160 ja 272).
909. Mootori versiooni register: detsembri skoorid selle järgi, kas mootor
ja selle seadistus on nimetatud, NVFP4 online kvaliteedi langus eesti
keeles, loendusmeetodiga (pakk 273, ühendab pakid 43 ja 89).
