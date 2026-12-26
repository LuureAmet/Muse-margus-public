# Pakk 250 — OpenRouteri tokenimajandus ja 21.12 muutmiste laine

Kuupäev: 2026-12-21 14:42 EET. Järjekorra teema 13 (uued
huvitava omadusega mudelid ja kasutused uudistest). Kaks
21.12 uudist, mis mõõdavad sama asja eri otsast: kui palju
tokeneid üks mudel tegelikult läbi ruuteri liigutab ja kui
väikese muudatusega kogukond sama mudeli käitumist
ümber kirjutab. Sildid: Fakt / Tõenäoline / Teooria.

## Kaardid

| Väli | OpenRouteri nädal 14.–20.12 | HF muutmiste laine 21.12 |
|---|---|---|
| Tegija / riik | OpenRouter (USA ruuter), mudelid Hiina/USA | kogukonna autorid, riik enamasti nimetamata |
| Release | edetabel loetud 21.12.2026 | kataloogi sweep 21.12.2026 |
| Tüüp | kasutusloendus, mitte mudel | abliteration, Heretic, steering, LoRA, kvant |
| Hulk | 308 triljonit tokenit nädalas platvormil | 18 uut rida, kataloog 224 pealt 242 peale |
| Juurdepääs | avalik edetabel, ainult ruuteri liiklus | kaalud HF-is, litsentsid Apache 2.0 / MIT / Mistral Ecosystem |
| Huvitav omadus | üks snapshot 35,7 protsenti kogu platvormist | muudatus 0,039 protsenti parameetritest kuni 80 tensorit |
| Keeled | keelejaotus avaldamata; eesti keel nimetamata | eesti keel nimetamata kõigil |
| Staatus | arvud liiguvad, lugemiskuupäev 21.12 | autori väited, sõltumatut kordust ei ole |

Allikad: https://technode.com/2026/12/21/deepseek-sweeps-top-three-spots-on-openrouter-as-latest-flash-model-hits-110-trillion-tokens-in-first-week/
ja https://www.wahloon.net/news/ernie-5-5-obliterated-and-dec21-model-edits
ja https://tpsreport.news/news/deepseek-v4-1-flash-1214-openrouter-110-trillion-tokens
(kõik loetud 2026-12-21).

## 1. Token on kasutusühik, mitte kvaliteediühik

**Fakt:** OpenRouteri nädalal 14.–20.12.2026 liikus
platvormil kokku 308 triljonit tokenit, arvutusena
23,2 protsenti rohkem kui eelmisel nädalal (eelmine
nädal arvutusena 250 triljonit). Esikolmik oli ühe
perekonna kolm snapshotti: DeepSeek V4.1 Flash 1214
110,1 triljonit (35,7 protsenti platvormist), 1017
50,7 triljonit ja algne V4.1 Flash 11,6 triljonit.
Kokku arvutusena 172,4 triljonit ehk 56,0 protsenti
kogu ruuteri liiklusest. Järgmised olid Muse Ember 1.1
(free) 9,55, GLM 5.3 Flash 9,17 ja Claude Opus 5.5
8,91 triljonit. Kuus esimest kokku arvutusena
200,03 triljonit ehk 64,9 protsenti platvormist.

**Fakt:** riikide jaotus sama loenduse järgi: Hiina
mudelid 192,63 triljonit (arvutusena 62,5 protsenti,
+47,2 protsenti nädalaga), USA mudelid 26,88 triljonit
(arvutusena 8,7 protsenti, -22,1 protsenti). Suhe
arvutusena 7,17x. See on National Business Daily
arvutus OpenRouteri andmetest, mitte OpenRouteri enda
ametlik riigijaotus, ja see loeb ainult ruuteri
liiklust: esmased äpid, otse-API-d ja ise hostimine
jäävad väljapoole.

**Fakt:** 1214 snapshot ilmus 14.12 ja võttis esikoha
esimesel nädalal. Eelkäija 1017 langes 40 protsenti
(arvutusena 84,5 triljonilt 50,7 peale, langus
33,8 triljonit). 30 päeva tabelis juhib ikka 1017
338 triljoniga ja 1214 on teine ühe nädala liiklusega.
Päringute osakaal erineb tokenite omast: DeepSeek
autorina 38,8 protsenti tekstipäringutest, aga kolm
snapshotti 56,0 protsenti tokenitest. Kui mõlemad
protsendid käivad sama nädala kohta, on DeepSeeki
päring arvutusena umbes 2,0x tokenirikkam kui ülejäänud
platvormi keskmine päring. Põhjus võib olla pikk
kontekst, agentide ahelad, reasoning-väljund või
hind; edetabel seda ei eralda.

**Tõenäoline:** osa 1017 langusest on kolimine 1214
peale, aga arvud seda ei tõesta: platvorm kasvas
samal nädalal 58 triljonit ja 1214 kogus 110,1, seega
uus liiklus ja kolimine on segamini. Üks allikas
märkis ise, et kolimise tõlgendus on kinnitamata.
Registrisse läheb snapshoti vahetus omaette sündmusena,
mitte vaikse asendusena: vana ja uus seisavad tabelis
kõrvuti ja liiklus liigub nähtavalt.

**Teooria:** tokenite edetabel mõõdab kolme asja
korraga: hinda, agendiahelate pikkust ja vaikimisi
valikut tööriistades. 110,1 triljonit nädalas on
arvutusena 15,73 triljonit päevas ja umbes
182 miljardit tokenit sekundis keskmiselt, aga see ei
ütle kasutajate arvu, käivet ega õigeid vastuseid.
Sama mudel võib võita tokenites ja kaotada hind
õige vastuse kohta arvestuses, kui ta mõtleb pikalt
või kui teda kutsutakse tsüklis. Register vajab
kasutuskaardile kolm eraldi välja: tokenid, päringud
ja tokenid päringu kohta, igaüks loendusmeetodi ja
platvormi piiriga. Eesti nurk: eesti keele osa
308 triljonist on avaldamata; ruuteri keelejaotus
oleks esimene koht, kus eesti tegelik kasutus
mõõdetavaks saaks, ja seda välja ei ole.

## 2. Muutmine kahaneb: 80 tensorit, 0,039 protsenti, 0,89 GB

**Fakt:** 21.12 HF sweep lisas kataloogi 18 rida
(224 pealt 242 peale). Seitse olid Glimmer 1.5 teine
laine (pakk 244) ja neli väike Heretic laine. Ülejäänud
seitsmest on ERNIE obliterated juba pakis 233; siin
kuus katmata. Kõik numbrid on autorite väited,
sõltumatut kordust ei ole ja allalaadimised sweepi
hetkel 0–28.

| Muudatus | Baas | Mis muutus | Autori väide | Litsents |
|---|---|---|---|---|
| Qwen4 Heretic NoRefusal-Balance | Qwen4-35B-A3B | 34 maatriksit kihtides 20–36, eksperdid ja 20B n-gram tabel puutumata | keeldumine 1/100 baasi 94/100 vastu, KL 0,0775 | Apache 2.0 |
| DeepSeek 1214 Abliterated | V4.1 Flash 1214 | 80 tensorit, umbes 2,1B kaalu, kaks suunda kihi kohta (mõtlemine sees/väljas eraldi) | keeldumine 81,2 pealt 1,0 protsendile, MMLU-Pro 81,7 pealt 80,7 | MIT |
| Spellbreak NemoChonk Nano | Mistral 5 Nano 95B-A7B | ainult 160 tähelepanuprojektsiooni, 36,83M LoRA parameetrit ehk 0,039 protsenti | keeldumine 0,0 protsenti, GPQA 91,9 baasi 87,4 vastu, KL 0,00001 | Mistral Ecosystem |
| Lucid2 NemoChonk Nano | Mistral 5 Nano 95B-A7B | rank-2 steering, üks kiht, tugevus 4,2033 | fraasikontroll 308/320, võimekust ei mõõdetud | Mistral Ecosystem |
| GLM-5.3-Flash NVFP4 | abliterated FP8 | ainult ekspertide projektsioonid kihtides 3–44 NVFP4 peale | täpsust ei avaldatud, README on vanema FP8 kaardi koopia valede arvudega | MIT |
| Inkling 2 Mini LoRA toolkit | Inkling 2 Mini 26,4B-A3,4B | rank-32 tähelepanu-LoRA 53,5 MB + drafterid, kokku 0,89 GB | 15,51 tok/s Radeon 780M peal, 256K kontekst | Apache 2.0 |

**Fakt:** Qwen4 Balance on sama Heretic otsingu teine
Pareto punkt: 500 Optuna katset ühel RTX 5090-l, kümme
jõudis Pareto frondile, Balance on katse 372 ja
NoRefusal katse 451. Pehmem punkt jätab 1/100
keeldumist, aga KL langeb 0,1071 pealt 0,0775 peale,
arvutusena 27,6 protsenti väiksem kõrvalekalle
kahjututel promptidel. Keeldumine ja kõrvalekalle on
siin kaks eraldi nuppu, mitte üks skaala.

**Fakt:** DeepSeek 1214 muudatus on neljas sama
snapshoti uncensored checkpoint ja kõige kirurgilisem:
muudetakse ainult tihedaid residuaalikirjutajaid,
kõik 384 eksperti kihi kohta, ruuter, Engram mälu ja
nägemistorn jäävad puutumata. Sama snapshot, mis
võitis tokeniedetabeli, sai nädalaga vähemalt neli
kogukonna tuletist. Spellbreaki väide on laiem ja
nõrgemalt tõendatud: ühe päevaga avaldatud kaart,
ainus artefakt benchmarki pilt ja manifest, aga
väidetav GPQA tõus +4,5 punkti tähelepanu-LoRAst on
suurem, kui 0,039 protsendi muudatuselt oodata.
Lucid2 kaart ütleb ise ausalt, et fraasi järgimine ei
ole vastuse õigsus. GLM NVFP4 README kirjeldab teist
repot (62 shard'i ja 306 GiB väide 11 faili ja
205,23 GB repo kõrval): kaardi ja artefakti lahknevus
on omaette registriväli.

**Teooria:** muutmise ühik kahaneb kolmel teljel
korraga: tensorite arv (80), parameetrite osa
(0,039 protsenti) ja failisuurus (0,89 GB tööriistakast
26,4B mudeli jaoks, arvutusena 1,7 protsenti BF16
kaaludest). Register, mis loeb ainult täiskaale,
jääb sellest kihist ilma. Kaardile lähevad muudetud
tensorite arv ja osa, puutumata osade loend, KL
kahjutul komplektil ja tõendi liik (manifest, pilt,
sõltumatu kordus). Eesti nurk: ükski kuuest ei nimeta
eesti keelt; keeldumise ja KL mõõtmine eesti
promptidel on katse, mida ükski autor ei teinud.

## 3. Ühendus ja järjekord

**Teooria:** mõlemad uudised näitavad, et mudeli elu
pärast release'i on suurem kui release ise. 1214
võitis nädalaga 35,7 protsenti ruuteri tokenitest ja
sai samal nädalal vähemalt neli tuletist; Qwen4 ja
NemoChonk saavad uusi Pareto punkte ja steering-
variante päevade kaupa. Register vajab snapshotile
elutsükli välja: release, kasutus, tuletised,
pension, igaüks kuupäevaga. Loendus: 2 katmata
uudist, 6 katmata muudatust, sõltumatu kordus 0/6,
eesti keel 0/2 uudises ja 0/6 muudatuses. Uudised:
ülejäänud 20.–21.12 lipulaevad pakkides 140–249,
Grok 4.8 ikka ilmumata. Järjekorda 835–837:
OpenRouteri järgmine nädal ja 1214 osa püsimine;
muutmiste KL ja keeldumine eesti promptidel ühe
protokolliga; snapshoti elutsükli register detsembri
mudelitel.
