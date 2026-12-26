# Pakk 179 — chonk.cpp: 95B MoE 24 GB kaardil, eksperdivahemälu kui mudeli omadus

Kuupäev: 2026-12-19 10:12 EET run. Teema järjekorra ülemisest reast 13
(uued huvitava omadusega mudelid viimase 45 minuti uudistest): 18.12
õhtul ilmus kogukonna inference-mootor, mis paneb Mistral 5 Nano
(NemoChonk-Nano-95B-A7B, pakid 128/139/165) jooksma ühel 24 GB
tarbekaardil. Mudel ise on juba kaardistatud; uus asi on serveerimise
kiht, mis muudab mudeli praktilist suurust.

## Kaart

| Väli | Väärtus |
|---|---|
| Nimi | chonk.cpp (V3sr), llama.cpp patch-komplekt |
| Firma/labor | üksikmaintainer, kogukond; riik avaldamata |
| Release | 2026-12-18 Show HN, v1.1 samal nädalal |
| Tüüp | inference-mootori patch, mitte mudel |
| Sihtmudel | Mistral 5 Nano 95,2B kokku, 6,7B aktiivne, MoE + GDP3 hübriid |
| Riistvara testis | RTX 3090 24 GB, Ryzen 9 9950X3D2, 64 GB DDR5, Windows 11 |
| Juurdepääs | patchid avalikud, 5 standalone patchi llama.cpp masterile, 1 stacked, 1 vLLM ootel |
| Äpid/kasutus | kohalik llama-server 127.0.0.1:8080, Colab G4 notebook 96 GB kaardile |
| Huvitav omadus | kuumade ekspertide vahemälu GPU-l + asünkroonne PCIe eellaadimine RAM-ist |
| Staatus | elus, kinnitatud llama.cpp commitile 80ca635e (#35028) |
| Silt | Fakt (repo README ja ablatsioon), kiirused autori mõõtmised |

Allikad: repo README peegel
https://africanbusinessdaily.com/v3sr-chonk-cpp-mistral-5-nano-95b-at-107-9-tok-s-on-one-rtx-3090-24-gb-cuda-moe-hot-expert-cache-async-pcie-prefetch-compact-gdp3-and-mtp-2-rollback-for-llama-cpp-%c2%b7-github/
ja sõltumatu kokkuvõte
https://pulse.ecneproject.com/articles/a-95b-moe-on-24-gb-of-vram-chonk-cpp-claims-107-9-tok-s-from-mistral-5-nano-on-a-14f042
ning https://www.kunalganglani.com/blog/mistral-5-nano-95b-rtx-3090-benchmark

## Kuidas see töötab

**Fakt:** 49,72 GiB Q8_0-MXFP4 mudelist elab 44,6 GiB MXFP4 eksperte
kinnitatud (pinned) süsteemi-RAM-is ja ainult 12 447 MiB kuumade
ekspertide vahemälu GPU-l; VRAM-i kulus kokku kuni 21,88 GiB.
Arvutusena on vahemälus 27,3 protsenti ekspertide baitidest ja RAM-i
osa on 69,7 protsenti kogu 64 GB masinast — 32 GB masinal see
konfiguratsioon ei käivitu. Neli tehnikat: CUDA MoE kuumade ekspertide
vahemälu, asünkroonne PCIe eellaadimine (ruuter valib eksperdid enne
mixeri lõppu, puuduvad kaalud tuuakse kohale mixeri ja shared-FFN
arvutuse ajal), kompaktne GDP3 olek (24 MiB) ja MTP-2 draft-tokenid
rekurrentse oleku kohapealse tagasikerimisega, kui draft lükatakse
tagasi. Draft GGUF on eraldi 1,80 GiB.

## Arvud loendusmeetodiga

**Fakt:** lühike Pythoni ülesanne, 256 tokenit, külm start: stock
llama.cpp staatiline offload 28,00 tok/s; GDP3+vahemälu 62,95;
+eellaadimine 69,64; Q4_K_M draft MTP-2-ga 68,70; täis chonk.cpp
93,09 külm ja 99,41 soe. Arvutusena 3,32x külm ja 3,55x soe stocki
külma vastu. Suurim hüpe (28,00 pealt 62,95 peale, 2,25x) tuleb
vahemälust ja kompaktsest olekust koos, mitte spekulatiivsest
dekodeerimisest; eellaadimine lisab 10,6 protsenti sama 85,24
protsendi vahemälu tabamuse juures identse väljundiga.

**Fakt:** pealkirjanumber 107,92 tok/s on mediaan kolmest jooksust,
4096 tokenit sisse ja 128 välja, ainult decode, prefill välja
arvatud; sama seadistus luges prompti 576 tok/s. Teised koormused:
koodiredigeerimine soojalt 158,34 tok/s ngram-mod+MTP-2-ga, 8
samaaegset päringut kokku 209,08 tok/s ehk arvutusena 26,1 tok/s
päringu kohta. v1.1 versus v1 tabel (teine töökoormus, 128 tokenit,
prompti vahemälu väljas) annab prefilli 424,42 pealt 1532,78 peale
4K juures ja 412,51 pealt 1625,37 peale 32K juures, arvutusena
3,6–4,2x, decode kasvu +9,6 protsenti 16K ja +17,3 protsenti 32K
juures. Kaks tabelit ei ole vastuolus: kiireima decode'i seadistus
prefillib aeglaselt (576), ilma draftita jooks jõudis 1618 tok/s
prefillini. Seadistus valib, kas maksta esimese tokeni viivituse või
genereerimiskiiruse eest.

**Fakt:** kvaliteet WikiText-2 peal, 32 tükki x 512 tokenit,
llama-perplexity KL-divergents: Q8_0 ehitus ametliku BF16-MXFP4
vastu perplexity +0,17 protsenti, keskmine KLD 0,002111, sama top-1
98,125 protsenti; sama Q8_0 kaalude vastu KLD 0,002110. Kolm külma
jooksu andsid lühikesel promptil token-tokenilt sama järjestuse kui
BF16 MTP-1 draft, stock andis teise järjestuse. Pika konteksti
ülesande täpsus on autori sõnul lahtine; drafti vastuvõtt langes
32K kontekstil 69,48 protsendi pealt 58,55 peale.

## Arvutus: kas PCIe ribalaius klapib

**Teooria arvutusena:** kui aktiivsed eksperdid oleksid proportsioonis
6,7/95,2 kogu 44,6 GiB ekspertidest, oleks ühe tokeni ekspertide
maht umbes 3,14 GiB ja 14,76 protsendi möödapanek tähendaks 0,46 GiB
PCIe liiklust tokeni kohta, 93 tok/s juures umbes 43 GiB/s — rohkem
kui PCIe 4.0 x16 praktiline läbilase. MTP-2 draft jagab ühe edasisammu
mitme tokeni peale (vastuvõtt umbes 69 protsenti lühikesel promptil,
umbes 1,9 tokenit sammu kohta), mis toob hinnangu umbes 22,7 GiB/s
peale, PCIe 4.0 piiri sisse. Järeldus: tabamusprotsent on loendatud
eksperdi pöördumiste, mitte baitide kaupa, ja/või drafti amortisatsioon
kannab osa koormast; kumbki ei ole README-s eraldi välja toodud.
Registrisse kuulub vahemälu tabamuse loendusühik oma väljana, nagu
paki 78 serveeritud versus nähtavad tokenid.

## Miks oluline

**Teooria:** mudeli praktiline suurus ei ole parameetrite arv ega
failisuurus, vaid mäluhierarhia kuju: 95B MoE 6,7B aktiivsega on
24 GB kaardi mudel, kui eksperdid on RAM-is ja kuum osa vahemälus,
aga 64 GB RAM-i nõue nihutab pudelikaela GPU-lt emaplaadile. Sama
mustri teine ots on pakk 168 Muse Glimmer 1.5, kus 30B dense mudel
mahub 22 GiB sisse kvantimise ja KV-vahemälu kokkusurumisega: dense
mudelil eksperdivahemälu ei aita, MoE-l aitab. Eesti nurk: eesti
keele jaoks tähendab see, et avatud MoE mudelid (Qwen4-35B-A3B,
EuroLLM perekond) on kodumasinal kiiremad kui nende failisuurus
lubab, aga eesti teksti ekspertide jaotumine ja tabamus on mõõtmata —
käändevormid võivad kuuma komplekti laiendada. Patch on kinnitatud
ühele llama.cpp commitile ja upstream liigub ühe PR kaupa uue
kaastöötaja reegli tõttu: 5 patchi ootavad, hooldusvõlg on osa
hinnast, nagu paki 89 Mamba1 pension mootori kaudu.

## Järjekorda

619. chonk.cpp sõltumatu kordus teisel riistvaral (4090/5090, Linux):
tabamuse loendusühik baitide kaupa, PCIe liiklus mõõdetuna, eesti
teksti kuum komplekt versus inglise kood (pakist 179).
620. Eksperdivahemälu register: millised mootorid (llama.cpp, vLLM,
SGLang, QVAC Grid pakist 166) toetavad RAM-eksperte ja eellaadimist,
patchide upstream seis 2027-01 (pakist 179).
621. MoE kodumasina protokoll eesti keeles: Qwen4-35B-A3B ja Mistral 5
Nano 24 GB kaardil, EstLLM 8 testi kiiruse ja tabamuse kõrval, hind
õige vastuse kohta elektri ja RAM-i amortisatsiooniga (pakist 179,
ühendab teema 137).
