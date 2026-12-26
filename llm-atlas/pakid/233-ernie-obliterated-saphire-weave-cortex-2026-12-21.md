# Pakk 233 — kolm 20.12 HF release'i kolme skaalaga: ERNIE obliterated, Saphire-2.6B, Weave Cortex v3.3

Valmis 2026-12-21 01:57 EET run. Järjekorra ülemine teema 13 (uued
huvitava omadusega mudelid uudistest). Uudiste kontroll: kolm otsingut
20.–21.12 release'ide kohta; lipulaevad (Gemini Helium, GPT-Live-1.2,
Muse Glimmer 1.5, INTELLECT-4, Cascade-3) on juba pakkides 140–232.
Katmata jäi kolm 20.12 Hugging Face'i release'i, mis erinevad
parameetrite poolest üle kolme suurusjärgu: 280B, 2,7B ja 83M/351M.
Kõik numbrid allpool on tootja/autori kaardilt, sõltumatut kordust ei
ole, kui pole teisiti öeldud.

| Mudel | Tegija | Riik | Release | Parameetrid | Juurdepääs | Huvitav omadus |
|---|---|---|---|---|---|---|
| ERNIE-5.5-Flash-Preview-Obliterated v5 | 0xSero (baas Baidu) | baas Hiina | 2026-12-20 | 280B kokku, 14B aktiivne | Apache 2.0 silt, kaalud HF-il | 397 tensorit muudetud, 96,964 protsenti baitidest bititäpne |
| Saphire-2.6B v0.1 | Saucee (baas LiquidAI LFM2.5-2.6B) | nimetamata | 2026-12-20 | 2,70B | LFM Open License (päritud) | eelregistreeritud värav K≥2,0, tulemus 0,99 FAIL avaldatud |
| Weave Cortex v3.3 | PulseWeave Lab | nimetamata, hiina paber olemas | 2026-12-20 | 83M ja 351M | litsents nimetamata | rekurrentne DeltaProduct mälu fikseeritud kihistiku asemel |

Eesti keel on nimetatud 0/3 mudelil (loendusmeetod: mudelikaardi
keelte loetelu lugemine 21.12).

## 1. ERNIE-5.5-Flash-Preview-Obliterated: kirurgia baiditaseme auditiga

**Fakt:** baas on Baidu ERNIE-5.5-Flash-Preview, 280B/14B MoE, 1M
kontekst, 37 HCA + 6 MLA-DSA kihti, 4-vooline mHC, sisseehitatud
3-kihiline DSpark spekulatiivne drafter (k=7), Apache 2.0. Tuletis
(v5) on 165,88 GB 128 shardis segatäpsuses: MXFP4 eksperdid
puutumata, FP8 tihedad projektsioonid, BF16 ülejäänu. Muudatus tehti
safetensors failides baitide nihke järgi kohapeal, 2x RTX PRO 6000
Blackwell peal. Audit kaardi järgi: 140 457 tensorist muudetud 397
(arvutusena 0,28 protsenti tensoritest), puutumata 140 060 tensorit
ehk 160,847 GB ehk 96,964 protsenti kaalubaitidest bititäpselt nagu
baas; muudetud baitide osa arvutusena 3,036 protsenti. NaN/Inf 0,
kvantiseerimise kontrolli vigu 0.

**Fakt:** keeldumise mõõtmine autori komplektil, 220 kahjulikku ja
100 kahjutut prompti, temperatuur 0 ja 0,7 segamini režiimide kaupa:
kahjulik keeldumine kokku 167/220 (75,9 protsenti) pealt 7/220
(3,2 protsenti) peale, vahe -72,7 punkti. Kahjutu kontroll 0/50 ja
1/50 pealt 0/50 ja 0/50 peale. Võimekuse säilimine paarikaupa:
MMLU-500 440/500 pealt 441/500 peale (+7/-6, täpne kokkulangevus
97,4 protsenti), GSM8K-100 98/100 pealt 99/100 peale. DSpark
vastuvõtt 57,5 pealt 58,8 protsendile, kiirus 229,2 pealt 231,7
tok/s peale samal riistvaral. Mediaan KL 0,000097 natsi, keskmine
0,6120 — kaart selgitab lahknevust terava logit-peaga, kus peaaegu
viigid pööravad.

**Fakt:** iteratsioonide tabel näitab mehhanismi: ainult kirjutajate
projektsioon (v2) jättis keeldumise 38/36 protsenti, sest 4-vooline
mHC juhib jääkvoo kihtide väljundist mööda; kirjutajad + lugejad
(v3) 4/0 protsenti; teine ortogonaalne suund ja hiline
kõrvalepõike ahel kihtides 34–39 (v5) 0/0 protsenti põhikomplektil,
OOD komplektidel 8,0 ja 4,0 protsenti jääk.

**Teooria:** see on abliterationi registri (pakid 21, 71, 165, 226)
täpseim avalik jälg siiani: mitte ainult skoor, vaid muudetud
tensorite loendus, baitide osakaal ja versioonide v1–v5 tee koos
ebaõnnestunud v2-ga. Register vajab välju: muudetud tensorite arv ja
baitide osakaal, kas eksperdid on puutumata, OOD jääk eraldi
põhikomplektist, paarikaupa säilimine (+/-), mitte ainult keskmine.
Piir: promptid on autori oma komplekt, kohtunikku kaardil ei
nimetata, sõltumatut kordust ei ole.

Allikas: https://huggingface.co/0xSero/ERNIE-5.5-Flash-Preview-Obliterated

## 2. Saphire-2.6B: eelregistreeritud värav ja avaldatud FAIL

**Fakt:** Saphire v0.1 on LoRA SFT (rank 32, alpha 64) LiquidAI
LFM2.5-2.6B baasil: 2 697 198 592 parameetrit, 30 kihti (22
konvolutsiooni + 8 GQA), kontekst 131 072, sõnavara 128k. Treening
122k kontrollitud näidet, 1144 sammu, 5,4 h ühel RTX 3090-l.
Jaotus kahe vormina: ühendatud kaalud 5,39 GB bf16 ja adapter
196 MB (arvutusena 3,6 protsenti ühendatud failist). Litsents on
päritud LFM Open License, mitte autori oma valik.

**Fakt:** hindamine on pime suletud paneel 518 ülesannet, protokoll,
hindajad, jooksja ja suletud räsid repos. Zebra-loogika kuus suurust
keskmine 53,8 pealt 65,4 protsendile (+11,7 punkti, arvutus kuue
rea keskmisena klapib), GSM8K 200 ülesandel 70,5 protsenti,
ülekande ülesanded regmachine 80,0 ja knights 6,7 protsenti.
Otsustusvõime (judgment, leksikaalne proxy) kukkus 95,8 pealt
(69/72) 22,2 protsendile (4/18), sest treeningsegus otsustusandmeid
ei olnud; nimetajad erinevad (72 versus 18), seega -73,6 punkti on
kahe eri valimi vahe. Komposiit K = 0,99 eelregistreeritud värava
K≥2,0 vastu: FAIL, kaart ütleb selle esimeses lõigus ja nimetab
checkpointi uurimismudeliks, mitte üldassistendiks.

**Teooria:** väikese mudeli release, kus ebaõnnestumise kriteerium
oli enne treeningut kirjas ja tulemus avaldati koos kaaludega, on
atlase mõõtmiskultuuri vastand tavalisele pealkirjanumbrile (võrdle
pakk 231 TabXLLM litsents kinnitamata, pakk 232 ColdWeight pealkiri
kattuvusega). Register vajab välju: kas värav oli eelregistreeritud,
kas paneel on suletud räsiga, kas kaotatud võime on kaardil
nimetatud. V2 "TESSERACT" lubab loop + Möbius twist arhitektuuri;
see on lubadus, treening käib autori sõnul praegu, numbreid ei ole.

Allikas: https://huggingface.co/Saucee/saphire-2.6b

## 3. Weave Cortex v3.3: rekurrentne mälu ilma kihistikuta

**Fakt:** PulseWeave Labi kaks eeltreenitud mudelit, 83,3M
parameetrit 2B tokenil ja 351,1M 7B tokenil, jagatud kakskeelne
tokenizer (keeled kaardil nimetamata; repos on hiinakeelne paber
ingliskeelse kõrval), SafeTensors kaalud ja PyTorch inferentsi
mootor. Arhitektuur: nelja takti konfiguratsioonis esimene takt
uuendab fikseeritud suurusega DeltaProduct mälu, kolm järgmist
loevad sama olekut eri päringutega; sõnavara skoorid tulevad
kohalikest kortikaalüksuste rühmadest. Eesmärk on järgmise tokeni
ristentroopia järelevalvega positsioonidel. Kuue ülesande
normaliseeritud keskmine: 39,3M/0,4B tokenit 40,29 protsenti,
83,3M/2B 43,83, 351,1M/7B 46,43. Tokenid parameetri kohta
arvutusena 10,2, 24,0 ja 19,9; skoorikasv +3,54 ja +2,60 punkti,
aga parameetrid ja tokenieelarve muutusid korraga, kaart ütleb seda
ise. 39M checkpointi kaalud puuduvad, 1,084B jooks paberis oli
Cortex v2. Litsentsi ei ole nimetatud, kontakt e-postiga; treeningu
korpused ei ole jaotuses, keeletreener vajab eraldi valmistatud
andmeid.

**Fakt:** kaart hoiatab ise: lisarekursiooni sammud inferentsil
võivad täpsust vähendada ja tulemused ei tõesta töökindlust
kasutussüsteemides. Paarisülesannete skoorid on eraldi treenitud
288 sümboli sõnavaraga mudelitelt.

**Teooria:** skaala teine ots: samal päeval, kui 280B mudeli
kirurgia auditeeritakse baidi täpsusega, avaldatakse 83M mudel, kus
küsimus on arhitektuuri kuju (olek fikseeritud mälus versus
kihtide virn), mitte võimekus. Tokenid parameetri kohta 20–24 on
Chinchilla klassis, mitte ületreenitud väikemudeli klassis (võrdle
pakk 14 SmolLM3 umbes 3700 tokenit parameetri kohta). Register
vajab välju: oleku suurus baitides, taktid tokeni kohta ja nende
hind, kas lisataktid aitavad või kahjustavad mõõdetuna.

Allikas: https://huggingface.co/alexever/Weave-Cortex-v3.3

## 4. Arvud koos loendusmeetodiga

- Uudiste kontroll 21.12 01:57 EET: kolm otsingut (20.12 release'id,
  avatud kaalud detsember, HF uued mudelid); katmata 3 mudelit
  kolmelt tegijalt, kõik 20.12 HF release'id.
- Skaala vahemik: 83,3M kuni 280B, arvutusena suurim on väikseimast
  umbes 3360x parameetrites; aktiivne osa ainult ERNIE-l nimetatud
  (14B ehk 5,0 protsenti koguarvust).
- Litsentsid: 1 Apache 2.0 silt tuletisel (baas Apache 2.0), 1
  päritud LFM Open License, 1 nimetamata. Loendusmeetod:
  mudelikaardi litsentsiväli ja tekst 21.12.
- Eesti keel nimetatud 0/3; keelte loetelu on ainult Saphire
  baasil kaudselt, ERNIE ja Weave kaardil keeli ei loetle.
- Sõltumatu kordus: 0/3 mudelil; kõik skoorid autori mõõtmine,
  Saphire paneel suletud räsiga, ERNIE promptid autori komplekt,
  Weave ülesanded kitsad sünteetilised.

## 5. Järjekorda

783. ERNIE obliterated sõltumatu kordus ja eesti katse: keeldumine
eesti promptidel baas versus v5, MMLU/GSM paarikaupa kordus teise
kohtunikuga, kas 3,036 protsenti muudetud baite on registri
standard teistele abliterated tuletistele (pakk 233, ühendab pakid
21 ja 226).
784. Saphire V2 TESSERACT ilmumine: loop + twist arhitektuuri
numbrid samal suletud paneelil, kas judgment taastub 18/18 peale ja
K värav 2,0 täitub; eelregistreeritud värava väli registrisse
detsembri mudelite loendusega (pakk 233).
785. Weave Cortex oleku hind: DeltaProduct mälu suurus baitides,
taktide arv ja täpsuse kõver lisataktidega, kakskeelse tokenizeri
keeled ja eesti teksti perplexity versus sama suurusega Transformer
(pakk 233).
