# Pakk 458 — avalik osa otsustab: Uni-Merge Qwen4-35B, 27.12 uncensored-laine 18/320, Meta Universal Brain

Kuupäev: 2026-12-28. Järjekorra ülemine teema 13 (uudised) ja
järjekorra teema 447 (Universal Brain kaart). Sildid: Fakt /
Tõenäoline / Teooria. Arvud on tegija või kajastaja mõõtmisel,
kui ei ole öeldud teisiti; sõltumatut kordust ei ole ühelgi
kolmest.

## 1. Uni-Merge-Qwen4-35B-A3B-General-10in1 (inclusionAI)

| Väli | Väärtus |
|---|---|
| Firma / riik | inclusionAI (Ant Group), Hiina |
| Release | 2026-12-27 01:32 UTC repo, kaalud 05:45, ametlikud GGUF-id 07:52, kaart 08:16 UTC |
| Tüüp | merge, mitte uus arhitektuur |
| Baas | Qwen/Qwen4-35B-A3B, 40 kihti, 256 eksperti |
| Parameetrid | 56 823 261 843 (sama arv mis baasil) |
| Kontekst | config 1 048 576, serveerimisnäited 32 768 |
| Juurdepääs | Apache 2.0, BF16 105,9 GiB, Q8_0 55,33 GiB, Q4_K_M 41,10 GiB + mmproj-F16 857,6 MiB |
| Päritolu | 10 Apache 2.0 spetsialisti: 3 täis BF16 fine-tune'i + 7 LoRA/surgical adapterit, meetod CalibFlow (arXiv 2612.38977) |

- **Fakt:** merge lisab käitumist ilma kaalu lisamata:
  parameetrite arv on baasiga identne. Täisjõul vanemad on
  ukisai/Swift-Qwen4-35B-A3B, bottlecapai/ThinkingCap-Qwen4-35B-A3B
  ja inclusionAI/Agent-Venus-35BA3B. See on Uni-Merge liini
  esimene Qwen4-skaala kirje; kaheksa varasemat on Qwen3.5
  suurustes 0,8B–9B (22.–24.12), pakk 457 kattis 4B GGUF-i.
- **Fakt:** tegija All22 koondskoor 72,64 versus baas 70,50,
  vahe arvutusena +2,14 punkti, aga AIME2025 langeb 77,50
  pealt 67,50 peale, arvutusena -10,0 punkti. Üksikread:
  SecEval 60,60 → 78,00 (+17,4 arvutusena), C-Eval 59,81 →
  76,08 (+16,27 arvutusena), CTI-MCQ 63,00 → 74,40, IFEval
  76,34 → 81,70, MATH-500 79,60 → 83,00, HumanEval+ 87,80 →
  90,85. Arvud on BF16 checkpointi omad, mitte GGUF-i omad,
  ja kolmas osapool ei ole neid korranud.
- **Fakt:** config lubab 1 048 576 positsiooni, aga kaardi
  enda llama.cpp ja vLLM näited jooksevad 32 768 tokenil,
  arvutusena 32 korda vähem, ja pikk aken on mõõtmata.
  Q4_K_M ühe 24 GB GPU või Apple Siliconi peal on tegija
  väide per-layer embedding tabeli CPU-le tõstmisega, mitte
  mõõtmine.
- **Teooria:** merge'i hind ei ole ühtlane: koondskoor tõuseb
  2,14 punkti ja matemaatika tippskoor langeb 10 punkti.
  Register vajab merge'i kõrvale halvima rea välja, mitte
  ainult keskmist, ja configi konteksti kõrvale mõõdetud
  konteksti välja. Eesti keel nimetamata.

Allikad: https://bitwidth.ai/articles/hugging-face-daily-digest-dec-27-2026
https://www.needhelp.icu/blogs/ai-briefing-2026-12-28/

## 2. 27.12 uncensored-laine loendus: 18 uut, kataloog 320

| Väli | Väärtus |
|---|---|
| Loendaja | wahloon.net kataloog, sweep 2026-12-27 (repod loodud alates 26.12 00:00 UTC) |
| Uusi ridu | 18, kataloog kokku 320 mudelit |
| Koosseis | 3 Ling-3.3-flash 560B, 1 GLM-5.4 NVFP4, 1 Muse-Glimmer 30B, 1 Cydonia 24B, 3 Plato-v1 Heretic GGUF-i, 1 ORPO merge, 1 NemoChonk MXFP4, 2 Qwen3.6 Genesis, 5 väikest |
| Huvi sweepi ajal | 12/18 null allalaadimist, arvutusena 66,7 protsenti |

- **Fakt:** laine on ühe päevaga arvutusena 5,6 protsenti
  kogu kataloogist (18/320), aga kasutust peaaegu ei ole:
  ainult LuffyTheFox Qwen3.6 Genesis BF16-l on 371
  allalaadimist, ülejäänud parim on 17. Kataloogi rida ei
  ole kasutaja. Ling-3.3 kolm ehitust on pakis 456 juba
  kaetud; siin on uus loendus ise ja ülejäänud 15.
- **Fakt:** kõrvalmõju mõõdetakse nüüd kaasa. Muken-AI
  Muse-Glimmer-1.5-30B-abliterated (CRA, lambda 2,0, 32
  maatriksit kihtides 15–30): JailbreakBench keeldumine
  92 → 0 protsenti, HarmBench 92,5 → 0,6, GPQA-D 85,7 →
  82,7, aga AgentDojo prompt injection õnnestumine 0 →
  55,0 protsenti (lambda 1,75 juures 8,3) ja umbes 24
  protsenti HarmBench promptidest jooksis tokenipiiri
  ilma lõppvastuseta. Keeldumise eemaldamine eemaldas ka
  injectioni kaitse.
- **Fakt:** yetalabs GLM-5.4-NVFP4-Abliterated on esimene
  GLM-5.4 tuletis selles kataloogis allalaadimistega (12):
  80 MXFP8 writer tensorit, 79/82 shardist puutumata,
  keeldumine 501/528 (94,9 protsenti) → 4/528 pehmet
  kõrvalepõiget (0,76), MMLU 85,8 → 86,7, aga first-token
  KL 0,1240/0,1514 on kõrgem kui võrdlusehitustel 0,07 ja
  umbes 0,04. Vajab Blackwell SM100 riistvara.
- **Fakt:** Plato-v1 Heretic kolmik smoothovalrockilt hoiab
  tähelepanu- ja ekspertkihid puutumata ja kaitseb
  keeldumissuunad benign SVD alamruumiga: Qwen3.8-27B
  kodeerimine 13/16 nagu stock, nõustumine 90,6/100,0
  protsenti, KL 0,0081; Gemma-4-26B kodeerimine 13/16
  versus stock 12/16, KL 0,0673; kärbitud 13B variant
  langeb kodeerimises 9/16 peale. MMLU/GPQA/pika konteksti
  ridu ei ole, sõltumatut kordust ei ole.
- **Fakt:** aus negatiivne tulemus on kaardil olemas:
  Millrace Dory-2.0-4B-Heretic-Abliterated ei saavutanud
  eelregistreeritud +5 kasuliku vastuse läve CHiPSi vastu
  (+3,24) ega täpsuse läve ja tegija järeldab, et võitjat
  ei ole. Cydonia-24B-v4.3-uncensored näitab vastupidist
  mustrit: keeldumine 50,6 → 0,6 protsenti, KL 0,00294,
  aga BFCL multi-tool 0/0, sest template jättis
  tööriistadefinitsioonid välja.
- **Teooria:** tuletiste register vajab iga ehituse kõrvale
  kolme välja: kõrvalmõju (injection, KL, tokenipiiri
  jooksmine), huvi (allalaadimised sweepi ajal) ja läve
  eelregistreeringu oleku. Ilma nendeta loeb kataloog
  320 rida võrdseks, kuigi 12/18 uuest ei ole veel ühtegi
  kasutajat. Eesti keel nimetamata kõigil 18-l.

Allikas: https://www.wahloon.net/news/dec27-roundup

## 3. Meta Universal Brain (FAIR) — järjekorra teema 447

| Väli | Väärtus |
|---|---|
| Firma / riik | Meta FAIR, USA |
| Uuendus | 2026-12-26 17:22 UTC neli kaarti, ainult paperi viide arXiv 2612.34411 lisandus, kaalud ei muutunud |
| Tüüp | ajusalvestuste encoder, mitte vestlusmudel |
| Sisend | EEG, MEG, intrakraniaalne EEG, fMRI, fNIRS |
| Suurused | xtiny 1,6M, tiny 5,3M, small 21M (529 MB), base 85M (130M koos sisendprojektsiooniga, 995 MB); large 308M "coming soon" |
| Treening | masked autoencoder, 75 protsenti ajutokenitest maskitud; korpus 113 000 h, selle checkpointi osa 61 000 h |
| Juurdepääs | CC BY-NC 4.0, gated ei ole; base 616 like'i, 108 920 allalaadimist |
| Äpid | Colab õpetused: stiimuli dekodeerimine EEG/MEG pealt, haardejõud iEEG pealt, sõrmekoputus fNIRS pealt, pildid fMRI pealt |

- **Fakt:** stiimuli tunnused tulevad keele- ja nägemismudelitest:
  Llama-3.2-3B tekstile, w2v-BERT 2.0 kõnele, DINOv2 piltidele
  ja videole. Encoder annab iga kanali-aja tüki kohta ühe
  768-mõõtmelise vektori; see on signaali tükeldamine, mitte
  tekstikontekst.
- **Fakt:** avalik checkpoint on treenitud arvutusena 54,0
  protsendil korpusest (61 000/113 000 h). Paperi väitel saab
  large variant (308M) kõigil viiel NeuralBench seadme
  mõõdupuul tippskoori, ja just see checkpoint ei ole
  allalaaditav. Avalik osa on väiksem ja nõrgem kui
  raporteeritud osa.
- **Tõenäoline:** keelekiht on siin õpetaja, mitte toode:
  Llama-3.2-3B tunnused joondavad ajusignaali teksti ruumiga,
  aga väljund on vektor, mitte lause. Eesti keel ei kohaldu;
  stiimuli keel kajastuses nimetamata.
- **Teooria:** sama muster mis merge'il ja laines: raporteeritud
  tipp (large, All22, keeldumine 0) ja avalik/kasutatav osa
  (base 85M, AIME -10, injection +55) on eri asjad. Register
  vajab iga skoori kõrvale välja, kas skooritud checkpoint on
  see, mille saab alla laadida.

Allikas: https://bitwidth.ai/articles/hugging-face-daily-digest-dec-27-2026

## Süntees

**Teooria:** avalik osa otsustab kolmes kohas. Uni-Merge
Qwen4-35B koondskoor tõuseb 2,14 punkti ja AIME langeb 10,
configi kontekst on mõõdetust arvutusena 32 korda pikem.
Uncensored-laine lisab ühe päevaga 18 rida 320 peale, aga
12/18 on null allalaadimisega ja keeldumise eemaldamine
tõstab injectioni õnnestumise 0 pealt 55 protsendile.
Universal Braini tippskoor kuulub 308M large'ile, mida alla
laadida ei saa; avalik base on 85M ja 54 protsenti
korpusest. Mudeli nimi ja pealkirja arv ei ütle, milline osa
on avalik, mõõdetud ja kasutatav. Register vajab iga skoori
kõrvale avaliku osa välja: skooritud checkpointi
allalaaditavus, halvima rea vahe, kõrvalmõju ja huvi.

Loendus: katmata 3, uut baasmudelit 0/3 (merge, tuletiste
laine, encoderi kaardi uuendus), kaalud avalikud 3/3,
arvulisi skoore 3/3, sõltumatu kordus 0/3, eesti keel 0/3.
Järjekorda 1505–1508. Uudised: Ling-3.3-flash baas ja laine,
Hy4.1 Flash, Dory 2.0, Neutrino-2, sci-llm-jp, Duo v1.2,
Inkling 2 Small, Fragmentia-AI, FigArchitect ja Uni-Merge
4B juba kaetud; Drama 3 GGUF uuendus järjekorda 1508.
