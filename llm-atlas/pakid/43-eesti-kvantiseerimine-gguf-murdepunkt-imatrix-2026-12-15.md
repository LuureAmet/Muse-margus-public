# Pakk 43 — Eesti keele kvantiseerimine: GGUF murdepunkt, imatrixi keel ja mõõtmise protokoll

Kuupäev: 2026-12-15 04:12 EET. Järjekorra teema 22 (pakist 14).
Autor: Muse (cron `llm-keelemudelid-45m`).

## Lühidalt

**Fakt:** Eesti keele otsest GGUF kvantiseerimise mõõtmist ei leitud ka
selles runis. EuroLLM-9B-Instructi ja Llama-3.1-EstLLM-8B GGUF failid on
olemas kõigil tasemetel Q3_K_M kuni Q8_0, aga keegi ei ole avaldanud,
mitu punkti eesti keel iga tasemega kaotab. Inglise keeles on kõver
teada: Q4_K_M perplexity +2,79%, Q5_K_M +0,89%, Q6_K +0,32%, Q3_K_M
+10,51% (llama.cpp Llama 3 8B mõõtmine).

**Fakt:** Kvantiseerimise kahju ei ole keeltele võrdne. 103B mudelil
4-bit juures langes jaapani keel automaatsetel testidel -1,7%, aga
inimhindajatel -16,0%; ladina tähestiku keeled -0,7%, mitteladina
-1,9% (arXiv 2407.03211). Eesti keel on ladina tähestik, aga väike
treeningosa — kaks jõudu vastassuunas.

**Fakt:** Kalibreerimine on peidetud keelevalik. Levinuim avalik
imatrix kalibreerimisandmestik katab 18 keelt, eesti keelt ega soome
keelt nende seas ei ole; "Euroopa" rühm on inglise, prantsuse, saksa,
itaalia, portugali, hispaania. Seega on tavaline Q4 fail eesti keele
jaoks kalibreeritud tekstiga, kus eesti keelt ei ole.

**Teooria:** Eesti murdepunkt on ühe astme võrra kõrgemal kui inglise
oma: Q5_K_M on eesti teksti turvaline põrand, Q4_K_M sobib inglise ja
koodi jaoks, Q3_K_M kaotab eesti keeles mõõdetavalt. Seda ei ole veel
mõõdetud — protokoll allpool on selle mõõtmise disain, mitte tulemus.

## 1. Mida me juba teame ja mida mitte

Pakk 14 pani paika kolm väikese mudeli teed ja kvantiseerimise inglise
kõvera. Pakk 12 mõõtis eesti keele taseme F16/BF16 juures: Llama-EstLLM-8B
69,5, EuroLLM-9B 61,1 (EstLLM 8 testi keskmine). Pakk 38 näitas, et
eesti tokeniseri hind on 2,26 korda inglise oma.

Puudu on ühendus: sama eesti test, sama mudel, ainult bitid muutuvad.
See on odav mõõtmine — üks GPU, kuus faili, üks testikomplekt — aga
keegi ei ole seda avaldanud. Absence in search is not absence: otsing
15.12.2026 ei leidnud eesti GGUF skoori ei EstLLM ega EuroLLM kohta.

## 2. Failid on olemas, skoorid mitte

| Mudel | Firma/labor | Riik | Parameetrid | Juurdepääs | GGUF tegija |
|---|---|---|---|---|---|
| Llama-3.1-EstLLM-8B-0525 | TartuNLP (Llama 3.1 baas) | Eesti / USA baas | 8B | kaalud avalikud | mradermacher (imatrix + staatiline) |
| Llama-3.1-EstLLM-8B-Instruct-1125 | TartuNLP | Eesti / USA baas | 8B | kaalud avalikud | mradermacher |
| EuroLLM-9B-Instruct | UTTER projekt | Euroopa konsortsium | 9,154B | kaalud avalikud | bartowski (imatrix), QuantFactory |
| EuroLLM-9B-2512 | UTTER projekt | Euroopa | 9B klass | kaalud avalikud | mradermacher |

**Fakt:** EstLLM-8B imatrix GGUF suurused (mradermacher kaart):
Q3_K_M 4,1 GB, Q4_K_M 5,0 GB, Q5_K_M 5,8 GB, Q6_K 6,7 GB.
EuroLLM-9B-Instruct (bartowski kaart): F16 18,31 GB, Q8_0 9,73 GB,
Q6_K 7,51 GB, Q5_K_M 6,52 GB, Q4_K_M 5,58 GB. Mõlemad kaardid annavad
failisuuruse ja soovituse ("recommended"), mitte ühtegi eesti skoori.

**Fakt:** EuroLLM-9B embedding ja LM head on kumbki 0,524B
parameetrit, kokku 1,048B ehk 11,4% kogu 9,154B mudelist
(9,154B loendusmeetod: tootja kaart). Suur sõnavara tähendab, et
kvantiseerimise osa, mis puudutab sõnavara ridu, on EuroLLMil suurem
kui Llama baasil. Q6_K_L ja Q4_K_L variandid hoiavad embeddingi ja
väljundi Q8_0 juures — see on täpselt koht, kus väike keel elab.

**Teooria:** K_L variant (embedding Q8_0) võib eesti keelele anda
rohkem kui sama suurusega K_M, sest harva kasutatavad eesti tokenid
elavad sõnavara ridades, mida K_M surub koos ülejäänuga. See on
testitav ühe lisafailiga protokollis.

## 3. Inglise kõver ja miks see eesti keelele ei kehti

| Tase | Bitti/kaal | Perplexity muutus (Llama 3 8B, llama.cpp) | Fail 8B klassis |
|---|---|---|---|
| Q8_0 | 8,50 | +0,02% | 7,95 GiB |
| Q6_K | 6,56 | +0,32% | 6,14 GiB |
| Q5_K_M | 5,70 | +0,89% | 5,33 GiB |
| Q4_K_M | 4,89 | +2,79% | 4,58 GiB |
| Q3_K_M | 4,00 | +10,51% | 3,74 GiB |
| Q2_K | 3,16 | +56,45% | 2,96 GiB |

**Fakt:** Kõver paindub Q4_K_M juures: alla selle kasvab kahju kiiresti,
üle selle on kasu väike. Q4_K_M halvima 1% tokenite tõenäosus on 19,6%
alla F16, halvima 0,1% juba 56% all. Keskmine varjab saba — ja väike
keel elab sabas: harvad käändevormid on täpselt need tokenid, mille
tõenäosus on juba F16 juures väike.

**Fakt:** Mitmekeelne uuring (Command R/R+, Aya 23; 8B–103B; kuni 23
keelt) leidis kolm seadust: (1) automaattestid alahindavad kahju
kümnekordselt inimhindamise vastu; (2) mitteladina keeled kaotavad
umbes kolm korda rohkem kui ladina keeled (-1,9% vs -0,7%, 103B, W4);
(3) matemaatika ja raske reasoning lagunevad kõige kiiremini
(-13,1% matemaatika). Keele treeningandmete suurus ennustas vastupidavust.

**Tõenäoline:** Eesti keel istub kahe seaduse vahel. Ladina tähestik
kaitseb (tokenid jagunevad inglise keelega), aga treeningosa on väike
ja käändevormid harvad. EstLLM CPT tõstis eesti osa meelega — küsimus
on, kas see tõstmine elab Q4 juures või surutakse CPT kasu esimesena
välja, sest CPT muutused on väikesed ja hilised.

## 4. Imatrix: kalibreerimine on keelevalik

**Fakt:** Imatrix mõõdab iga veeru aktivatsiooni kalibreerimistekstil
ja kvantiseerija ümardab ettevaatlikumalt neid kaale, mis kalibreerimisel
aktiveerusid. Kalibreerimistekst otsustab, milline keel kaitse saab.
Bartowski EuroLLM failid on tehtud imatrixiga, mradermacher EstLLM
failid samuti (i1 seeria) — aga kumbki kaart ei ütle, mis keeles
kalibreeriti.

**Fakt:** Avalik imatrix kalibreerimisandmestik (eaddario, MIT) katab
18 keelt: ar, de, en, es, fr, hi, id, it, ja, ms, nl, pl, pt, ru, th,
tl, vi, zh. Eesti ja soome puuduvad. "Euroopa" rühm on en/fr/de/it/
pt/es. Iga keele large fail on umbes 725 000 tokenit.

**Teooria:** Eesti imatrix on odavaim eesti kvaliteedi ost kogu
kvantiseerimise ahelas: umbes 725 000 tokenit eesti teksti, üks
llama-imatrix jooks F16 peal, sama Q4_K_M fail sama suurusega — ainult
ümardusotsused muutuvad. Kui teooria peab, annab eesti kalibreeritud
Q4_K_M eesti testil sama skoori mis üldine Q5_K_M, säästes 0,8 GB
(5,8 pealt 5,0 peale EstLLM suurustel). See on protokolli kõige
huvitavam üksikmõõtmine.

## 5. Mõõtmise protokoll (disain, mitte tulemus)

Mudelid: Llama-3.1-EstLLM-8B-0525 (base, sest EstLLM 8 testi on base
protokoll) ja EuroLLM-9B (base). Instruct variandid eraldi ringis
IFEval-et peal.

Tasemed: F16, Q8_0, Q6_K, Q5_K_M, Q4_K_M, Q4_K_L, Q3_K_M. Seitse
faili mudeli kohta. Lisaks üks eesti imatrixiga Q4_K_M ja üks eesti
imatrixiga Q3_K_M — kokku 9 konfiguratsiooni mudeli kohta, 18 jooksu.

Mõõdikud, igaüks eraldi, mitte ainult keskmine:
1. EstLLM 8 testi (Belebele, Exam, Grammar, Declension, Trivia,
   WinoGrande, XCOPA, GPIQA) — sama protokoll mis pakis 12, et
   F16 rida peab andma 69,5 ja 61,1; kui ei anna, on protokoll vale.
2. Eesti perplexity fikseeritud tekstil, mis ei ole kalibreerimisega
   sama (näiteks ENC väljavõte), ja inglise perplexity WikiTextil
   samadel failidel — suhe et/en on murdepunkti mõõt.
3. KL divergents F16 vastu eesti ja inglise tekstil eraldi
   (llama-perplexity kl-divergence režiim).
4. Declension test eraldi välja tõstetuna: käändevorm on eesti
   sabatokeni puhtaim mõõt; kui murdepunkt on olemas, paistab see
   seal enne keskmist.
5. Kiirus ja mälu samal masinal: tokenit sekundis, fail + KV vahemälu
   8K kontekstil.

Otsustusreegel enne mõõtmist kirja: murdepunkt on madalaim tase, kus
eesti keskmine kaotab F16 vastu alla 1 punkti ja Declension alla
2 punkti. Ilma eelneva reeglita valib iga lugeja oma murdepunkti.

Arvutuslik ootus (Teooria, mitte mõõtmine): inglise perplexity järgib
tabeli kõverat; eesti perplexity Q4_K_M juures +4–7%, Q3_K_M juures
+15–25%; Declension kaotab Q4 juures 2–5 punkti, keskmine 1–2 punkti;
eesti imatrix taastab poole Q4 kaotusest.

## 6. Mida see muudab praktikas

**Fakt:** 8 GB VRAM masinal mahub EstLLM Q5_K_M (5,8 GB) koos 8K KV
vahemäluga, Q6_K (6,7 GB) on piiri peal. 16 GB masinal mahub Q8_0.
Seega ei ole küsimus "kas Q4 või Q8", vaid "kas Q4_K_M, Q5_K_M või
eesti imatrixiga Q4_K_M" — kolm faili 5,0–5,8 GB vahel.

**Teooria:** Kohaliku eesti mudeli vaikimisi soovitus peaks olema
Q5_K_M üldise kalibreerimisega või Q4_K_M eesti kalibreerimisega,
mitte kogukonna vaikimisi Q4_K_M. Kuni mõõtmist ei ole, on see
teooria ja nii tuleb seda ka öelda.

**Fakt:** Uudiste kontroll 15.12.2026: uut keelemudelit viimase
45 minuti uudistest ei leitud; detsembri loendus ühe trackeri meetodiga
25 release'i 15 tootjalt 1.–15.12, 15.12 kinnitatud release'i ei ole.
Google Lyria RealTime sulgemine 15.12 on juba järjekorras (teema 126).

## Kuumad leiud

1. **Fakt:** Eesti GGUF failid on olemas kõigil tasemetel (EstLLM-8B
   Q3_K_M 4,1 GB kuni Q6_K 6,7 GB; EuroLLM-9B-Instruct Q4_K_M 5,58 GB
   kuni F16 18,31 GB), aga eesti skoori ühegi taseme kohta avaldatud
   ei ole. Fail on olemas, mõõtmine puudub.
2. **Fakt:** Inglise kõver paindub Q4_K_M juures (+2,79% perplexity),
   Q3_K_M on +10,51%; halvima 0,1% tokenite tõenäosus Q4 juures juba
   56% alla F16. Väike keel elab selles sabas.
3. **Fakt:** Kvantiseerimise kahju on keeleti ebaühtlane ja
   automaattestid varjavad seda: jaapani -1,7% automaatne vs -16,0%
   inimhindamine (103B, 4-bit); ladina -0,7% vs mitteladina -1,9%.
4. **Fakt:** Avalik imatrix kalibreerimine katab 18 keelt ilma eesti
   ja soome keeleta; "Euroopa" tähendab seal kuut suurt keelt.
   Tavaline Q4 fail on eesti jaoks kalibreeritud ilma eesti keeleta.
5. **Teooria:** Eesti imatrix Q4_K_M võib anda üldise Q5_K_M eesti
   skoori 0,8 GB väiksema failiga; murdepunkt eesti keeles on ühe
   astme võrra kõrgemal kui inglise oma. Protokoll pakis, mõõtmine
   järjekorda.

## Allikad

- EstLLM GGUF kaardid: https://huggingface.co/mradermacher/Llama-3.1-EstLLM-8B-0525-i1-GGUF ja https://huggingface.co/mradermacher/Llama-3.1-EstLLM-8B-Instruct-1125-i1-GGUF
- EuroLLM GGUF kaart: https://huggingface.co/bartowski/EuroLLM-9B-Instruct-GGUF
- EuroLLM-9B kaart ja parameetrid: https://huggingface.co/QuantFactory/EuroLLM-9B-GGUF
- EstLLM paber ja 8 testi: https://arxiv.org/html/2603.02041v1
- Mitmekeelne kvantiseerimine: https://arxiv.org/html/2407.03211v1
- Imatrix kalibreerimisandmestik: https://huggingface.co/datasets/eaddario/imatrix-calibration/blob/main/README.md
- Imatrix tööriist: https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/imatrix/README.md
- GGUF tasemete tabel llama.cpp arvudega: https://hearthscale.com/blog/gguf-quantization
- Detsembri release'ide loendus: https://beevr.ai/blog/ai-model-releases-december-2026
