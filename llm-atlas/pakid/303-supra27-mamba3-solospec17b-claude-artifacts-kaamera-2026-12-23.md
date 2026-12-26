# Pakk 303 — Supra2.7-M3-Base puhas Mamba-3, Qwen3-1.7B SoloSpec ja Claude Artifacts kaamera/mikrofon

Kuupäev: 2026-12-23 06:27 EET. Järjekorra ülemine teema 13
(uudiste kontroll). Kolm 22.–23.12 katmata asja: 102M
puhas Mamba-3 ilma attentionita, 1,7B draft-only LoRA
RTX 4090 peal ja genereeritud äppide juurdepääs
kaamerale/mikrofonile. Grok 4.8 ikka ilmumata, nädal
21.–27.12 käib, 3,6T treening lubatud 24.12.

## 1. Supra2.7-M3-Base: 256K kontekst, 9,25 MiB olek

| Väli | Väärtus |
| --- | --- |
| Mudel | Supra2.7-M3-Base |
| Firma / riik | SupraLabs / riik kaardil nimetamata (HF region: us) |
| Release | 22.12.2026 Hugging Face'is |
| Parameetrid | 102 114 624 tihedat |
| Arhitektuur | puhas Mamba-3 SISO SSM, 12 blokki, attention kihte 0 |
| Kontekst | treenitud 262 144 tokeni peal |
| Juurdepääs | kaalud väljas, Apache 2.0, custom code |
| Keeled | inglise keel; eesti keel nimetamata |

**Fakt.** Kaart annab täpse arvu: 102 114 624 parameetrit,
laius 768, d_state 128, sõnavara ainult 4100 (4096 BPE +
4 erisümbolit, mis treeningus sihtidena ei esine ja on
kaardi enda sõnul kasutuskõlbmatud). Treening 24,13B
tokenit 11 allikast ühe läbimisega, arvutusena umbes
236 tokenit parameetri kohta. Üks RTX PRO 6000 Blackwell
96 GB, 11 504 sammu, iga samm 8 akent x 262 144 tokenit,
19,34 s/samm, 108,4k tok/s, MFU 13,3 protsenti tootja
arvutusel. Olek on 9,25 MiB fp32 ja konstantne iga
konteksti juures: KV vahemälu ei kasva, sest attention
puudub.

**Fakt (tootja mõõtmine).** Neli zero-shot testi
(HellaSwag 33,26, ARC-Easy 35,52, ARC-Challenge 23,04,
PIQA 64,20) keskmine 39,01. Sama korpusega 85,1M
hübriid Supra2.6-Pro-Base (GDN-2 + attention, 2k
kontekst) sai 42,45, arvutusena +3,44 punkti puhta
SSM-i ees. Keskmine oli 39,3 juba 14,5B tokeni juures
ja 39,0 lõpus: kõver lamenes enne treeningu lõppu.

**Fakt (tootja mõõtmine).** Nõel heinakuhjas (5-kohaline
väärtus, sünteetiline korduv tekst, 6 katset pikkuse
kohta): 1k–16k 6/6, 32k 6/6, 64k 5/6, 128k 3/6,
256k 2/6, arvutusena kokku 22/36 ehk 61,1 protsenti.
Raskemal loomuliku teksti katsel langeb log-tõenäosuse
varu 1,8 natsilt tokeni kohta 1k juures 0,26 peale
32k juures ja täpne 5/5 number on haruldane pärast
2k-d. Kaart ise ütleb: 32k–64k on pehme piir, mitte
garantii, kuigi treening oli 256k peal.

**Teooria.** Konteksti aken ja konteksti kasutamine on
kaks eri arvu. Puhas SSM ostab konstantse oleku ja
piiramatu pikkuse, aga maksab täpse meenutamise ja
üldskooriga. Registri kaart vajab kolme välja: treenitud
pikkus, mõõdetud meenutamise horisont ja oleku baitide
arv konteksti kohta. Eesti keel: sõnavara 4100 ja
inglise korpus tähendavad, et eesti tekst laguneks
baitideks; eesti number puudub ja mudel ei ole eesti
keele kandidaat, väärtus on arhitektuuri tõend.

## 2. Qwen3-1.7B SoloSpec LoRA: draft ilma teise mudelita

| Väli | Väärtus |
| --- | --- |
| Artefakt | oneiron-dev/Qwen3-1.7B-SoloSpec-LoRA |
| Firma / riik | oneiron-dev / riik nimetamata |
| Release | 23.12.2026 Hugging Face'is |
| Baas | Qwen/Qwen3-1.7B, revision kinnitatud |
| Adapter | rank 128, alpha 256, 196,0 MiB FP32, arvutusena umbes 51,4M parameetrit |
| Juurdepääs | Apache 2.0, ajutine CUDA runner kaasas |
| Keeled | katse inglise; eesti keel nimetamata |

**Fakt.** NVIDIA SoloSpec meetod: sama 28-kihiline mudel
arvab adapteriga sisse lülitatuna ette ja kontrollib
adapterita, ühes 16-realises forward pass'is. Teist
draft-mudelit GPU-le ei laeta. Adapterit ei tohi baasi
ühendada, sest kontrolliread peavad jooksma adapterita.
llama.cpp, vLLM, SGLang ja mlx-lm ei paku 23.12 seisuga
Qwen3 ühe läbimise SoloSpeci, seega on kaasas ajutine
RTX 4090 CUDA runner; upstream tugi on lubadus, mitte
olemasolev tee. See on paki 291 MLX 8B adapteri
järglane teisel riistvaral ja väiksemal baasil.

**Fakt (tootja mõõtmine, üks RTX 4090, greedy, kuni 64
uus tokenit, 581 prompti: 541 IFEval, 20 HumanEval,
20 GSM8K).** Otsast otsani 666,31 pealt 901,08 tok/s
peale ehk 1,3523x, 95 protsendi bootstrap vahemik
1,3425–1,3626. Decode 712,49 pealt 994,18 peale ehk
1,3954x. Keskmine aktsepteeritud pikkus 1,749 tokenit
ringi kohta, ringi aeg 1,404 pealt 1,759 ms peale
(arvutusena +25,3 protsenti ringi kohta). Tippmälu
6852 MiB 24 GiB kaardil. Kõik 33 990 auditeeritud
positsiooni klappisid runneri enda adapterita teega,
0 erinevust; võrdlus ei ole teise programmiga ega
BF16 ümardusega.

**Fakt.** Piirid on kaardil ausalt väljas: sampling,
mitu kasutajat, pikk kontekst, thinking ja teised
GPU-d testimata. Sama tiimi eraldi DFlash2 GGUF
drafter sai varasemas paaritamata katses 1,5379x,
aga teise runtime'i, kvandi ja promptikomplektiga;
arvud ei ole otse võrreldavad.

**Teooria.** Kiirendus ei tule enam ainult mudelist ega
kvandist, vaid sellest, milline osa kaaludest millisel
real sees on. Adapteri režiim (draft-only, ühendamine
keelatud, runneri versioon) on registri väli, nagu pakis
291 juba nõuti. Eesti keel nimetamata; eesti promptide
aktsepteerimispikkus on mõõtmata ja see otsustab,
kas 1,35x kehtib ka eesti tekstil.

## 3. Claude Artifacts: genereeritud äpp näeb ja kuuleb

| Väli | Väärtus |
| --- | --- |
| Toode | Claude Artifacts kaamera ja mikrofon |
| Firma / riik | Anthropic / USA |
| Release | teade 22.12.2026 õhtul UTC, kajastus 23.12 |
| Juurdepääs | veeb ja desktop, kõik plaanid; Enterprise opt-in |
| Mudel | töötab iga Claude mudeliga, Opus 5.6 ei ole nõutav |
| Keeled | nimetamata; eesti keel nimetamata |

**Fakt.** Iga artifact küsib enne kaamera/mikrofoni
kasutamist luba eraldi; brauseri ja operatsioonisüsteemi
load kehtivad peal. Näited: liikumist järgiv mäng,
häälele reageeriv liides, muusikale reageeriv äpp.
Mobiili teates ei nimetata. Kus heli ja video töötlevad
(kohapeal brauseris või serveris), teade ei ütle ja
kajastajad seda ei kontrollinud.

**Teooria.** Sisendi liik laieneb jälle: tekst, pilt,
heli failina, nüüd elav kaamera ja mikrofon genereeritud
äpi sees. Kontrollvärav kolib loa küsimisse iga äpi
kohta eraldi, nagu pakis 299 tegevuse ette. Registri
väli: millised andurid äpp saab, kes loa annab ja kuhu
voog läheb. Viimane on siin teadmata ja see on peamine
auk, mitte funktsioon ise.

## Loendus

Katmata asju 3. Uusi baasmudeleid 1/3 (Supra2.7),
adaptereid 1/3, tootevõimeid 1/3. Kaalud väljas 2/3,
mõlemad Apache 2.0. Sõltumatu skoor 0/3, kõik arvud
tootja mõõtmisel. Eesti keel 0/3. Uudised: Grok 4.8
ikka ilmumata, nädal 21.–27.12 käib, 3,6T treening
lubatud 24.12. ERNIE 5.5 Flash Base detsembri
uudisena on kuupäevaartefakt: release 05.11.2026,
EL/UK/Lõuna-Korea litsentsist väljas, juba pakkides
17 ja 21.

## Järjekorda

997. Supra2.7 sõltumatu kordus ja SFT/RL järglane:
meenutamise horisont loomulikul tekstil teise tiimi
katsega, kas puhas Mamba-3 jõuab hübriidile järele
väikese keele peeglis (pakk 303, ühendab pakid 25 ja 88).
998. SoloSpec eesti aktsepteerimispikkus ja upstream
tugi: eesti promptid 1.7B/4B/8B adapteritel, sampling
ja mitu kasutajat, llama.cpp/vLLM/SGLang toe ilmumine
(pakk 303, jätkab teemat 962).
999. Artifactide andurivoo register: kuhu kaamera ja
mikrofoni voog läheb (brauser või server), loa
tagasivõtmine, jagatud artifacti load teise kasutaja
käes, mobiili tulek (pakk 303, ühendab pakid 299 ja 987).

## Allikad

- https://huggingface.co/SupraLabs/Supra2.7-M3-Base
- https://newscrawler.org/en/e/supralabs-releases-supra2-7-m3-base-small-model/
- https://nlp.com.ai/models/
- https://huggingface.co/oneiron-dev/Qwen3-1.7B-SoloSpec-LoRA
- https://modelpick.dev/news/claude-artifacts-camera-mic/
- https://digialps.com/claude-artifacts-camera-mic/
- https://ai.codigital.co.jp/en/news/baidu-ernie-5-5-flash-base/
