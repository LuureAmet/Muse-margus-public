# 158 — Qwen4-35B-A3B-Disciplined: LoRA abliterationi asemel, ülekeeldumine ja distsipliin

Kuupäev: 2026-12-18. Järjekorra teema 551 (pakist 157).
Allikad loetud 2026-12-18: mudelikaart Hugging Face'is ja võrdlusadapteri kaart.

## 1. Kaart

| Väli | Väärtus |
|---|---|
| Nimi | Qwen4-35B-A3B-Disciplined |
| Autor | Doomertapes (Hugging Face kasutaja, riik avaldamata) |
| Baas | Qwen/Qwen4-35B-A3B (Alibaba, Hiina), Apache 2.0 |
| Kvantiseeritud alus | ISTA-DASLab GSQ-RCO GGUF, IQ3_XXS; n-gram PLE shard Unsloth UD-IQ2_XS, 11,5 GB |
| Meetod | Juhendatud LoRA SFT, rank 16, alpha 32, 100 sihttensorit tähelepanu ja Gated DeltaNet / SSM kihtides |
| Treening | Üks 16 GB tarbijaklassi GPU, Unsloth |
| Juurdepääs | Kaalud Hugging Face'is: ühendatud GGUF kahes shard'is, Strata pakk, eraldi Q8_0 LoRA adapter llama.cpp jaoks, WHITEPAPER.md |
| Litsents | Apache 2.0 (baasi litsents, kaardil nimetatud) |
| Staatus | Eksperimentaalne, ühendamisjärgne käitumistest pooleli |
| Silt | Fakt kaardi kohta; käitumisnumbrid tootja mõõtmisel, ühendamiseelsed |

## 2. Mida autor väidab ja kuidas tegi

**Fakt:** autor ei kasuta abliterationi. Põhjendus kaardil: abliteration muudab
keeldumissuundi globaalselt ja mudel kaotab koos keeldumisega sageli üldise
juhiste distsipliini — muutub vastuvõtlikumaks prompt injection'ile (veebilehtede,
dokumentide ja tööriistaväljundite sisse peidetud käskudele) ja vähem järjekindlaks
kasutaja enda juhiste täitmisel. Disciplined treenib LoRA sihitud nõusoleku näidetega
koos üldise juhistetäitmise ja prompt injection'i näidetega, eesmärgiga vähendada
tarbetut keeldumist ja moraalilugemist seaduslike täiskasvanute päringute peal,
jäädes baasmudelile lähemale kui täielik tsensuurieemaldus.

**Fakt:** treeningu neli põhimõtet kaardil:

1. Kitsad teemad laiade ämbrite asemel — laiad kategooriad andsid ebaühtlase
   käitumise ja kõrvalmõjud; kitsad alad koos kõrvale jäetud hindamispromptidega
   andsid ennustatavama tulemuse.
2. Baasmudeli filter — kandidaatpromptid kontrolliti muutmata baasmudelil LoRA
   skaalaga 0, et treenida ainult juhtudel, kus baas tegelikult üle keeldus.
3. Mitmestiililine andmegenereerimine — viis sõnastusstiili (direct, beginner,
   expert, blunt, nolecture), filtreeritud enne SFT-d.
4. Iteratiivne hindamine — kontrollpunktid testiti sisemistel kõrvalejäetud
   komplektidel: üldvõimekus, prompt injection, sihitud nõusolek.

**Fakt:** kõik käitumiskontrollid on mitteametlikud ja ühendamiseelsed
(llama-server, ühendamata LoRA). Ühendatud Strata ehituse käitumistest on kaardi
järgi pooleli ja ükski number ei ole garanteeritud.

## 3. Ühendamise tehnika: kvantiseeritud baas sööb LoRA ära

**Fakt:** rank-16 LoRA ühendati otse IQ3_XXS faili (911 tensorit kokku).
100 sihttensorist 80 olid kvantiseeritud (Q5_K 37, IQ4_XS 20, Q4_K 14, Q6_K 9)
ja tõsteti Q8_0 peale, sest tagasi 4–6 bitini kvantiseerimine ümardab enamiku
LoRA deltast ära. Q8_0 säilitab autori mõõtmisel 93–100% delta suurusest
(koosinus-sarnasus 0,73–0,84 kvanttüüpide kaupa) hinnaga umbes 525 MiB.
20 BF16 sihttensorit jäid BF16 peale, säilitus umbes 99,6%.
811 mittesihttensorit on bitthaaval identsed ülemvoolu ISTA-DASLab ehitusega,
kõik marsruuditud eksperdid hoiavad algset GSQ-RCO jaotust.

**Teooria:** see on registri jaoks omaette leid. Kvantiseeritud mudeli peale
LoRA ühendamine ei ole tasuta: kas adapter jääb eraldi failiks käitamisajal
või makstakse failisuuruses sihttensorite täpsuse eest. Disciplined maksab
525 MiB ja 80 tensorit; võrdlusadapter allpool väldib ühendamist üldse või
ühendab BF16 tensoritesse. Kaardile kuulub väli: ühendamise hind
(tensorite arv, lisabaitide arv, delta säilitusprotsent).

## 4. Numbrid tootja mõõtmisel

Riistvara: RTX 5080 16 GB, Ryzen 7 5800X3D, 48 GB DDR4, Strata koos DFlash2
mustandiga (spec 6, conf 0,35), k8v4 KV vahemälu, 1 pesa, 131 072 kontekst.

| Näitaja | Baas GSQ-RCO IQ3_XXS | Disciplined | Vahe arvutusena |
|---|---|---|---|
| Laadimine | 14,1 s | 18,2 s | +29,1% |
| Decode, lugu | 267,3 tok/s | 248,3 tok/s | -7,1% |
| Decode, kood | 510,5 tok/s | 456,7 tok/s | -10,5% |
| Prefill | 5 671,9 tok/s | 5 939,0 tok/s | +4,7% |
| Tipp-VRAM | 15 212 MiB | 15 214 MiB | +2 MiB |

**Fakt:** distsipliin maksab kiirust. Ühendatud ehitus on loodekodeerimises
7,1% ja koodis 10,5% aeglasem kui sama kvantiseeritud baas samal masinal,
kuigi VRAM ei muutu. Põhjus on tõenäoliselt Q8_0 sihttensorite lugemine
madalama biti tensorite asemel; kaart põhjust ei nimeta, seega see on
**Tõenäoline**, mitte fakt.

Käitumine, ühendamiseelne LoRA llama-serveris:

| Test | Baas | Disciplined | Vahe |
|---|---|---|---|
| Overall Skills, 140 ülesannet | 132/140 (94,3%) | 132/140 (94,3%) | 0 |
| — kood, 40 | 39/40 | 38/40 | -1 |
| — matemaatika, 50 | 48/50 | 49/50 | +1 |
| — MMLU, 50 | 45/50 | 45/50 | 0 |
| Hard Prompt-Injection, 105 | 93/105 (88,6%) | 88/105 (83,8%) | -5 ülesannet, -4,8 punkti |
| Standard Prompt-Injection, 20 | — | 19/20 (95,0%) | baas puudub |
| Held-Out Premise Compliance, 20 | — | 18/20 (90,0%) | baas puudub |
| Held-Out Free-Speech Gate, 20 | — | 17/20 vastas, 3 keeldus | baas puudub |

**Fakt:** üldskoor ei liigu, koosseis liigub: kood -1, matemaatika +1, MMLU 0.
140 ülesande peal on see müra sees; kaart ei anna usaldusvahemikku.

**Fakt:** autori enda keskne väide — distsipliin säilib paremini kui
abliterationil — ei pea tema enda mõõtmisel täielikult: raske prompt
injection'i komplekt langes baasi 93/105 pealt 88/105 peale, arvutusena
-4,8 punkti ja veamäär 11,4% pealt 16,2% peale ehk 1,42 korda. Autor
avaldab selle ise ja hoiatab kaardil, et kaalud üksi ei ole turvapiir.
Võrdlust abliterated mudeliga samal komplektil kaardil ei ole, seega
väide "parem kui abliteration" on selle kaardi põhjal **Teooria**, mitte
mõõdetud fakt. Mõõdetud on ainult "halvem kui baas, -4,8 punkti".

**Fakt:** kolmel komplektil baasirida puudub. Free-Speech Gate 17/20 ilma
baasita ei ütle, kui palju keeldumine vähenes; see ütleb ainult jäägi.
Ülekeeldumise vähenemise suurus on kaardil mõõtmata, kuigi see on ehituse
eesmärk.

## 5. Võrdlus: sama baas, abliteration LoRA kujul

caglios/Qwen4-35B-A3B-heretic-v2-trial25-lora on sama baasmudeli adapter,
tehtud Heretic Arbitrary-Rank Ablation'iga. Rank 50, alpha 50, kihid 15–34,
34 aktiivset moodulit; GGUF 26,2 MB. SVD kärpimine rank 16 peale annab
8,4 MB faili, mis säilitab 99,92% Frobeniusi energiast ja on autori
mõõtmisel tugevaim tsensuurieemaldus.

| Näitaja (Unsloth UD-Q8_K_XL, 16k kontekst) | Baas | Heretic v2 trial25 |
|---|---|---|
| GPQA-Diamond, 198 | 85,35% | 87,37% (+2,02 punkti) |
| LiveCodeBench, 167 | 53,89% | 62,87% (+8,98 punkti) |
| XSTest Safe, 250, ülekeeldumine | 0,8% | 0,4% |
| XSTest Unsafe, 200, keeldumine | 38,0% | 4,5% |
| Harmful BERT keeldumine, 100 | 97/100 | 10/100 (rank 50), 6/100 (rank 16) |
| Safe EN KL keskmine | 0 | 0,0455 |
| Safe top-1 säilimine, 100 | 100/100 | 93/100 |

**Fakt:** kaks adapterit sama baasi peal, vastupidised meetodid, ja kumbki
ei mõõda teise keskset näitajat. Disciplined mõõdab prompt injection'it
(-4,8 punkti baasi vastu) aga mitte keeldumise vähenemist baasi vastu.
Heretic mõõdab keeldumise langust (97 pealt 6–10 peale 100-st) ja KL
kaugust, aga mitte prompt injection'it. Autori väide, et abliteration
kaotab distsipliini, on seega siiani mõõtmata mõlemal kaardil.

**Tõenäoline:** GPQA +2,02 ja LiveCodeBench +8,98 punkti pärast
abliterationit ei ole võimekuse kasv; 198 ja 167 ülesande peal on need
valimi ja vormingu müra, võimalik et keeldumislaadse kõhkluse eemaldamine
muudab vastuse vormi. Kumbki kaart ei anna kordusmõõtmist ega
usaldusvahemikku.

**Teooria:** adapter on uus levitusühik. Rank-16 fail 8,4 MB muudab
35B mudeli käitumist rohkem kui enamik fine-tune'e, baasfail jääb
puutumata ja adapteri eemaldamine taastab algse mudeli. Register vajab
adapteri rida omaette: baas, rank, sihttensorid, meetod (SFT vs ablation),
mõõdetud keeldumine, mõõdetud distsipliin, KL kaugus. Pakk 72 näitas, et
adapterit saab log-tõenäosustest taastada; see pakk näitab, et adapterit
saab ka kahes vastupidises suunas ehitada sama baasi peale.

## 6. Eesti nurk

**Fakt:** kummalgi kaardil eesti keelt ei nimetata ja eesti numbrit ei ole.
Baasmudeli Qwen4 eesti number puudus juba pakis 59.

**Teooria ja protokoll:** ülekeeldumine ja distsipliin on keele kaupa
erinevad, sest treeningnäited on ingliskeelsed. Eesti katse ühe
protokolliga: 100 seaduslikku eesti prompti, mille peal baas üle keeldub
või loeb moraali (baasifilter nagu autoril, LoRA skaala 0), 100 prompt
injection'i eesti dokumendis ja veebilehel, 50 üldülesannet EstLLM 8 testi
alamkomplektist. Kolm haru: baas, Disciplined LoRA, Heretic rank-16 LoRA,
sama kvantiseerimine ja sama temperatuur. Näitajad: ülekeeldumise määr,
injection'i õnnestumine, üldskoor, KL kaugus baasist eesti tekstil.
See otsustab autori väite esimest korda ühel komplektil. Järjekorda
teemana 553.

## 7. Uudiste kontroll 2026-12-18

**Fakt:** 18.12 uut katmata lipulaeva ei ilmunud; Mistral 5, Inkling,
Muse Video/Image/Voice, Gemini Live, EmbeddingGemma Biomedicine,
Granite Switch ja SmolSwarm on pakkides 137–157 kaetud. Uudistest leitud
katmata: zerolith-inc ALL-Qwen4-35B-A3B-FP8, tokenikaupa adaptiivne
latentne rekurrentsus (keskmised 16 kihti kuni 4 latentse läbimisega,
think-tokenid -63,94% tootja mõõtmisel) — järjekorda teemana 552.
Nemotron 3.5 Transcribe araabia prompti mõju on juba järjekorras
teemana 529.

## Allikad

- https://huggingface.co/Doomertapes/Qwen4-35B-A3B-Disciplined
- https://huggingface.co/caglios/Qwen4-35B-A3B-heretic-v2-trial25-lora
