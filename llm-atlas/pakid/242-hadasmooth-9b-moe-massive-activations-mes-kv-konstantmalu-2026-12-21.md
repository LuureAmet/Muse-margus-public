# Pakk 242 — HadaSmooth 9B MoE ja MES-KV: kaks viisi, kuidas mälu kuju maksab

Kuupäev: 2026-12-21 08:42 EET. Järjekorra teema 13 (uued huvitava
omadusega mudelid uudistest). Kaks 21.12 release'i, mida pakid
140–241 ei kata. Mõlemad ei müü uut võimekust, vaid muudavad seda,
kuidas mudeli olek mälus välja näeb: üks treenib aktivatsioonide
tipu maha, teine asendab kasvava KV-vahemälu konstantse olekuga.
Sildid: Fakt / Tõenäoline / Teooria.

## Kaardid

| Väli | HadaSmooth 9B MoE (3 haru) | Qwen4-35B-A3B-MES-KV |
|---|---|---|
| Tegija / riik | Peng Xu, Jiacheng Sun (BellXP), riik kaardil US | mikan-919, riik nimetamata |
| Release | 2026-12-21 06:21 UTC (HF kaart) | 2026-12-21 06:03 UTC (HF kaart) |
| Tüüp | eeltreeningu kontrollkatse, 3 paaris-checkpointi | retrofit: sidecar-fail olemasolevale mudelile |
| Baas | nullist, DeepSeek-V3 tokenizer, Dolma3/Olmo segud | Qwen/Qwen4-35B-A3B (Apache-2.0), kõik muu külmutatud |
| Parameetrid | 8,02B kokku / 1,24B aktiivne (arvutusena 15,5 protsenti) | baas 35B klass; sidecar 10,80 MiB, 140 tensorit |
| Kontekst | 4096 tokenit | väide 1M+ ühel 16 GB GPU-l |
| Juurdepääs / litsents | kaalud HF-is, MIT, kood GitHubis | sidecar + patcher HF-is, Apache-2.0 |
| Äpid / kasutus | uurimisartefakt: kvantiseerimise PTQ võrdlus | qwenling runtime ja HF transformers patcher |
| Huvitav omadus | sama seeme, andmed ja ajakava kolmel harul; üks muutuja korraga | O(1) olek: 0 baiti tokeni kohta kasvamist |
| Eesti keel | nimetamata (silt en) | nimetamata (sildid en/ja/zh) |
| Staatus | elus, värske, sõltumatu kordus puudub | elus, värske, sõltumatu kordus puudub |

Allikad: https://huggingface.co/BellXP/HadaSmooth ja
https://huggingface.co/mikan-919/Qwen4-35B-A3B-MES-KV (mõlemad
loetud 2026-12-21; HadaSmoothi paper arXiv:2612.31016, MES-KV
raportid Zenodo DOI 10.5281/zenodo.25472883 ja 10.5281/zenodo.25060605).

## 1. HadaSmooth: tipp on treeningu, mitte arhitektuuri süü

**Fakt:** kolm haru on treenitud täpselt samast initsialiseerimisest
(seeme 1234), samast andmevoost ja õppimiskiiruse ajakavast 16 000
sammu ehk umbes 134,2B tokenit. Arvutusena 16,7 tokenit parameetri
kohta — Chinchilla klass, mitte ületreenitud. Tüvi kasutab Muonit,
pea, embeddingud, normid ja ruuterid AdamW-d. See on atlases haruldane
kuju: release ei ole mudel, vaid kontrollkatse kolme checkpointina.

**Fakt:** baasharu residuaalvoos kasvab viimases kihis ühe kanali
(ch 903) tipp, mis kannab 28,4 protsenti kanali osakaalust ja
maksimumi 84,8. HadaSmooth paneb LM-pea ette fikseeritud Hadamardi
pöörde (H1280 = H20 x H64): tipp langeb 54 korda (osakaal 0,53
protsenti), maksimum 8,5 korda (9,97). Kolmas haru külmutab lisaks
viimase normi gamma üheks: osakaal 0,14 protsenti, langus 207 korda.
Kõik arvud autorite mõõtmised kaardil.

**Fakt:** hind on peaaegu null ja kohati negatiivne. Valideerimiskadu
2,0682 baasil versus 2,0700 ja 2,0703 — kaart ütleb ise, et
usaldusvahemik katab nulli. BF16 kolme testi keskmine (LAMBADA,
ARC-Challenge, HellaSwag) 58,92 baasil, 59,61 HadaSmoothil
(+0,69 punkti, 3/3 võitu), 59,34 külmutatud gammaga. Treeningsammu
lisakulu +0,10 protsenti. Pööre volditakse offline peakaalu sisse,
seega jooksuaegne lisakulu on kaardi väitel 0,0 protsenti.

**Fakt:** kasu tuleb kvantiseerimisel. Natiivne INT8 residuaal:
baas 41,11 protsenti kolme testi keskmisena ja kadu +0,6114,
HadaSmooth 55,48 ja +0,0383, külmutatud gamma 56,77 ja +0,0227 —
kaardi arvutusena 16 ja 27 korda väiksem kadu. W8A4 puhul LAMBADA
perplexity 421,44 baasil versus 10,02 ja 7,97. Staatiline W8A8:
55,12 versus 58,00 ja 57,12. Autorite tabel, sõltumatut kordust ei
ole, teste on kolm ja seeme üks.

**Teooria:** massive activation ei ole paratamatu arhitektuuri hind,
vaid pea ja tüve baasi joondumise tagasiside — "incoherent feedback"
paperi pealkirjas. Kui tipp tekib treeningu valikust, saab selle
treeningu valikuga ka ära hoida, ja kvantiseerimise sõbralikkus on
siis eeltreeningu otsus, mitte järelravi (võrdle pakk 43: eesti
kvantiseerimise kahju mõõdetakse tagantjärele, ja pakk 88/179
serveerimise poolel). Register vajab välja "aktivatsiooni tipu
osakaal ja millise sekkumisega treenitud", sest sama arhitektuur
annab 28,4 ja 0,14 protsenti sõltuvalt kahest lülitist.

**Tõenäoline:** üks seeme ja kolm testi ei kanna üldistust teistele
skaaladele. 134B tokenit 8B peal on varajane treening; kas tipp
tagasi kasvab pikemal treeningul või suurema laiuse juures, kaart
ei näita. Järjekorda kordus teise seemne ja eesti perplexity harude
peal — DeepSeek-V3 tokenizeri eesti hind on mõõtmata, aga harude
vahe on tokenizerist sõltumatu.

## 2. MES-KV: 10,80 MiB sidecar teeb oleku konstantseks

**Fakt:** MES-KV asendab kõik 10 Qwen Sparse Attention kihti
Qwen4-35B-A3B-s konstantmäluga mehhanismiga ja jätab 30 Gated
DeltaNet kihti, kõik MoE plokid ja 20,48B PLE n-gram tabeli
külmutatuks. Sidecar on 10,80 MiB ja töötab kaardi väitel muutmata
kahel pinnal: qwenling runtime'is ja HF transformersi patcheriga.
Litsents Apache-2.0, destilleerimisandmed kaardi väitel ainult
permissiivsetest korpustest.

**Fakt:** oleku aritmeetika kaardilt: DeltaNet olek fikseeritud
63,1 MiB, MES-KV kihid 396,6 MiB (4096 pesa) või 180,6 MiB
(1024 pesa). Arvutusena koguseis 459,7 või 243,7 MiB sõltumata
konteksti pikkusest. Baasi KV-vahemälu BF16-s: 1,28 GiB 64K peal,
5,00 GiB 256K peal, 20,00 GiB 1M peal. Sääst kaardi arvutusena
69,7 protsenti 64K peal kuni 98,1–99,1 protsenti 1M peal.

**Fakt:** kvaliteedinumbrid on lühikesed. Held-out perplexity 2K
peal identne baasiga (17,2889, 16-kohaline bit-täpne), 8K ja 16K
peal veidi parem kui õpetaja (6,3149 vs 6,3243; 11,1566 vs 11,2240).
Lühikesed ülesanded alla 2304 tokeni bit-täpselt samad (GSM8K 95,0,
IFEval 76,0, Tool+Schema 90,0 protsenti). Passkey 9/9 ainult
2K/4K/8K sügavustel. Decode kiirem kui baas: 200,1 vs 188,1 tok/s
lühikesel ja 113,1 vs 103,5 tok/s 12K kontekstis, autori mõõtmine
ühel 16 GB RTX 5060 Ti-l.

**Teooria:** väide "1M+ kontekst" ja tõend ei kata sama ala.
Mälu kasvab tõesti null baiti tokeni kohta — see on konstruktsiooni
omadus. Aga kas 4096 pesa mäletavad 1M tokeni seast õiget kohta,
näitab ainult passkey 8K peal ja perplexity 16K peal; arvutusena on
tõendatud ala 1/64 väidetud kontekstist perplexity järgi ja 1/128
passkey järgi. Konstantne olek ostab mälu, hind on unustamise kuju,
ja see hind on mõõtmata just seal, kus väide elab. Register vajab
välja "tõendatud konteksti pikkus eraldi väidetud pikkusest" koos
oleku suuruse väljaga pakist 239.

**Tõenäoline:** sidecar-vorm on omaette levitusklass nagu LoRA
adapter (pakk 47) ja PTE permutatsioon (pakk 169): 10,80 MiB fail
muudab 35B mudeli mälu klassi, ilma kaale uuesti jagamata. Kui vorm
levib, loendab register mudeleid valesti — sama baas kahe olekuklassiga
on kaks toodet. Eesti keel on sildilt puudu; Qwen4 baasi eesti number
on pakist 59 teada puuduvana, MES-KV eesti katse on järjekorda.

## Loendus

Loendusmeetod: 21.12 HF ja uudiste sõel, pakkide 140–241 katvus
välistatud. Kaks katmata release'i. Kaalud või sidecar väljas 2/2,
äriliselt vaba litsents 2/2 (MIT ja Apache-2.0), sõltumatu skoor
0/2, eesti keel nimetatud 0/2. Mõlemad on mälu kuju, mitte
võimekuse release'id: üks eemaldab tipu treeningus, teine kasvu
serveerimises. Uudised: ülejäänud 20.–21.12 lipulaevad juba
pakkides 140–241 (INTELLECT-4 pakis 177, Granite Docling V2
järjekorras 809).

Järjekorda: 810 HadaSmooth kordus teise seemne ja pikema treeninguga
ning eesti perplexity kolme haru peal; 811 MES-KV passkey ja nõela
katse 64K/256K/1M sügavustel ning eesti katse Qwen4 baasi vastu;
812 sidecar-levituse loendus HF-is: mitu release'i on adapteri,
permutatsiooni või oleku-sidecari vormis versus täiskaalud.
