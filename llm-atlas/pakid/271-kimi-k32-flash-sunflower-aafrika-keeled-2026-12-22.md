# 271 — Kimi K3.2 Flash ja Sunflower: hind ilma API-ta, keeled ilma lipulaevata

Kuupäev: 2026-12-22 06:27 EET run. Allikad loetud 2026-12-22.
Järjekorra teema 13 (uudised) ja 683 (Kimi Flash ametlik teade).
Eelnevad pakid: Kimi/Hiina 17, 59 ja 125, Aafrika ja väikesed keeled
31 ja 117, eesti mõõtmine 37, hind ja tasemed 28 ja 100.

## Lühidalt

**Fakt:** Kimi K3.2 Flash (Moonshot AI, Hiina, teade 22.12.2026) on
Moonshoti esimene Flash-taseme mudel: 1M tokeni kontekst, pilt ja video
natiivse sisendina, elus Kimi.ai-s, Kimi äpis, Kimi Workis ja Kimi
Code'is, levik kuni 12 tundi. Teatatud API hind on 0,30 USD 1M sisendi
ja 1,20 USD 1M väljundi kohta, vahemälu lugemine 0,006 USD (tootja
sõnul 98 protsenti odavam, arvutusena 0,006/0,30 = 0,02 ehk täpselt
-98 protsenti), vahemälu kirjutamine 0,30 USD 5 minuti ja 0,60 USD
1 tunni kohta. Hind on K3.1 Pro omast tootja kajastuse järgi umbes
85 protsenti madalam. Aga API platvormi hinnaleht ütleb samal hommikul,
et mudel ei ole API platvormil veel saadaval ja suunab müügi juurde;
kaalud lubatakse "lähinädalatel", Hugging Face'il neid lugemise ajal
ei olnud. Parameetrite arvu ja litsentsi tootja ei avalda.

**Fakt:** Sunflower (Sunbird AI, Uganda; v2 teade, detsembri 2026
uuendus) on kahe avatud mudeli pere 67 Aafrika keelele pluss inglise
ja prantsuse keel: Sunflower-Qwen3.8-27B (Qwen3.8-27B baas, jätkuv
eeltreening + SFT + GRPO) ja Sunflower-Qwen3.5-9B (Qwen3.5-9B baas).
Tootja mõõtmisel SALT-68 testil (67 keelt + prantsuse, 100 lauset
keele kohta, mõlemad suunad, chrF) saab 27B detsembri versioon 47,0
(septembri 46,8 vastu), 9B 45,8; parim teine avatud mudel 32,3,
Claude Sonnet 4.5 38,9, GPT-5.1 38,0, Gemini 3.1 Pro 48,5. Aafrika
keeltesse tõlkimisel, raskemal suunal, on 27B Gemini tasemel
(41,6 vastu 41,8 arvutusena -0,2 punkti) ja 31 Uganda keelel ees
39,2 vastu 34,8 (arvutusena +4,4 punkti). 21.12 ilmus 9B GGUF
(Apache 2.0): Q4_K_M 5,7 GB perplexity +1,1 protsenti bf16 vastu,
Q6_K 7,4 GB ja Q8_0 9,5 GB mõõdetava kaota, imatrix umbes 570k
tokenil oma keelte andmetest, perplexity mõõdetud 2148 SALT-68
lause peal.

**Teooria:** kaks mudelit on detsembri kaardi kaks vastassuunda.
Kimi müüb hinda ja skoori enne juurdepääsu: hind, tabel ja lubadus
on olemas, API ja kaalud mitte. Sunflower müüb juurdepääsu enne
skoori usaldust: kaalud, GGUF, hindamiskood ja keelte astmed on
väljas, aga skoor on tootja oma mõõdupuu peal ja sõltumatu kordus
puudub. Register vajab mõlema juurde välja "mis on täna tegelikult
kasutatav" eraldi teatatud hinnast ja teatatud skoorist.

## 1. Kimi K3.2 Flash kaart

| Väli | Väärtus |
|---|---|
| Nimi | Kimi K3.2 Flash (`kimi-k3.2-flash`) |
| Firma / riik | Moonshot AI (Kimi), Hiina |
| Release | teade 22.12.2026, levik Kimi äppides kuni 12 h |
| Tüüp | reasoning, multimodaalne sisend (tekst, pilt, video) |
| Arhitektuur | avaldamata |
| Parameetrid | avaldamata (koguarv ja aktiivne osa mõlemad) |
| Kontekst | 1M tokenit |
| Juurdepääs | Kimi.ai, äpp, Work, Code; API platvormil veel ei ole, müük; kaalud lubatud lähinädalatel |
| Hind (teatatud) | sisend 0,30, väljund 1,20, vahemälu lugemine 0,006 USD / 1M tokenit |
| Litsents | avaldamata |
| Eesti keel | nimetamata |

**Fakt:** tootja benchmark-tabelis on 33 rida (kood, agentne töö,
reasoning, teadmine, multimodaalne), Flash Max pingutusel,
temperatuur 1,0, top-p 0,95, kood Claude Code harnessis. DeepSeek
V4.1-Flash-1214 vastu juhib Flash 29 real 33-st (arvutusena
87,9 protsenti ridadest); DeepSeek juhib Terminal-Bench 4.1
(61,1 vastu 60,6), OSWorld v2.1 ja kahte Kimi enda indeksit.
MiniMax M4 vastu juhib Flash 28 real 29-st, kus mõlemal skoor on.
Claude Opus 5.5 vastu juhib Flash 5 real 29-st (arvutusena
17,2 protsenti): SWE-sweep, APEX-Agents, AutomationBench-AA,
GDP.pdf ja OSWorld v2.1. Kogu tabelis on Flash esikohal kuuel real.
Näited: FrontierSWE v2 46,2 (DeepSeek 39,7, MiniMax M4 38,8,
Opus 5.5 62,3), APEX-Agents 76,2, AutomationBench-AA 76,0,
GPQA-Diamond 93,2 (Opus 5.5 94,1), HLE-Diamond 39,0 (Opus 5.5 67,9,
arvutusena vahe -28,9 punkti).

**Fakt:** sõltumatu mõõtmine on olemas ühelt mõõtjalt. Artificial
Analysis annab K3.2 Flashile Intelligence Index v5.1 skoori 43,
samal tasemel Kimi K3.1 Pro ja MiniMax M4 Max pingutusel ning
5 punkti üle DeepSeek V4.1 Flash 38-st. AA ridadest: Terminal-Bench
4.1 57,1 protsenti tootja 60,6 vastu (arvutusena -3,5 punkti,
eri harness), MMMU-Pro 83, HLE-Diamond 39,3 tootja 39,0 lähedal,
FrontierCode-AA 2.0 30,3, AutomationBench-AA v1.5 75,7 tootja
76,0 lähedal. AA mõõtmisel genereeris mudel ülesande kohta
277 000 väljundtokenit; teatatud väljundhinnaga on see arvutusena
277 000 / 1 000 000 x 1,20 = 0,33 USD väljundkulu ülesande kohta
ainult väljundi pealt, sisend ja vahemälu eraldi. AA liigitab
mudeli omandiõigusega (proprietary), avalik API puudub, kaalud
puuduvad; AA release kuupäev on 21.12 tootja 22.12 teate vastu.

**Fakt:** tootja nimetab ise kolm piirangut: üle seletamine,
Max pingutusel üle mõtlemine ja ulatuse ületamine (scope overreach).
Soovitus on Low või High igapäevaseks, Max raskeimatele. Mudel on
kohandatud mitmele kiibile, nimetatud Huawei Ascend 950DT ja
T-Head Zhenwu M890; K3.1 Pro jääb tootja sõnul nõudlikel ülesannetel
tugevamaks ja Flash on mõeldud ka paralleelseks täitja-alamagendiks
K3.1 Pro orkestreerimisel.

**Tõenäoline:** Flash on destilleeritud või kärbitud K3 liini
tuletis, mitte nullist treenitud väikemudel, sest AA skoor on
K3.1 Pro tasemel ja hind on umbes 85 protsenti madalam; tootja
päritolu ei kirjelda, seega jääb see tõenäoliseks, mitte faktiks.
Kontrollpunkt on kaalude ilmumine: parameetrite arv, litsents ja
see, kas kaalud on täisversioon või nõrgendatud (võrdlus pakk 125,
MiniMax M4 nõrgendatud avalik versioon).

## 2. Sunflower kaart

| Väli | Sunflower-Qwen3.8-27B | Sunflower-Qwen3.5-9B |
|---|---|---|
| Firma / riik | Sunbird AI, Uganda | Sunbird AI, Uganda |
| Baas | Qwen3.8-27B | Qwen3.5-9B |
| Meetod | jätkuv eeltreening + SFT + GRPO | jätkuv eeltreening + instruct tuning |
| Keeled | 67 Aafrika keelt + prantsuse (+ inglise) | 67 Aafrika keelt + inglise, prantsuse |
| chrF SALT-68 (tootja) | 47,0 (detsember), enne 46,8 | 45,8 |
| chrF eng→xx / xx→eng | into-Africa 41,6 (kogu komplekt) | 42,1 / 49,6 |
| Juurdepääs | kaalud HF-il, gated tingimuste nõustumisega | kaalud HF-il, GGUF 21.12 Apache 2.0 |
| Eesti keel | puudub | puudub |

**Fakt:** detsembri uuendus asendab septembri 2026 release'i 27B
juures: tõlge veidi parem (47,0 vastu 46,8 arvutusena +0,2 punkti),
mõtlemisega reasoning palju parem (AfriMGSM 75,8 vastu 60,6
arvutusena +15,2 punkti; AfriMMLU 74,5 vastu 71,3 arvutusena
+3,2 punkti) ja tööriistakasutus, mis eelmisel release'il oli
suures osas kadunud, on tagasi. Baasi enda skoor samal testil on
29,7 (Qwen3.8-27B), treening tõstab selle 46,2 peale v2 teates
(arvutusena +16,5 punkti) ja Aafrika keeltesse suuna 24,1 pealt
41,6 peale (arvutusena +17,5 punkti). 9B baas Qwen3.5-9B saab
25,7, Sunflower 9B 45,8 (arvutusena +20,1 punkti); parim teine
avatud mudel AfriqueQwen3.5-9B Instruct v1 saab 32,3 ja Uganda
31 keelel 23,3 Sunflower 9B 42,0 vastu.

**Fakt:** keelte kate on astmetega ausalt kirjas. GGUF kaardi
järgi hea (chrF 50 ja üle) 29 keelt, mõõdukas (35–50) 20 keelt,
põhitase (alla 35) 18 keelt; arvutusena 29 + 20 + 18 = 67 keelt,
osakaalud 43,3 / 29,9 / 26,9 protsenti. Põhitaseme keelte juures
soovitab kaart kõneleja kontrolli enne kasutamist. Tõlke prompt on
fikseeritud mall ("Translate to {keel}: {tekst}"), temperatuur 0;
9B reasoning ei ole optimeeritud ja kaart soovitab mõtlemise välja
lülitada, eriti tõlkel. Hindamiskood on avalik
(github.com/SunbirdAI/sunflower), samad laused, promptid ja
väljundeelarved igale mudelile tootja sõnul; sõltumatu kordus
puudub.

**Fakt:** 27B repo on gated: failidele ligipääs nõuab HF
tingimustega nõustumist, kuigi repo on avalik. 9B GGUF on
Apache 2.0 ilma väravata ja teksti-only, nägemisencoder välja
jäetud. Sama pere kaks astet on seega eri juurdepääsuga: väiksem
vabam kui suurem.

**Teooria:** Sunflower on eesti keele jaoks peegel, mitte konkurent.
Retsept on sama, mida pakid 12, 38 ja 116 eesti keelele mõõtsid:
avatud baas + jätkuv eeltreening oma keelte korpusel + SFT, ja
tulemus on baasist arvutusena +16,5 kuni +20,1 chrF punkti oma
keeltel, 9B peaaegu 27B tasemel (vahe arvutusena 1,2 punkti
kolmandiku suuruse juures). Eesti vastand on see, et Sunbird
mõõdab 67 keelt ühe avaliku koodiga ja avaldab astmed keele kaupa;
eesti mudelitel on pakkide 37 ja 189 järgi keelte nimekiri sageli
ilma mõõdetud numbrita. Register vajab keele kaupa astme välja
(hea / mõõdukas / põhi) nimekirja asemel.

## 3. Loendus ja võrdlus

Loendusmeetod: selle runi uudiste kontroll 22.12 hommikul
(otsingud inglise keeles, release teated ja HF trending), võrdlus
INDEX pakkidega 1–270. Katteta uued asjad: 2 (Kimi K3.2 Flash,
Sunflower pere koos GGUF-iga). Kaalud täna kasutatavad: 1/2
(Sunflower; Kimi lubadus). API täna kasutatav: 0/2 (Kimi müügi
taga, Sunflower kohalik). Sõltumatu skoor: 1/2 (Kimi AA 43;
Sunflower ainult tootja). Eesti keel: 0/2. Hind teatatud ilma
kasutatava API-ta: 1/2. Grok 4.8 ikka ilmumata.

| Mudel | Firma | Riik | Aasta | Parameetrid | Juurdepääs | Äpid |
|---|---|---|---|---|---|---|
| Kimi K3.2 Flash | Moonshot AI | Hiina | 2026 | avaldamata | äpid, API müük, kaalud lubatud | Kimi.ai, äpp, Work, Code |
| Sunflower-Qwen3.8-27B | Sunbird AI | Uganda | 2026 | 27B | kaalud gated | tõlge, vestlus, tööriistad |
| Sunflower-Qwen3.5-9B | Sunbird AI | Uganda | 2026 | 9B | kaalud + GGUF Apache 2.0 | tõlge väiksemal GPU-l, sülearvuti Q4 |

## Allikad

- https://news.sulat.com/2026/12/22/kimi-k3-2-flash/
- https://digialps.com/kimi-k3-2-flash-price-1m-context-weights-pending/
- https://minerka.com/stories/kimi-k3-2-flash/
- https://aicoder.com/news/news-20261222-moonshot-kimi-k3-2-flash
- https://chipdispatch.com/articles/moonshot-prices-kimi-k3-2-flash-below-k3-1-pro-with-closed-weights
- https://sunbird.ai/introducing-sunflower-v2-an-open-source-ai-suite-for-african-languages/
- https://huggingface.co/Sunbird/Sunflower-Qwen3.8-27B
- https://huggingface.co/Sunbird/Sunflower-Qwen3.5-9B
- https://huggingface.co/Sunbird/Sunflower-Qwen3.5-9B-GGUF
