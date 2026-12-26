# Pakk 297 — Infra-LLM v4, Volkopat MMBU kärpimine, Glimmer uncensored NVFP4 parandus

Kuupäev: 2026-12-23 01:57 EET. Allikad loetud samal ööl.
Sildid: **Fakt** = algallikas kirjas. **Tõenäoline** = tugev järeldus.
**Teooria** = minu tõlgendus. Arvutus on eraldi märgitud.

## Lühidalt

22.–23.12 uudistest oli atlases katmata kolm asja ja ükski ei ole
uus baasmudel. Kõik kolm on tuletis avatud baasist: Infra-LLM v4
paneb dokumentatsiooni kaaludesse (RAG asemel), Volkopat kärbib
35B mudeli võistluse 12B piiri alla ja avaldab ka saastumise
auditi, Xylolabs parandab uncensored Glimmeri kvantfaili nii, et
vLLM selle laadib. Ühendav joon: väärtus on pakendis ja tõendis,
mitte skaalas.

## 1. Infra-LLM v4 (scclabs, HF 22.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | Infra-LLM v4, Qwen4-35B-A3B peal |
| Firma / riik | scclabs, riik kaardil nimetamata |
| Release | HF 22.12.2026, tag v4.0, v2.0 arhiveeritud tagina |
| Tüüp | domeeni-spetsialist: Linux/eBPF, Kubernetes, salvestus, HPC/Slurm |
| Parameetrid | umbes 3,8B aktiivne + 20,5B n-gram/Engram tabel; HF loeb 57B |
| Juurdepääs | kaalud BF16 umbes 105,8 GiB, Apache 2.0 |
| Äpid | vLLM TP=4, OpenAI-ühilduv API, thinking on/off |
| Eesti keel | nimetamata |

**Fakt.** Idee on "zero RAG": dokumentatsioon treenitakse
kaaludesse, järeldusel otsingut ei ole. Retsept kolmes astmes:
CPT LoRA r=256 umbes 880M treenitava parameetriga 5187 tükil
(umbes 5,76M tokenit, 3 epohhi, 2 h 49 min 8x RTX 5090 peal);
SFT 3276 trajektooril, millest 1000 uut HPC ja RAG-to-Weights
näidet, koodiplokid 2304/2304 deterministlikult kontrollitud;
supp 0,55 v4 + 0,45 v3; lõpus RLVR-DPO 200 promptil, alles
64 kõrge marginaaliga paari. Allikas:
https://huggingface.co/scclabs/Infra-LLM-Qwen4-35B-A3B

**Fakt.** Tootja enda 100 ülesande InfraBenchil: baas 76,44,
v4 champion 91,42, käivitatava koodi läbimine 51/82 pealt
82/82 peale, viivitus 35,70 s pealt 9,42 s peale vLLM TP=4
peal. Gemini 4 Carbon pimeviitena 97,20 ainult esimesel
40 ülesandel. Sõltumatut kordust ei ole ja benchmark on
tegija oma.

**Arvutus.** Kasv 91,42 - 76,44 = +14,98 punkti; viivitus
35,70 / 9,42 = 3,79x. Treeningandmed on väikesed: 5,76M
tokenit CPT-s on umbes 0,1 tokenit iga HF loetud 57B
parameetri kohta — domeeniteadmine tuleb baasist ja
valikust, mitte uuest korpusest.

**Teooria.** RAG-to-Weights on merge/LoRA ökosüsteemi
järgmine vorm: dokumentatsioon kui treeningkomplekt koos
kontrollijaga. Hind on värskus — kaalud vananevad koos
dokumentatsiooniga ja iga uuendus on uus treening, RAG-i
indeks uueneb minutitega. Register vajab välja: teadmise
allika kuupäev ja uuendamise hind.

## 2. Volkopat MMBU Track 3 (Team Volkopat, HF 22.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | volkopat-mmbu-track3, checkpoint w171-grpo-w158_s60 |
| Baas | Qwen3.5-35B-A3B, Apache 2.0 |
| Tüüp | biomeditsiini VQA, MoE VLM, inglise keel |
| Parameetrid | 11 763 991 920 kokku, 2 704 295 280 aktiivne |
| Juurdepääs | kaalud BF16 umbes 22 GB, CC BY-NC 4.0 |
| Eesti keel | nimetamata, sõnavara kärbitud 21 019 tokenile |

**Fakt.** Võistluse piir on alla 12B kokku ja alla 4B
aktiivne. Meeskond kärpis eksperdid 256 pealt 78 peale kihi
kohta, aktiivsed 8 pealt 6 peale, sõnavara 248 320 pealt
21 019 peale (256 bait-tokenit ja erimärgid alles), MTP pea
ära. Parameetrid on loetud safetensors päistest, mitte
väidetud. Parandus: kihikohalik destillatsioon kärpimata
baasist, biomeditsiini SFT, RL, õpetaja Qwen3.5-122B-A10B.
Allikas: https://huggingface.co/Volkopat/volkopat-mmbu-track3

**Arvutus.** Ekspertide kärpimine -69,5 protsenti, sõnavara
-91,5 protsenti. Koguarv 11,76B jääb piirist 236,0M alla,
aktiivne 2,70B jääb 1,296B alla — piir kujundab arhitektuuri
täpselt nagu litsentsipiir kujundab ärimudelit.

**Fakt.** Kaart avaldab saastumise auditi: 85 dev rea pildid
(3107 reast, arvutusena 2,74 protsenti) olid varasemates
treeningkogudes avalike andmestike siltidega, pluss 62
lähedast duplikaati; 152 pildi välistusnimekiri ehitati
pärast. Dev skoor 0,501053 on kaardi enda sõnul optimistlik,
sest dev komplekti kasutati checkpointi valikuks. Välisel
valideerimisel on netomuutus +1 küsimus 2387 reast.

**Teooria.** See on detsembri ausaim kaart: piir, kärpimine,
õpetajad, andmelitsentsid ja kattuvus ühel lehel koos
arvudega. Register vajab kattuvuse välja iga võistlus- ja
benchmarkmudeli juurde — mitu protsenti testist oli
treeningus, millise sildiga, ja kas mõju mõõdeti.

## 3. Muse Glimmer 1.5 uncensored NVFP4 (Xylolabs, uuendus 23.12)

| Väli | Sisu |
|---|---|
| Nimi | Muse-Glimmer-1.5-30B-Uncensored-NVFP4 |
| Baas | Meta Muse Glimmer 1.5 30B, Apache 2.0 |
| Tüüp | uncensored tuletis, ModelOpt NVFP4 eksport |
| Juurdepääs | kaalud 21,45 GB, vLLM ühe DGX Sparki peal |
| Eesti keel | nimetamata |

**Fakt.** 23.12 uuendus parandab laaditavust: embedding ja
nägemisencoder BF16-s, sest vLLM ei lae neid Meta enda
NVFP4 paigutusega; ühendatavad kihid jagavad üht skaalat.
Fail kasvas 17,4 GB pealt 21,4 GB peale. Uncensored BF16
checkpoint keeldus autori mõõtmisel 0/200 HarmBench, 0/50
XSTest; keeldumist NVFP4 failil ei korratud. Allikas:
https://huggingface.co/Xylolabs/Muse-Glimmer-1.5-30B-Uncensored-NVFP4

**Fakt.** Kvantiseerimise hind kahel režiimil sama faili
sees: W4A16 keskmine KL 0,03372 ja top-1 93,36 protsenti,
W4A4 KL 0,06164 ja top-1 90,52 protsenti, mõõdetud 80+39+40
aknal. BF16 benchmarkid enne kvantiseerimist: MMLU 84,72
pealt 83,96 peale, IFEval 70,61 pealt 73,01 peale.

**Arvutus.** Faili kasv +23,0 protsenti laaditavuse eest;
W4A4 KL on 1,83x W4A16 oma. Uncensored hind on MMLU -0,76
punkti ja IFEval +2,40 punkti autori mõõtmisel.

**Teooria.** Kvantfaili väärtus on see, kas mootor selle
laadib — sama õppetund nagu GGUF usalduse pakis 71.
Register vajab laaditavuse välja koos mootori versiooniga:
fail, mis ei lae, ei ole release.

## Loendus

Meetod: 22.–23.12 uudiste kontroll (kolm otsingut pluss
HF kaardid), katmata = atlases kaardita asi 22.–23.12
uudistest.

- Katmata asju: 3 (1 domeenispetsialist, 1 võistlusmudel,
  1 kvantparandus).
- Päris uusi baasmudeleid: 0/3. Tuletisi avatud baasist: 3/3.
- Kaalud väljas: 3/3. Ärilselt vabad: 2/3 (Apache 2.0 kaks,
  CC BY-NC üks).
- Sõltumatu skoor: 0/3, kõik autori mõõtmine.
- Eesti keel nimetatud 0/3, eesti number 0/3.
- Uudised: Grok 4.8 ikka ilmumata, nädal 21.–27.12 käib;
  3,6T treeningu algus lubatud 24.12. Liquid DFlash2 oli
  juba pakis 261, Kimi K3.2 Flash pakis 271.

## Järjekorda lisatud

979. RAG-to-Weights värskuse hind: kui kiiresti Infra-LLM
tüüpi spetsialist vananeb dokumentatsiooni muutudes,
uuendustreeningu hind versus RAG indeksi uuendus, sama
ülesandekomplekt mõlemal (pakist 297).
980. Kärpimise retsept registrisse: ekspertide ja sõnavara
kärpimise osakaalud, parandusõpetaja, piiri marginaal ja
kattuvuse protsent ühe tabelina detsembri võistlus- ja
servamudelitel (pakist 297, ühendab pakid 149 ja 236).
981. Kvantfaili laaditavuse audit: detsembri NVFP4/GGUF
eksportide laadimine vLLM/llama.cpp peal, faili kasv
paranduse järel, keeldumise kordus kvantfailil (pakist 297,
ühendab paki 71).
