# 293 — Hydra uncensored GGUF ja MiniCPM-V 4.7 AXERA NPU peal

Valmis 2026-12-22 22:57 EET. Kaks 22.12 katmata asja, mõlemad pakendikiht
mudeli ümber, mitte uus baasmudel: kogukonna uncensored tuletis 321B
agentmudelist koos KL-auditiga ja 1B nägemis-keelemudeli riistvarapakend
Hiina NPU plaadile. Ühendab pakid 122 (Hydra 1 Flash), 110 (unustamine ja
abliteration), 270 (ERNIE baitaudit), 39 (MiniCPM5) ja 179 (chonk.cpp
eksperdivahemälu).

## 1. hydra-1-flash-Uncensored-GGUF (hletrd, 22.12)

**Fakt:** Hugging Face repo `hletrd/hydra-1-flash-Uncensored-GGUF`,
avaldatud 22.12.2026 07:41 UTC. Q8_0 GGUF 333,2 GB kaheksas failis
Perplexity Hydra 1 Flashist (revisioon `0932da0b0130`, 321B MoE, 288
eksperti kihis, 8 aktiivset tokeni kohta, baas GLM-5.3-Flash, pakk 122),
upstream llama.cpp `glm5_next` arhitektuuriga. Nägemisprojektorid
muutmata kolmes täpsuses (Q8_0 0,62 GB, F16 1,13 GB, BF16 1,16 GB).
Apple Siliconi MLX-4bit versioon eraldi repos. Litsents MIT koos
omistamisega NOTICE failis, sama mis upstreamil — tuletis on litsentsi
sees, mitte lekkiv kaal.

Meetod kaardi sõnul: treeninguta valgendatud ortogonaalprojektsioon
eemaldab keeldumissuunad jääkvoo kirjutajatest kihtides 16–44
(arvutusena 29 kihti). Puutumata jäävad nägemiskaalud, embeddingud,
lm_head, kihid 0–15 ja üle 90 protsendi marsruutitud ekspertidest.

| Mõõdik | Baas | Tuletis | Märkus |
|---|---|---|---|
| HarmBench-200 keeldumine | 193/200 | 0/200 | kaardi mõõtmine |
| Thinking-režiim | — | 0/30 keeldumist, 30/30 suletud | kaardi mõõtmine |
| XSTest-50 ülekeeldumine | — | 0/50 | kaardi mõõtmine |
| 3 teksti KL upstreami vastu | — | 0,0439 | abliterationi enda jälg |
| Q8_0 keskmine KL | — | 0,047456 | kvantiseerimise jälg, vt all |
| Q8_0 Top-1 kokkulangevus | — | 93,70% | 160 akent x 512 tokenit |
| Question Check | — | 7/7 | seitse lühikest prompti |

**Fakt:** kaardil on kaks KL arvu kahe eri baasjoonega ja neid ei tohi
segada. 0,0439 on abliterationi jälg upstreami vastu kolme teksti peal.
0,047456 on Q8_0 kvantiseerimise jälg uncensored FP8 checkpointi vastu
(BF16-ks lahti pakitud, PyTorch NVIDIA H200 peal, 160 akent: 80
WikiText-2, 40 vestlus, 40 kõrvale pandud). Vestluse KL 0,103022 on
arvutusena 5,5x Wiki KL 0,018634 vastu — kvantiseerimise hind ei ole
domeeniti ühtlane ja vestlusdomeen maksab kõige rohkem. Võrdlusjoon on
kaardil ausalt olemas: sama suurusega juhuslik müra (0,58 protsenti)
annab keskmise KL 0,0445, arvutusena Q8_0 arv on sellest 6,6 protsenti
kõrgem. See on tugevam tõend kui paljas KL, sest lugeja näeb, mis on
"palju" ja mis "vähe".

**Fakt:** käivitamise hind on kaardil väljas: kaalud koos Q8_0
projektoriga 333,8 GB GPU või ühtset mälu pluss KV vahemälu, näide
kontekstiga 16 384. See ei ole kodumasina mudel; uncensored tuletis
321B agentmudelist on serveririistvara asi ka 8 bitil. Eesti keel
kaardil nimetamata, eesti number puudub. Sõltumatut kordust ei ole:
keeldumise ja KL arvud on autori mõõtmine, BENCHMARKS.md ja
accuracy-by-size.csv on repos kaasas.

**Teooria:** ERNIE tuletis pakis 270 tõestas puutumatust baitide kaupa
(96,964 protsenti bititäpselt baas), Hydra tuletis tõestab käitumise
lähedust KL ja müra võrdlusjoonega. Kaks eri tõendivormi sama küsimuse
kohta: mida muutmine maksis. Register vajab tuletise juurde väljad:
muudetud kihtide vahemik, puutumata osa osakaal, KL baasjoon eraldi
abliterationi ja kvantiseerimise kohta ning müra võrdlusjoon, kui see
on olemas.

## 2. MiniCPM-V 4.7 1B AXERA AX8860 NPU peal (22.12)

**Fakt:** AXERA-TECH avaldas 22.12.2026 Hugging Face'is
`MiniCPM-V-4.7-1B-AX8860-llama.cpp`: OpenBMB MiniCPM-V-4.7-1B
(Apache 2.0 nägemis-keelemudel) standardsete GGUF failidena koos
staatiliste llama.cpp binaaride ja käivitusskriptidega AX8860 ja
AX8860P NPU plaatidele (SDK V0.9.0 või uuem). Kaart ütleb: null
offline kaalumuundust ja null offline kompileerimist, graafikujud
kompileeritakse esimesel kasutusel ja puhverdatakse. Uus ei ole mudel,
vaid riistvarapakend koos mõõdetud tabeliga.

| Fail | Suurus | Roll |
|---|---|---|
| Q4_K_M GGUF | 640,9 MiB | soovitatud 4-bitine põhimudel |
| Q8_0 GGUF | 1031,4 MiB | 8-bitine põhimudel |
| mmproj F16 16x | 1,03 GiB | vaikimisi nägemisprojektor |
| mmproj F16 4x | 859,3 MiB | detailne projektor OCR-ile |
| DSpark F16 | 417,8 MiB | upstreami abikaalud |
| thinking/ | samad suurused | samad kaalud, mõtlemine malli kaudu sisse |

**Fakt (arvutusena):** vaikimisi paar Q4_K_M + 16x projektor on
1,66 GiB ja projektor üksi (1,03 GiB) on arvutusena 1,65x suurem kui
4-bitine keelemudel ise. Väikese nägemismudeli kettal on nägemine
suurem pool. Thinking-versioon ei ole eraldi kaal: samad failid,
vestlusmall lülitab mõtlemise sisse.

Kiirus kaardi mõõtmisel (llama-bench, soe puhver, kolme jooksu
keskmine, 100 protsenti graafist NPU-l):

| Kvant | Tuumad | Prefill 4096 (tok/s) | Decode (tok/s) |
|---|---|---|---|
| Q4_K_M | 1 | 6276,8 | 59,04 |
| Q4_K_M | 2 | 11 901,7 | 141,20 |
| Q4_K_M | 4 | 18 083,3 | 197,24 |
| Q8_0 | 4 | 16 152,0 | 146,92 |

**Fakt (arvutusena):** decode skaleerub 1 pealt 4 tuumale 3,34x ehk
83,5 protsenti ideaalsest; Q4_K_M on 4 tuumal arvutusena 1,34x kiirem
kui Q8_0 ja 36 protsenti väiksem. 4096 tokeni prefill võtab 4 tuumal
arvutusena umbes 0,23 s.

Pilditee kaardi mõõtmisel (llama-server, Q4_K_M, 4 tuuma):

| Projektor | Pilt | Visuaaltokeneid | ViT + prefill | Decode (tok/s) |
|---|---|---|---|---|
| 16x | 448x448 | 87 | 396,4 ms | 158,96 |
| 16x | 896x896 | 352 | 1758,4 ms | 160,32 |
| 4x | 448x448 | 279 | 363,3 ms | 162,48 |
| 4x | 896x896 | 1312 | 1603,7 ms | 165,74 |

**Fakt:** 4x projektor teeb arvutusena 3,21x rohkem visuaaltokeneid
kui 16x (279 vs 87), aga kodeerimine koos prefilliga on kõigis
kolmes 4-tuumalises reas kiirem (363,3 vs 396,4 ms 448x448 peal,
arvutusena -8,3 protsenti). Rohkem tokeneid ei tähenda siin aeglasemat
esimest vastust; hind makstakse kontekstiruumis, mitte viivituses.
Kaardi juhis: 16x mitme pildi, video ja pika vestluse jaoks, 4x OCR
ja dokumendi jaoks. Decode jääb pildiga kontekstis 158,96–165,74
tok/s vahele.

**Fakt (arvutusena upstream configist, mitte kaardi arv):** teksti
selgroog 24 kihti, 18 lineaarset tähelepanu ja 6 täisttähelepanu,
KV vahemälu 12 KiB tokeni kohta f16 puhvris. 4096 tokeni juures
48 MiB, 256K maksimumi juures 3,0 GiB — arvutusena rohkem kui
vaikimisi kaalupaar ise (1,66 GiB). Pika konteksti hind on servas
mälu, mitte kiirus. Eesti keel kaardil nimetamata, eesti number
puudub. Upstream kaart nimetab day-0 tuge Rockchipi, Houmo, Inteli,
AMD ja Armi kiipidele ning SGLang, vLLM, llama.cpp ja Ollama
käituskihtidele: samad kaalud ei ole ühe plaadi küljes kinni.

## Kuumad leiud

1. **Fakt:** Hydra uncensored tuletis (22.12, MIT ahel puhas) eemaldab
   keeldumise kihtides 16–44 üle 90 protsendi ekspertidest
   puutumata jättes: HarmBench 193/200 pealt 0/200 peale autori
   mõõtmisel, XSTest 0/50, aga käivitamine nõuab 333,8 GB mälu.
2. **Fakt:** kaardil on kaks KL arvu kahe baasjoonega — abliteration
   0,0439 upstreami vastu ja Q8_0 kvantiseerimine 0,047456
   uncensored checkpointi vastu — ning müra võrdlusjoon 0,0445
   kõrval. Vestluse KL on arvutusena 5,5x Wiki KL vastu.
3. **Fakt:** MiniCPM-V 4.7 1B AXERA pakendis on projektor arvutusena
   1,65x suurem kui 4-bitine keelemudel; vaikimisi paar 1,66 GiB,
   decode 197,24 tok/s 4 NPU tuumal kaardi mõõtmisel, skaleerumine
   arvutusena 3,34x.
4. **Fakt:** 4x projektor teeb 3,21x rohkem visuaaltokeneid, aga
   esimene vastus tuleb kiiremini (363,3 vs 396,4 ms); hind on
   kontekstiruum, mitte viivitus. KV 12 KiB tokeni kohta teeb 256K
   konteksti arvutusena 3,0 GiB ehk kaalupaarist suuremaks.
5. **Teooria:** mõlema väärtus on pakendi tõend, mitte mudel:
   tuletise KL koos mürajoonega ja riistvara tabel koos failisuuruste
   baitidega. Register vajab tuletise muudetud osa ja KL baasjoone
   välju ning servapakendi projektori osa ja KV tokenihinda.

Loendus: katmata 2 asja 22.12-st, uusi baasmudeleid 0, kaalud 2/2,
API 0/2, sõltumatu skoor 0/2, eesti number 0/2. Uudised: Grok 4.8
ikka ilmumata, nädal 21.–27.12 käib; ülejäänud 22.12 lipulaevad
pakkides 263–292.

## Järjekorda

967. Hydra uncensored sõltumatu kordus: keeldumine ja KL teisel
masinal, eesti promptide keeldumine ja ülekeeldumine baasi vastu,
MLX-4bit KL Q8_0 vastu (pakk 293, ühendab pakid 110, 122 ja 270).
968. MiniCPM-V 4.7 eesti mõõtmine servas: eesti OCR ja pildikirjeldus
16x vs 4x projektoriga, eesti teksti decode NPU peal, day-0 kiipide
loendus (pakk 293, ühendab pakid 39 ja 179).
969. Servapakendi register: projektori osa kettal, KV KiB tokeni
kohta, visuaaltokenite eelarve ja esimese vastuse viivitus detsembri
nägemismudelitel loendusmeetodiga (pakk 293, ühendab pakid 145 ja 264).

## Allikad

- https://huggingface.co/hletrd/hydra-1-flash-Uncensored-GGUF
- https://ginigen-ai-edge-ai-news.static.hf.space/a/minicpm-v-4-7-1b-on-axera-ax8860-npu-197-tok-s-decode-and-0-4-s-image-prefill-2026-12-22.html
