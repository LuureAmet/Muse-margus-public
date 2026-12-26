# Pakk 181 — Nex-IC-Flash ja Qwen3.8-Flash-Next: n-gram tabel on veerand mudelist

Kuupäev: 2026-12-19 11:42 EET. Teema: INDEX järjekord 624 (pakist 180).
Uudiste kontroll: 19.12 pealkirjad (Gemini Helium, GPT-Live-1.2, Muse
Glimmer 1.5, Anthropicu võimekuslagi, INTELLECT-4) on pakkides 161–180
kaetud. Uut katmata lipulaeva ei ilmunud. LFM2.5-24B-A2B FP8 üleslaadimine
19.12 on oktoobri mudeli tuletis, järjekorda teemana 627.

## Lühidalt

**Fakt:** Nex-IC-Flash (Nex AGI, Hiina, HF repo 15.12.2026 API kuupäevaga,
teised allikad 16.12) on kiibidisaini agentmudel Qwen3.8-Flash-Next
(Alibaba Qwen, Hiina, august 2026) peal. Tootja tabelis võidab Flash
baasi kõigil kuuel kiibireal, suurim võit analoogis +45,3 punkti.
**Fakt:** baasi checkpoint on 180B parameetrit kolmes osas: 125B MoE
selgroog (6B aktiivne), 51B n-gram embedding ja 4B MTP. N-gram tabel on
arvutusena 28,3 protsenti kogu checkpointist ja aktiivne osa ainult
3,3 protsenti koguarvust. **Teooria:** parameetrite arv on siin kolm
eri arvu ühes nimes — selgroog, tabel ja aktiivne — ja register peab
need eraldi väljadena hoidma, muidu võrdleb loendus tabelit mõtlemisega.

## Mudelite kaardid

| Väli | Qwen3.8-Flash-Next | Nex-IC-Flash |
|---|---|---|
| Firma / riik | Alibaba Qwen, Hiina | Nex AGI (Shanghai Innovation Institute algatus), Hiina |
| Release | 2026-08-24 HF repo / 2026-08-26 teade (allikad lahknevad) | 2026-12-15 HF API / 2026-12-16 teade |
| Tüüp | multimodaalne MoE, tekst+pilt+video sisse, tekst välja, thinking vaikimisi | multimodaalne kiibiagent, sama sisend-väljund |
| Arhitektuur | 48 kihti: 12 x (3 x Gated DeltaNet + 1 x Qwen Sparse Attention), igaühe järel MoE; Gated Residual 4 haru | sama baas, post-treening kiibiülesannetele |
| Parameetrid | 125B selgroog, 6B aktiivne, +51B n-gram, +4B MTP = 180B checkpointis | 180,0B HF loendusel |
| Eksperdid | 512, tokeni kohta 10 routed + 1 shared | sama |
| Kontekst | 262 144 natiivne, YaRN-iga 1 000 000 | serveerimisretseptis 262 144, 1M laiendust ei nimetata |
| Juurdepääs / litsents | kaalud HF + ModelScope, BF16 ja FP8, Qwen Community License 1.0 | kaalud HF safetensors, Qwen Community License 1.0 |
| Äpid / kasutus | Qwen3.8-Flash ametlik API-versioon sama arhitektuuri peal, 1M kontekst vaikimisi | vooluringi simulaatorid ja EDA tööriistad, SGLang 8 GPU sõlmel |
| Huvitav omadus | n-gram embedding parameetrite skaala ilma arvutuseta, tabel SSD-le/RAM-i maha laaditav | väiksem õde võidab suurt Nex-IC-d ühel real kuuest |
| Päritolu | Qwen4 arhitektuuri eksperimentaalne eelvaade tootja sõnul | Qwen3.8-Flash-Next fine-tune |
| Staatus | elus, eelvaade | elus |
| Silt | Fakt, skoorid tootja mõõtmisel | Fakt, skoorid tootja mõõtmisel |

Allikad: https://huggingface.co/Qwen/Qwen3.8-Flash-Next ja
https://huggingface.co/nex-agi/Nex-IC-Flash (mõlemad loetud 19.12.2026).

## 1. Kolm parameetriarvu ühe nime sees

**Fakt:** Qweni kaart annab kolm arvu eraldi: 125B selgroog, 6B
aktiivne, 51B n-gram embedding, 4B MTP. HF safetensors loendus on
180B (täpselt 179 999 981 459 tuletise kaardi järgi). Arvutusena:
n-gram tabel 51/180 = 28,3 protsenti checkpointist, aktiivne osa
6/125 = 4,8 protsenti selgroost ja 6/180 = 3,3 protsenti koguarvust.

**Fakt:** kaart ütleb n-gram embeddingi kohta 20 000 000 kirjet
(bigrammid/trigrammid kihis 2). Arvutusena 51B / 20M = 2560, täpselt
mudeli hidden dimension. Tuletiste kaardid kirjeldavad sama tabelit
320 001 536 reana laiusega 160 (korrutis 51,2B). **Tõenäoline:** sama
tabel on failis tükeldatud 16 osaks (2560/160), seega kirjete arv
sõltub loendusühikust nagu pakis 179 tabamuse loendus. Register vajab
tabeli puhul kolme välja: kirjed, rea laius, baitide maht.

**Fakt:** tootja põhjendus on otsene: embedding on parameetrite
skaala telg, mis vajab vähem arvutust ja on MoE-st kergemini maha
laaditav. Tuletiste ökosüsteem kinnitab praktikat: tabel jäetakse
SSD-le ja loetakse ainult tokeni vajalikud read, eksperdid RAM-i,
aktiivne osa GPU-le. BF16 checkpoint on arvutusena umbes 360 GB,
ainult n-gram tabel umbes 102 GB.

**Teooria:** see on vana n-gram mõtte tagasitulek mudeli sees (pakid
01 ja 26): lühikeste sõnajadade tabel kihis 2, mitte eraldi mudelina.
Erinevus 1990ndatest on koht — tabel toidab Transformeri alumist
kihti, otsus jääb MoE selgroole. Eesti keele risk on konkreetne:
käändevormide bigrammid on harvad ja tabel võib eesti vorme
inglisekeelsetest halvemini katta, mõõtmine teemana 625.

## 2. Flash võidab baasi, aga mitte igal pool ühtemoodi

Tootja tabel, kuus kiibirida, Nex-IC-Flash versus Qwen3.8-Flash-Next:

| Benchmark | Flash | Baas | Vahe (arvutus) |
|---|---:|---:|---:|
| Analog Design Bench | 81,3 | 36,0 | +45,3 (2,26x) |
| AnalogPortBench | 35,2 | 18,5 | +16,7 (1,90x) |
| PostEDA-Bench | 92,8 | 71,0 | +21,8 |
| PDAgent-Bench QA | 93,8 | 89,5 | +4,3 |
| CVDP Verified | 85,4 | 82,8 | +2,6 |
| HWE-Bench v1.1 | 90,2 | 89,5 | +0,7 |

**Fakt:** Flash võidab baasi 6/6 real. Võit koondub sinna, kus baas
oli nõrk: kolm suurimat vahet on ridadel, kus baas jäi alla 72.
Digitaalridadel, kus baas oli juba 83–90, on vahe 0,7–2,6 punkti.
**Teooria:** domeeni post-treening parandab auku, mitte tõsta lage —
sama muster mis pakis 180 Nex-IC analoogivõidul +27,8. Spetsialist
võidab oma augus.

**Fakt:** suure õe Nex-IC (DeepSeek-V4.1-Flash-1017 baas, MIT) vastu
võidab Flash ainult 1/6 real: PostEDA-Bench 92,8 versus 92,7, tabeli
kõrgeim skoor kõigi võrreldute seas, ka GPT-6.1 Sol 89,7 ees.
Analoogis jääb Flash suurele alla 81,3 versus 90,0 ja
AnalogPortBenchis 35,2 versus 53,7. **Fakt:** mõõtmistingimused on
kaardil lahti kirjutatud (Codex harness, 2–4 tunni piir, kontekst
200–256K, PDAgenti kohtunik gpt-6.1-sol), aga kõiki ridu mõõtis
tootja ise ja sõltumatut kordust ei ole.

## 3. Litsentsiahel ja serveerimine

**Fakt:** mõlemad kaardid kannavad Qwen Community License 1.0.
Suur õde Nex-IC DeepSeek baasil on MIT. Sama firma, sama nädal, kaks
litsentsi — baasi litsents otsustab tuletise oma (pakk 180, nüüd
kaardi tasemel kinnitatud mõlemal poolel). Teiseste allikate järgi
nõuab Qwen Community 1.0 eraldi kokkulepet MaaS ja AI-tööassistendi
äris ilma suurusläveta ning nime kuvamist üle 100M kasutaja või
20M USD kuukäibe; kaardi tekst ise litsentsi sisu ei ava.

**Fakt:** Flash serveerimisretsept on üks sõlm 8 GPU-ga, BF16,
kontekst 262 144. Baasi 1M YaRN laiendust retsept ei kasuta ja
kaardi hoiatus ütleb, et staatiline YaRN võib lühikest teksti
halvendada. **Teooria:** eelvaate arhitektuur jõuab tootmisse
kitsama aknaga kui lubadus — register peab hoidma natiivse,
laiendatud ja retseptis tegelikult kasutatud konteksti eraldi.

## 4. Baasi enda tabel ja eesti nurk

**Fakt:** Qweni keeletabelis on 12 rida; Flash-Next juhib neist
enamikku oma võrdluses (DeepSWE 1.1 58,7, SWE-bench Multilingual
81,0, GPQA Diamond 91,7), kaotab HLE real Claude-Opus-4.6-le
35,9 versus 40,0 ja NL2Repo real DeepSeekile 48,1 versus 54,2.
Märkused on ausad: SWE-bench Pro parandatud komplektil uuesti
mõõdetud, HLE kohtunik GPT-4o, DeepSWE kahest harnessist parim.

**Fakt:** eesti keelt kaardil ei nimetata (otsing kaardi tekstis
0 vastet), keelte nimekirja kaart ei anna. SWE-bench Multilingual
keelte koosseis kaardil puudub, eesti number mõõtmata, mitte
puuduv. Mõõtmine järjekorda teemana 625 koos n-gram tabeli
käändevormi katsega.

## Loendusmeetod

Arvud: checkpointi osad tootja kaardilt (125+51+4=180B), osakaalud
arvutusena nendest. Skooride vahed arvutusena tootja tabelist,
ridade loendus 6 kiibirida ja 12 keelerida kaardi tabelitest.
Kuupäevad: HF API repo kuupäev versus teate kuupäev eraldi, sest
mõlemal mudelil lahknevad need 1–2 päeva.

## Järjekorda lisatud

625. Qwen3.8-Flash-Next eesti mõõtmine: EstLLM 8 testi ja
käändevormi bigrammi katse, kas n-gram tabel katab eesti vorme
halvemini; tabeli maha laadimise kiiruse hind eesti tekstil
(pakist 181).
626. N-gram tabeli register: millistel detsembri mudelitel on
embedding-tabel selgroost eraldi (Qwen4 20B, DeepSeek Engram,
Flash-Next 51B), kirjed/rea laius/baidid loendusmeetodiga
(pakist 181).
627. LFM2.5-24B-A2B kaart algallikast: Liquid AI 24B/2,45B
konvolutsioon+MoE, 36T tokenit, lfm1.0 litsents 10M USD piiriga,
eesti keel 16 keele seas puudub (19.12.2026 uudised, pakist 181).
