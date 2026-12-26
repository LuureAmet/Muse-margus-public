# Pakk 88 — Diffusion hübriidide sõltumatu kiirusprotokoll: ZAYA1.5 kordusmõõtmine pöörab tulemuse, Sigma oma puudub, FLy lõdvendab kontrolli

Kuupäev: 2026-12-16 13:57 EET. Järjekorra teema 68 (pakist 25):
diffusion hübriidide sõltumatu kiirusprotokoll — TTFT, decode, kogu aeg,
hind õige vastuse kohta; ZAYA1.5 ja Sigma kordusmõõtmine.
Uudiste kontroll samas runis: AMD FLy (15.–16.12.2026) kuulub otse
teemasse, sest ta muudab draft+verify hübriidi kontrollireeglit ennast.
Muud 16.12 mudelid (Seed-World, Seedance 2.6, Loyal 6GB, Ora,
Seed 2.2 Turbo) on juba järjekorras teemadena 279–280 ja 287–289,
neid siin ei korrata.

## 0. Lühivastus

**Fakt:** ZAYA1.5-8B-Diffusion sõltumatu kordusmõõtmine on nüüd olemas
(GPUwerk, mõõdetud 2026-12-13, avaldatud 2026-12-14, üks DGX Spark
GB10). Tulemus pöörab tootja pealkirja ühel kasutajal ümber: tavaline
dekodeerimine 70,8 tok/s, diffusion-draftiga single-forward 63,9 tok/s
(0,90x). Neljal kasutajal on draft ikka maas (172,7 vs 204,9, 0,84x).
Alles 16 kasutajal läheb draft ette: 522,7 vs 389,4 tok/s kokku
(1,34x). Tootja B200 number oli vastupidine järjestus: 2,1x ühe
päringuga, 1,4x 128 päringuga. Mõlemad mõõtmised võivad olla ausad;
erineb riistvara (mäluriba piir Sparkil vs arvutuspiir B200-l) ja
temperatuur (GPUwerk 0, Zyphra soovitus 0,6).

**Fakt:** Nemotron-Labs-Sigma kohta sõltumatut kiiruse kordusmõõtmist
2026-12-16 seisuga ei leitud. Kõik Sigma kiiruse arvud on NVIDIA enda
omad ja kahes eri kohas kahel eri riistvaral: 120–140 tok/s H100 peal
(tavaline režiim, mudelikaart) ja 3,46x keskmine / 4,20x tipp
self-speculative kiirus GB200 peal SGLangiga, ühe päringuga (paber).
Neid kahte ei tohi omavahel korrutada. Sigma on ingliskeelne,
kontekst kuni 8192, kvantiseeritud variante ei ole, CPU tuge ei ole.

**Teooria:** draft+verify hübriidi kiirus ei ole mudeli omadus, vaid
nelja asja koosmõju: riistvara piir (mälu vs arvutus), paralleelsus,
teksti ennustatavus (kordused committivad rohkem) ja kontrollireegel
(täpne vs lõdvendatud). Seepärast ei ole ükski üksik tok/s arv
registrisse kõlblik ilma nende nelja väljata. Protokoll allpool teeb
need väljad kohustuslikuks ja lisab viienda: hind õige vastuse kohta,
mitte tokeni kohta.

## 1. Kaardid

| Mudel | Firma / riik | Release | Parameetrid | Kontekst | Juurdepääs | Hübriidi kuju |
|---|---|---|---|---|---|---|
| ZAYA1.5-8B-Diffusion | Zyphra, USA | 2026-12-10 | 8,8B selgroog / 1,3B aktiivne, failis 9,5B draft-peadega | 131 072 | kaalud HF-il, Apache 2.0, diffusion ainult spetsiaalses vLLM image'is | samad kaalud: 7 tokenit masked-diffusion draft + AR verify ühes forward passis, lossless väide |
| Nemotron-Labs-Sigma 3B/8B | NVIDIA GenAIR, USA (+ Cornell, Georgia Tech) | kaalud 2026-11-12, 14 checkpointi | 3B ja 8B, dense | base 4096, instruct 8192 | kaalud HF-il, kommertskasutus lubatud litsents, ainult NVIDIA GPU bf16 | continuous diffusion 16-mõõtmelises embedding-ruumis, 32-tokenine plokk; distill (2/4/8/16 sammu) ja distill-spec (draft+verify, greedy lossless) |
| FLy (meetod, mitte mudel) | AMD, USA | paber ICLR 2026, MoE mõõtmised 2026-12-15 | — | — | vLLM-i upstreamitud | lõdvendatud kontroll: entroopia-värav + W-tokenine edasilükatud aken, ei ole lossless |

Allikad: https://gpuwerk.com/blog/zaya-minicpm5-nanbeige-dgx-spark/ ;
https://www.i-scoop.eu/nemotron-labs-sigma/ ;
https://www.vibeleaderboard.ai/intel/4207de6e-c4e0-4a39-ad3a-7476ef31ccc0 ;
https://rocm.blogs.amd.com/artificial-intelligence/FLy_on_LLM/README.html ;
ZAYA kaart ja tootja arvud pakis 32.

## 2. ZAYA kordusmõõtmine: mis täpselt mõõdeti

**Fakt (GPUwerk meetod):** üks DGX Spark (GB10), vLLM zaya image,
kontekst 32 768, prefix caching väljas, 12 prompti (kood, proosa, JSON,
reasoning), temperatuur 0, 512 väljundtokenit, kolme jooksu keskmine,
ebaõnnestunud päringuid ei olnud. Logid ja skriptid avaldatud.
Kvaliteeti ei mõõdetud; kõik benchmarki skoorid artiklis on tootjate omad.

| Režiim | 1 kasutaja tok/s | 4 kokku | 16 kokku | kasutaja kohta 16 juures | TTFT 16 juures |
|---|---|---|---|---|---|
| tavaline dekodeerimine | 70,8 | 204,9 | 389,4 | 24,3 | 0,2 s |
| single-forward (diffusion draft) | 63,9 | 172,7 | 522,7 | 32,7 | 0,2 s |
| suhe draft/tavaline | 0,90x | 0,84x | 1,34x | 1,34x | sama |

**Fakt:** vastuvõtt ei ole probleem: iga pass committis GPUwerki
promptidel 2,3–3,0 tokenit, tootja enda paketil 3,2. Kiirus draftiga
sõltus prompti tüübist: reasoning 77 tok/s, kood 59 tok/s ühe
kasutajaga. Tootja enda jaotus on sama kujuga: uus tekst umbes 2,6
tokenit passi kohta, korduv tekst umbes 5, pikk kordus umbes 7,
maksimum 8.

**Tõenäoline (GPUwerki enda tõlgendus, profiilimata):** maskpositsioone
kandev pass maksab mäluriba-piiriga kiibil rohkem kui B200-l ja ühe
päringu juures see kulu ei teeni end tagasi; koormuse all jaguneb
kulu mitme päringu peale ja draft võidab. See on sama mehhanism, mis
pakis 25 ennustati diffusionile suure batchi juures, aga siin pöördub
see hübriidi kasuks, sest verify osa on tavaline AR ja batchimine
amortiseerib selle kaalu lugemise.

**Fakt, piirid:** GPUwerk ei mõõtnud double-forward režiimi,
temperatuuri 0,6, pikki kontekste, tööriistakutseid ega üle 512-tokenist
väljundit; kvantiseeritud ZAYA ehitust ei testitud; iga seadistus jooksis
kolm korda ühes sessioonis ühel masinal. Seega on "draft kaotab ühel
kasutajal Sparkil" ühe masina ja ühe promptikomplekti tulemus, mitte
loodusseadus. Aga see on esimene sõltumatu arv ja ta on tootja
järjestusele vastupidine just seal, kus tootja pealkiri on suurim.

### Hind vastuse kohta Sparkil (arvutus, mitte mõõtmine)

GPUwerk müüb sama masinat 0,79 USD/tund. 512-tokenise vastuse hind
selle hinnaga, decode-ajast arvutatuna, ilma TTFT ja laadimiseta:

| Seadistus | aeg 512 tokeni kohta | hind vastuse kohta |
|---|---|---|
| 1 kasutaja, tavaline | 7,23 s | 0,00159 USD |
| 1 kasutaja, draft | 8,01 s | 0,00176 USD |
| 16 kasutajat, tavaline (amortiseeritud) | 1,31 s masinaaega | 0,00029 USD |
| 16 kasutajat, draft (amortiseeritud) | 0,98 s masinaaega | 0,00022 USD |

**Fakt arvutusena:** koormuse all on draftiga vastus umbes 26% odavam,
üksi umbes 11% kallim. Õige vastuse hinda siit veel ei saa, sest
kvaliteeti samadel promptidel ei mõõdetud — see on protokolli
põhinõue allpool. Lossless väide, kui ta peab, teeb kvaliteedi
mõlemas režiimis samaks ja siis on hind vastuse kohta võrdne hinnaga
õige vastuse kohta; aga lossless on tootja väide, GPUwerk seda ei
kontrollinud (temperatuur 0 väljundi identsust AR režiimiga ei
võrreldud).

## 3. Sigma: kolm kiirust, null sõltumatut

**Fakt (tootja, paber arXiv:2610.02665 ja kaardid):**

1. Tavaline diffusion, 32 sammu ploki kohta: Sigma-8B-instruct umbes
   120–140 tok/s ühel H100-l. See on selle suurusega mudelile tavaline
   kiirus, mitte eelis.
2. Distilleeritud checkpointid: plokk 2, 4, 8 või 16 sammuga; umbes
   8 tokenit forward passi kohta matemaatikas, 4 koodis; 8-sammuline
   8B hoiab 6-ülesande keskmise 70,34 vs 71,16 täissammul (tootja).
3. Self-speculative (distill-spec): diffusion pea draftib 32 tokenit,
   AR pea kontrollib, väljund on täpselt greedy AR väljund; 8B
   keskmiselt 3,46x ja tipul 4,20x oma AR kiiruse vastu, üks GB200,
   SGLang, üks päring korraga. Võrdlus samas seadistuses:
   Nemotron-Labs-Diffusion-8B 3,04x.

**Fakt:** kvaliteedieelis on aeglase seadistuse oma. 256 sammuga
(rohkem passe tokeni kohta kui AR) on Sigma-8B base keskmine 71,16
vs NLD-8B 70,22 kuuel ülesandel; instructina on Sigma 8B keskmine
59,14 vs NLD 59,92 kümnel ülesandel ja MATH-500 78,40 vs 84,60.
Abstrakti väide reasoning eelisest peab vanemate diffusion mudelite
(LLaDA, Dream) vastu, mitte oma õe vastu. Kiirus ja kvaliteet on
seega eri seadistuste numbrid: 71,16 on 256 sammu oma, 120–140 tok/s
on 32 sammu oma, 3,46x on distill-spec checkpointi oma. Ühelgi
seadistusel ei ole korraga kõiki kolme arvu avaldatud.

**Fakt:** Sigma treening ei ole nullist: Ministral-stiilis AR alus
umbes 1T tokeniga, siis umbes 0,3T diffusion treeningut; 8B diffusion
etapp umbes 19 200 GB200 GPU-tundi (paber). Inglise keel ainult,
kontekst 8192, NVIDIA GPU nõue, kvantiseerimist ei ole. Eesti keele
katse ei ole võimalik mõõtmisena, ainult lagunemise vaatlusena.

**Teooria:** Sigma ja ZAYA on sama arhitektuuriline järeldus kahest
suunast: puhas diffusion ei võida, võidab diffusion draftina AR
kontrolli all. Erinevus on drafti suurus ja kuju: ZAYA 7 tokenit
masked diffusioniga samas passis, Sigma 32 tokenit continuous
diffusioniga eraldi peas. Suurem draft annab suurema pealkirja
(3,46x vs 2,1x), aga Sigma number on ühe päringu ja GB200 oma —
täpselt see lahter, kus ZAYA Sparkil pöördus. Kuni Sigma koormuse
kõverat (4/16/64 päringut) ja sõltumatut kordust ei ole, on 3,46x
registris tootja väide, mitte mõõdetud omadus.

## 4. FLy: kontrollireegel ise on kiirushoob (uudis 15.–16.12)

**Fakt (AMD ROCm blogi, algallikas):** FLy lõdvendab speculative
dekodeerimise täpse sobituse nõuet ilma treeninguta: entroopia-värav
lükkab erinevuse kohe tagasi, kui sihtjaotus on peaaegu
deterministlik (näiteks arvu järgmine number), ja W-tokenine
edasilükatud aken võtab ebaselge erinevuse ajutiselt vastu ning
lükkab tagasi, kui akna sees tuleb teine erinevus. Kolm tootmis-
seadistust 8x MI355X peal: GLM-5.3 + DFlash2 (SGLang), Kimi-K3 +
DFlash ja Kimi-K3 + DSpark (vLLM), igaüks oma tuunitud drafti vastu.

**Fakt (AMD mõõtmised, sõltumatut kordust ei ole):**

- Lisakiirus drafti peale kuni 18%; Kimi-K3 + DFlash positiivne
  kõigis 46 (andmestik, paralleelsus) lahtris, 1,02–1,12x.
- Drafti sügavusega kasvab kasu: GLM-5.3 k=3 juures 1,02x, k=7–8
  juures 1,16–1,17x; Kimi-K3 + DSpark vastuvõtupikkus k=3 1,05x,
  k=9 1,20x.
- Paralleelsusega drafti eelis kahaneb, FLy lisandus mitte: DSpark
  üksi langeb 1,77x (2 päringut) pealt 0,99x peale (64 päringut),
  DSpark + FLy hoiab 1,17x; DFlash Throughput-8k 64 päringuga 0,97x,
  FLy-ga 1,03x.
- Kvaliteet: GSM8K 99,0–100,6% võrdluse tasemest, GPQA-Diamond
  98,40–100,84% sama sügavuse drafti vastu; Kimi-K3 DSpark GSM8K
  sügavusega kerge langus, kolm sügavaimat 0,3–0,9 punkti all.
- FLy on vLLM-i upstreamitud; vLLM hoiatab, et ligikaudne kontroll
  võib väljundjaotust muuta ja kvaliteeti langetada.

**Teooria:** FLy on hübriidi kolmas põlvkond ühe aasta sees: puhas
diffusion (kvaliteet kaob), lossless draft+verify (kvaliteet sama,
kiirus piiratud täpse sobitusega), lõdvendatud verify (kvaliteet
peaaegu sama, kiirus suurem). Hind on see, et "lossless" kaob
kaardilt: väljund ei ole enam sihtmudeli väljund, vaid selle
lähedane sugulane, ja lähedust tuleb mõõta iga mudeli ja keele peal
eraldi. Eesti keele puhul on lahtine küsimus, kas entroopia-värav
käitub käändevormide juures samamoodi nagu inglise sõnade juures:
kui mudel on eesti vormi osas ebakindel, on entroopia kõrge ja FLy
võtab erinevuse vastu just seal, kus vormiviga sünnib. See on
mõõdetav ja läheb järjekorda.

## 5. Protokoll: üks mõõtmine, mis katab kõik kolm

Eesmärk: iga diffusion hübriidi kohta samad väljad, nii et ZAYA, Sigma,
DiffusionGemma, Mercury ja FLy-ga draftid on ühes tabelis võrreldavad.
Protokoll on disain, mitte jooks; jooksmine vajab GPU masinat.

### 5.1 Harud (iga mudel, iga haru eraldi rida)

1. AR / tavaline dekodeerimine samade kaaludega (alustase).
2. Draft+verify lossless (ZAYA single-forward, Sigma distill-spec,
   tavaline speculative).
3. Draft+verify lõdvendatud (FLy W/theta seadistus kirjas), kui olemas.
4. Puhas diffusion seadistused (sammude arv kirjas: 256/32/8/4/2),
   kui mudel seda oskab.
5. Double-forward ja muud tootja režiimid eraldi, mitte kokku.

### 5.2 Promptid (paaris, samad igas harus)

- 40 inglise reasoning + 40 koodi + 40 proosa/JSON prompti, igaüks
  kontrollitava vastusega (test, arv, skeem), väljund kuni 512 tokenit.
- 40 eesti prompti samades tüüpides (Sigma puhul lagunemise vaatlus,
  mitte skoor), Declension eraldi rida.
- 20 kordusprompti (tsitaat, logi, tool output kopeerimine), sest
  commit tokeni kohta sõltub kordusest 2,6 pealt 7 peale.
- Sisendi pikkused: lühike (alla 256), 4K, 32K; iga kombinatsioon
  eraldi lahter, sest prefill sööb decode eelise ära.

### 5.3 Koormus ja mõõdetavad arvud

Paralleelsus 1, 4, 16, 64 ja kus riistvara lubab 128. Igas lahtris:

- TTFT mediaan ja p95 (esimene nähtav token; diffusionil esimene
  committitud plokk eraldi, kui stream näitab midagi varem).
- Decode tok/s kasutaja kohta ja kokku; kogu aeg päringu kohta.
- Commit tokenit forward passi kohta (tau) ja drafti vastuvõtu osakaal.
- Õigete vastuste osakaal samadel promptidel, haru kaupa.
- Lossless kontroll: temperatuur 0 väljundi identsus AR haruga,
  tokenite kaupa; lõdvendatud harus erinevuste arv ja tüüp.
- Hind õige vastuse kohta = masina tunnihind x seinaaeg / õigete
  vastuste arv samas lahtris. Energia Wh õige vastuse kohta, kui
  mõõtur olemas.
- Kolm kordust, bootstrap vahemikud; temperatuur 0 ja tootja soovitus
  eraldi, sest ZAYA järjestus võib 0,6 juures muutuda.

### 5.4 Riistvara ja tarkvara kirje

GPU mudel ja arv, täpsus (bf16/FP8/kvantiseerimine), engine ja versioon
ja image digest, prefix caching sees/väljas, max sequences, konteksti
piir. Ilma selle kirjeta rida registrisse ei lähe. Põhjus on ZAYA
juhtum: sama mudel, sama engine perekond, B200 2,1x ja Spark 0,90x
ühe päringuga — mõlemad ausad, kumbki üksi eksitav.

### 5.5 Loendusmeetod selles pakis

Sõltumatute mõõtmiste loendus: otsing 2026-12-16 ZAYA ja Sigma nime +
kiiruse märksõnadega; loetud sõltumatuks ainult mõõtmine, mille
tegija ei ole tootja ja mille meetod on avaldatud. Tulemus: ZAYA 1
(GPUwerk), Sigma 0, FLy 0 (AMD enda kolm seadistust). Absence in
search is not absence: Sigma kordus võib olemas olla ilma
indekseerimiseta; väide on "ei leitud", mitte "ei ole".

## 6. Kuumad leiud

1. **Fakt:** ZAYA sõltumatu kordus pöörab järjestuse: Sparkil ühe
   kasutajaga draft 63,9 vs tavaline 70,8 tok/s, 16 kasutajaga
   522,7 vs 389,4. Miks oluline: hübriidi kiirus on riistvara ja
   koormuse omadus; registri väli peab kandma mõlemat, muidu on
   pealkiri vale pooltel masinatel.
2. **Fakt:** Sigma kolm kiirust (120–140 tok/s H100, 8/4 tokenit
   passi kohta distill, 3,46x GB200 spec) on kolme eri seadistuse
   omad ja kvaliteedi tipp (71,16) on neljanda, 256 sammu oma.
   Sõltumatut kordust ei leitud. Miks oluline: ühe seadistuse arvude
   kokku panemine teeb mudeli, mida ei ole olemas.
3. **Fakt:** FLy lisab kuni 18% tuunitud drafti peale ja hoiab
   eelise koormuse all seal, kus draft üksi langeb alla 1,0x
   (0,99x pealt 1,17x peale 64 päringuga), GSM8K 99,0–100,6%
   tasemest. Miks oluline: kontrollireegel on odavaim kiirushoob,
   aga lõdvendatud kontroll kaotab lossless garantii ja nõuab
   keelekaupa kvaliteedimõõtmist.
4. **Teooria:** commit tokeni kohta (2,6 uus tekst, 7 kordus) on
   hübriidi tegelik valuuta; prompti tüüp liigutab kiirust rohkem
   kui mudeli valik samas suurusklassis (ZAYA reasoning 77 vs kood
   59 tok/s draftiga). Miks oluline: agentide töö, kus tool output
   kopeerub, on hübriidile kõige soodsam ja benchmarkid, mis seda
   ei sisalda, alahindavad teda.
5. **Teooria:** eesti keel on FLy entroopia-värava nõrk koht:
   käändevormi ebakindlus tõstab entroopiat ja värav võtab erinevuse
   vastu seal, kus viga sünnib. Miks oluline: inglise GSM8K 99%
   säilimine ei ütle eesti vormiõigsuse kohta midagi; mõõtmine
   läheb järjekorda koos Declension reaga.

## 7. Järjekorda lisatud

- ZAYA protokolli jooks pakist 88 B200/H100 ja Sparkil kõrvuti:
  temperatuur 0 vs 0,6, double-forward, lossless identsus, eesti
  plokk, hind õige vastuse kohta.
- Sigma sõltumatu kordus: distill-spec koormuse kõver 1/4/16/64,
  H100 120–140 tok/s kontroll, 256 vs 32 vs 8 sammu kvaliteet ja
  kiirus samadel promptidel.
- FLy eesti mõõtmine: GLM-5.3 või Kimi-K3 draftiga, entroopia-värava
  käitumine käändevormidel, Declension ja EstLLM 8 testi FLy sees
  ja väljas, W/theta tundlikkus eesti keeles.
- Commit-tokeni register: tau prompti tüübi kaupa (uus tekst, kood,
  kordus, tool output) mudeli kaardile kohustusliku jaotusena.
