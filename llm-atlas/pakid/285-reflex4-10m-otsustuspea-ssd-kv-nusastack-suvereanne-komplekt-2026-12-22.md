# Pakk 285 — Reflex4-10M otsustuspea ja SSD-KV, NusaStack suveräänne komplekt

Kuupäev: 2026-12-22 16:57 EET run. Järjekorra teema 13 (uued mudelid
uudistest). Rapid A–H ja süntees 1 valmis varem. Uudiste kontroll:
Grok 4.8 ikka ilmumata (Muski nädal 21.–27.12 käib, dokumentatsioonis
Grok 4.7). Kaks katmata asja: APUS Reflex4-10M (kaalud HF-il 21.12,
teade 22.12) ja NusaStack v2.4 (arXiv 2612.31735, kajastus 22.12).

## 1. APUS Reflex4-10M — otsustusmudel ja agent ühes kaalus

| Väli | Sisu |
|---|---|
| Nimi | APUS Reflex4-10M (teates Reflex 4) |
| Firma / riik | APUS AI (Qilin Hesheng), Peking, Hiina |
| Release | kaalud HF-il 21.12.2026, teade 22.12.2026 |
| Tüüp | multimodaalne agent + otsustusmudel ühes checkpointis |
| Arhitektuur | 35B-A3B Sparse MoE, Qwen4-35B-A3B baas, kirurgiline kihtide 28–39 kohandus |
| Parameetrid | 35B kokku, 3B aktiivne (arvutusena 8,6 protsenti), otsustuspea 64M (arvutusena 0,18 protsenti koguarvust) |
| Kontekst | 1M natiivne, 10M (10 485 760 tokenit) APUS-HASA + APUS-FlashKV kaudu, ainult tekst |
| Juurdepääs | Apache 2.0, kaalud ja runtime HF-il, umbes 115 GB |
| Äpid | kohalik agent: genereerimine, dokumendimälu, otsused teksti/pildiekraani/6 kaadri pealt |
| Huvitav omadus | 64M otsustuspea 6 pesaga latentse loopiga, CoT tokeneid ei genereeri |
| Päritolu | Qwen4-35B-A3B, 32 shard'i muutmata (kogukonna koopia kaardi järgi) |
| Staatus | elus, sõltumatu skoor puudub |
| Eesti keel | nimetamata |

**Fakt:** otsustuspea annab valikute tõenäosused ühe läbimisega,
sügavus 1/2/3 (vaikimisi 3). Kaart ütleb ise: lisapassid võivad õige
vastuse valeks muuta. See on aus piir, mida otsustusmudelite kaardid
tavaliselt ei näita (võrdle pakid 36, 174, 188).

**Fakt:** 10M ei ole natiivne aken. Üle 1M kirjutatakse BF16 KV-plokid
prefilli ajal NVMe kettale ja loetakse tagasi valikuliselt. Maksimumil
on KV umbes 200 GiB, arvutusena 20 KiB tokeni kohta
(200 × 2^30 / 10 485 760 = 20 480 baiti). Scratch ruumi soovitus
245 GiB on arvutusena 1,225x KV mahust. Iga päring algab värske
kontekstiga; lühike genereerimine ja otsused vaikimisi 8192, maks
65 536 tokenit. 10M kehtib ainult dokumendiküsimustele ja pikkadele
otsustele tekstina.

**Fakt:** pealkirja riistvara ja täisriistvara on eri asjad. Teade:
16 GB Mac kohalikuks järelduseks, 1M sees igapäevatöö. Kaardi
soovitus täisversioonile: Linux, üks NVIDIA GPU 96 GB+ VRAM
(RTX PRO 6000, kontrollitud H200 141 GB), 128 GB+ hosti RAM
(10M jaoks 256 GB+), umbes 115 GB ketast kaaludele ja 245 GiB NVMe
scratch. Arvutusena on 256 GB hosti RAM 16x pealkirja 16 GB.
Kvantiseeritud MLX/GGUF versioonid on kajastuse järgi umbes 70
protsenti väiksemad, aga nende aken on praegu 4096 tokenit ja pikem
eksperimentaalne. Seega 16 GB ja 10M ei kehti samal seadistusel.

**Fakt:** tootja mõõtmine, sõltumatut kordust ei ole. Pikk kontekst:
6 testi makro 69,9 baasi Qwen4-35B-A3B 69,5 vastu, vahe kaardi järgi
+0,43 punkti 631 lukustatud küsimusel; võidab 3/6 rida (AA-LCR 81,0
vs 77,0, MRCR v2 63,6 vs 62,1, LongBench-Pro 67,0 vs 66,0) ja kaotab
3/6 (RULER-13 82,7 vs 83,1, LongMemEval 81,1 vs 83,3, BEAM-1M 44,2 vs
45,4). Ükski rida ei mõõda 10M pikkusel, BEAM on 1M. Tootlikkus
sama harnessiga: AutomationBench 90,0 vs 80,0 (+10,0), ülejäänud
vahed -1,1 kuni +3,2 punkti, kolm viiki. GPQA-Diamond 87,4 baasi
86,9 vastu, Qwen3.8-27B 89,2 ees.

**Tõenäoline:** kasu on marsruut, mitte kvaliteet. Sama kaal annab
genereerimise, otsuse tõenäosused ja pika dokumendimälu kohalikul
masinal ilma API-ta. Hind on ketas ja aeg: 10M päringu kestus ja
ketta ooteaeg on avaldamata.

## 2. NusaStack v2.4 — ühe autori suveräänne komplekt

| Väli | Sisu |
|---|---|
| Nimi | NusaStack v2.4 + NusaBench 1.0 |
| Autor / riik | Ridlo Abelian, Indoneesia (üks autor arXivis) |
| Release | arXiv 2612.31735, kajastus 22.12.2026 05:00 UTC |
| Tüüp | komplekt: OCR, kõne, privaatsus, murded, RAG, spetsialistid, agent |
| Baasid | Qwen3 perekond (4B/8B LoRA ja GGUF näidete järgi) |
| Loendus | 15 mudelit komplektis, 31 mudelit väljalaskes, 18 benchmarki, 19 Space'i |
| Juurdepääs | avatud kaalud, Apache 2.0 näidetel, zero-PyTorch (GGUF/ONNX) |
| Huvitav omadus | UU PDP privaatsuskiht ja murderegister, SHA-256 pariteedi audit |
| Staatus | elus, sõltumatu skoor puudub, üks allikas |
| Eesti keel | puudub |

**Fakt:** loendus sõltub definitsioonist samas lauses: 15-model suite
ja release 31 models. Register ei tohi neid üheks arvuks liita;
komplekti liikmed, tuletised ja adapterid on eri kihid (nagu Chai
51K pakis 78 ja BuzzASR parv pakis 64).

**Fakt:** kõik skoorid on autori enda NusaBenchil: NusaDoc OCR
95,14 protsenti täpne kirje n=432 peal, NusaDialek-4B registri
täpsus 11,25 pealt 70,00 peale 8 piirkonnavariandil, TamengNusa
privaatsus F1 0,9756 ONNX / 0,9967 kohtunik, kuus 8B spetsialisti
63,06–75,83 protsenti. 4B servamudel LAMQ kvantiseerimisega 1,95 GB,
99,76 protsenti BF16 täpsusest 87,65 tok/s. Sõltumatut kordust ja
välisvõrdlust ei ole; baasjoone 3,01 protsenti OCR näitab rohkem
baasi sobimatust kui komplekti tugevust.

**Tõenäoline:** suveräänsus on siin andmekaitse ja murde kiht
imporditud Qwen baaside peal, nagu Bodhan pakis 281 ja BgGPT pakis
284. Erinevus: üks autor, mitte riik ega ülikool, ja tõend on
SHA-256 pariteet (fail on see, mis väidetakse), mitte kvaliteedi
sõltumatu mõõtmine.

## 3. Teooria ja registri väljad

**Teooria:** mõlemad müüvad kohalikku kontrolli vastassuunas.
Reflex4 koondab otsuse, mälu ja genereerimise ühte 115 GB kaalu,
mille täisvõime nõuab serveririistvara; NusaStack hajutab ühe keele
15–31 väikeseks mudeliks, mis jooksevad servas, aga tõend on ühe
autori enda mõõdupuu. Pealkirja number (10M / 16 GB, 15 / 31 mudelit)
kehtib ainult seadistuse ja loendusdefinitsiooniga.

Register vajab: konteksti liiki (natiivne / valikuline taastamine /
kettalt), riistvara iga režiimi kohta eraldi, otsustuspea sügavuse
ja paranduse suuna (õige valeks) mõõtmist, komplekti loenduse kihte
(liikmed / tuletised / adapterid / benchmarkid) ja tõendi liiki
(pariteet versus kvaliteet).

## Loendus

2 katmata asja, uusi keelemudeleid 1 komplekt + 1 checkpoint,
kaalud 2/2, API 0/2, sõltumatu skoor 0/2, eesti keel 0/2.
Järjekorda 943–945.

## Allikad

- https://huggingface.co/apus-ailab/APUS-Reflex4-10M
- https://huggingface.co/gump2049/APUS-Reflex4-10M-Open
- https://disconfirmai.com/en/reading/apus-open-source-decision-model-10m-token-1wo5
- https://gaoceng.com/en/article/6579/
- https://finance.sina.cn/2026-12-22/detail-inkezkpv4974431.d.html
- https://news.startupbot.ai/en/news/apus-reflex4-10m-text-retrieval/
- https://digestai.news/story/researchers-release-nusastack-v2-4-and-nusabench-1-0-open-indonesian-a
- https://huggingface.co/ridloabelian/nusaagent-qwen3-4b-lora
- https://huggingface.co/ridloabelian/nusaverif-qwen3-4b-judge-lora
