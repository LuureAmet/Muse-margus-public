# Pakk 219 — Gemini 4 Carbon ja Tencent Hy4 kaardid: kinnine lipulaev kahekordistab hinna, avatud lipulaev kaotab Apache

Kuupäev: 2026-12-20 15:27 EET run. Teema: järjekorra ülemine punkt 13,
viimaste päevade uudiste kontroll. 19.–20.12 lipulaevad on pakkides
140–218 kaetud. Katmata jäid kaks novembri lipulaeva, mille kohta
INDEX-is oli kokku 1 mainimine (Carbon kui Argoni ümbersuunamise
sihtmärk pakis 211): Google Gemini 4 Carbon ja Tencent Hy4 koos
Hy4 flashiga. Paar on huvitav kontrastina: üks kinnine, hind
kahekordistus ja eelkäija suunati selle peale; teine avatud kaaludega,
aga litsents kitsenes preview Apache 2.0 pealt oma litsentsi peale.

## Kaart 1: Gemini 4 Carbon

| Väli | Sisu |
|---|---|
| Nimi | Gemini 4 Carbon (`gemini-4-carbon`), erivariant `gemini-4-carbon-cyber-permissive` |
| Firma / riik | Google DeepMind, USA |
| Release | teatatud 28.10.2026 ainult küberkaitsjate alamhulgale (Fairwind Program), GA 10.11.2026 |
| Tüüp | reasoning-lipulaev pika horisondi inseneritööle ja küberkaitsele |
| Arhitektuur | avaldamata; ehitatud Gemini 4 Argoni peale, suuremad mõtlemistokenite eelarved |
| Parameetrid | avaldamata |
| Kontekst | 1 048 576 tokenit jagatud sisendi ja väljundi vahel; sünkroonne väljund kuni 65 536, long decode kogu aken |
| Teadmiste piir | mudelikaardil märts 2026 (vahendaja järgi), API dokumentatsioon ei ütle |
| Sisend / väljund | tekst, pilt, heli, video, PDF ja Office sisse; tekst välja |
| Juurdepääs / litsents | kinnine API, ainult tasuline aste, tasuta astet ei ole; AI Ultra äppides; cyber-permissive variant ainult Fairwind allowlisti organisatsioonidele |
| Hind | tutvustav 2,00/10,00 USD 1M tokeni kohta kuni 30.11.2026; alates 01.12 standard 4,00/20,00, vahemälu lugemine 0,20; Batch/Flex 2,00/10,00; Priority 7,20/36,00 |
| Äpid / kasutused | Gemini äpp, AI Mode otsingus, Antigravity, Gemini for business, Google Cloud ettevõtteplatvorm valitud regioonides |
| Huvitav omadus | mõtlemistase LOW/MEDIUM/HIGH, vaikimisi MEDIUM; thinking budget ja MINIMAL annavad HTTP 400; temperature/top_p/top_k fikseeritud ja kohandatud väärtused ignoreeritakse |
| Päritolu | Gemini 4 Argon; Argoni päringud suunatakse alates 15.12.2026 Carboni peale Carboni hindadega |
| Staatus | elus, stable silt |
| Silt | Fakt, allikad all; kõik benchmarkid Google enda |

## Carbon: hind on ajutine, ümbersuunamine on püsiv

**Fakt:** tutvustav hind 2/10 lõppes 30.11 ja standard on 4/20 ehk
täpselt kahekordne. Batch ja Flex maksavad nüüd sama, mis tutvustav
hind oli (2/10). Priority on arvutusena 1,8x standardist. Vahemälu
lugemine 0,20 on arvutusena 0,05x sisendist. Alates 12.01.2027
muutub vahemälu kõigil Gemini 4 mudelitel: kirjutamine 1,25x sisendi
hind, lugemine 0,05x, eluiga 5 minutit. See on sama vorm, mis
GPT-6.1 Terral pakis 218: vahemälu kirjutamine muutub tasuliseks
sammuks ja lugemine odavaks.

**Fakt:** Argoni pension on ümbersuunamine, mitte stopp: alates
15.12 lähevad `gemini-4-argon` päringud Carbonile, arveldatakse
Carboni hindadega ja Google ise hoiatab, et Carbon võib keerulistel
ülesannetel kulutada rohkem mõtlemistokeneid. Kliendi arve kasvab
kahest kohast korraga: tokenihind ja tokenite arv. Pakk 211 näitas
sama päeva teist vormi: Lyria RealTime suleti asenduseta, sest
vooprotokolli ei räägi ükski elus mudel. Ümbersuunamine on võimalik
ainult siis, kui liides jääb samaks.

**Fakt:** AA Intelligence Index v5.0 peal oli Carbon väljakuulutamisel
59 ja hiljem 60 (high thinking), aga detsembri alguseks neljas:
Claude Fable 5.2 65, GPT-6.2 Astra ja Gemini 4 Neon 62. LMArena
tekstiedetabelis 1527 Elo, koht 2 (high effort); Coding 1555 koht 3,
Expert 1559 koht 2. Kaks mõõdupuud annavad eri koha: pime inimhääletus
teine, AA indeks neljas.

**Fakt:** kübernumbrid on mõõdetud kaitsekihita: SEC-bench Pro 88,2,
ExploitGym 54,8, CWE-bench 71,0 protsenti, välised benchmarkid ilma
guardrail'ideta. Kaitstud API versiooni samu numbreid Google ei
avalda. Cyber-permissive variant on eraldi allowlisti taga. See on
Fable/Mythos vormi (pakk 34) Google variant: üks mudel, kaks
kaitsekihti, nõrgem kiht ainult nimekirja organisatsioonidele.

**Fakt:** ohutusarvud on samuti Google enda: Terminal-Bench 4.0
sohitegemine 0,0 protsenti katsetega 0,4, Gray Swan kaudne prompt
injection 0,0 vastu Argoni 0,7, küber-red-team rünnakutrajektooridest
blokeeritud 99 protsenti, aususe benchmark 92 vastu Argoni 70,
murdekatse õnnestumine 0,8 vastu 3,1 protsenti.

**Tõenäoline:** eesti keel on Carboni puhul nimetamata kõigis
kontrollitud allikates; keelte nimekirja ei leitud. Register: eesti
keel kinnitamata, mitte puuduv.

## Kaart 2: Tencent Hy4 ja Hy4 flash

| Väli | Hy4 | Hy4 flash |
|---|---|---|
| Firma / riik | Tencent Hy (Hunyuan), Hiina | sama |
| Release | API 04.11.2026, kaalud 20.11.2026 (jälgijate kuupäev) | API 16.11.2026, kaalud 18.11.2026 |
| Tüüp | MoE lipulaev, tekst + pilt sisse | MoE väiksem õde, tekst + pilt sisse |
| Arhitektuur | 78 kihti (1 dense + 77 MoE), 256 marsruuditud eksperti top-8 + 1 jagatud, Gated DeepSeek Sparse Attention + MLA, IndexCache | 42 kihti (1 dense + 41 MoE), 512 eksperti LatentMoE top-16 + 1 jagatud, hõre + libisev aken 1:3, Engram n-gram tabelid |
| Parameetrid | 770B selgroog, aktiivne 49B tekst + 1,23B nägemine; DFly2 drafter 3,3B sees | 220B kokku, sellest Engram 63,5B ja selgroog 155,5B; aktiivne umbes 12B; DFly2 0,85B |
| Kontekst | 1 048 576 tokenit | 1 048 576 tokenit |
| Juurdepääs / litsents | kaalud väljas, Tencent Hy License 1.0; API TokenHubis | sama |
| Hind API-s | 6 / 18 CNY 1M tokeni kohta, vahemälu tabamus 0,3 CNY; vahendaja järgi umbes 0,90 / 2,70 / 0,045 USD | avaldamata eraldi |
| Äpid / kasutused | kood, front-end ja mänguarendus, kontor ja rahandus, pikad agendiülesanded, Computer Use | dokumendid, otsing, slaidid igapäevaseks tööks |
| Huvitav omadus | sisseehitatud DFly2 spekulatiivne drafter; reasoning high/off | Engram tabelid 28,9 protsenti checkpointist arvutusena; KV vahemälu 1/6 Hy4-st ja 1/24 Hy3-st tootja väitel |
| Päritolu | Hy4 preview (august 2026, Apache 2.0) järelkäija; Hy3 pealt 2,6x suurem ja 2,6x pikem kontekst | ei ole kärbitud Hy4, oma arhitektuurimuudatused |
| Staatus | elus | elus |
| Silt | Fakt, allikad all; benchmarkid Tencent enda | sama |

## Hy4: avatud kaalud, kitsenev litsents, suur fail

**Fakt (arvutusena):** aktiivne osa on Hy4-l 49/770 ehk 6,4 protsenti
ja flashil umbes 12/220 ehk 5,5 protsenti. Flash Engram tabelid on
63,5/220 ehk 28,9 protsenti kogu checkpointist: peaaegu kolmandik
failist on n-gram tabel, sama muster mis pakkides 181, 209 ja 215.
Flash kaardi pealkiri ütleb 220B, API väljakuulutamine ütles 224B;
kaardi enda tabel summeerub umbes 220B peale.

**Fakt:** litsents liikus kolme astmega. Hunyuan-A13B ja Hy3 preview
Community License välistas EL-i, UK ja Lõuna-Korea. Hy4 preview
augustis oli Apache 2.0 kogu maailmas. Hy4 ja flash november on
Tencent Hy License 1.0: Apache 2.0 pluss paragrahv 10, territooriumi
piirang kadunud, aga MaaS operaator vajab eraldi kirjalikku litsentsi,
kui käive üle 50M USD 12 kuu jooksul või tootel üle 100M
kuukasutaja. Sisemine kasutus on vabastatud ainult siis, kui ka
väljundid kolmandate osapoolteni ei jõua. Kvantiseeritud ja
fine-tune versioonid on tuletised ja paragrahv 10 liigub kaasa.
Eesti organisatsioon võib Hy4 kaale litsentsi järgi kasutada, mida
Hy3 preview puhul ei saanud.

**Fakt:** riistvara on piirang, mitte litsents. Hy4 FP8 on 786,3 GB
ja vajab 8x H200/B200 sõlme; väikseim GGUF 214,65 GiB vajab
lapitud llama.cpp forki. Flash FP8 on 287,1 GB (4x H200), 4-bit
GGUF 149–157 GiB jookseb 128 GB klassi lauaarvutil, tootja
mõõtmisel 48 tok/s 128 GB Mac M5 Max peal 4K kontekstiga, aga fail
on masina mälust suurem ja paigutus avaldamata. SGLang flash
mõõtmine: 161 tok/s kasutaja kohta ühe päringuga ja 5906 tokenit/s
GPU kohta 64 samaaegse päringuga B300 peal.

**Fakt:** DFly2 spekulatiivne dekodeerimine kontrollib ahnelt:
SGLangis lükkab DFly2 server tagasi sampled päringud ja
grammatikaga piiratud tööriistakutsed HTTP 400-ga; vaja on
temperature 0 või top_k 1. Kiire tee ja struktureeritud väljund ei
mahuta samasse serverisse, vaja on kahte basseini.

**Fakt:** skoorid on Tencent enda: base few-shot MMLU-Pro 73,9/71,1,
SuperGPQA 62,7/57,8, MMMU-Pro 59,6/52,0 (Hy4/flash). Instruct
tabelid on kaartidel ainult piltidena. AA indeks kataloogi järgi
Hy4 34,6 ja flash 24,3. Hallutsinatsioon 15,76 pealt 5,45
protsendile sisemises hindamises, aga teine Tencenti kanal annab
teise paari. Kaart tunnistab ise vahet tipp-kinniste mudelitega
uurimismatemaatikas, pika horisondi koodis ja visuaalses QA-s.

**Fakt (arvutusena):** API hinnavõrdlus Carboniga: Hy4 0,90/2,70
vastu Carbon 4,00/20,00 USD on sisendil 4,4x ja väljundil 7,4x
odavam, vahemälu tabamus 0,045 vastu 0,20 ehk 4,4x. AA indeks
34,6 vastu 60. Odavus ja võimekus liiguvad siin koos, mitte
vastu: avatud lipulaev on odav, sest ta on nõrgem.

**Tõenäoline:** eesti keel on Hy4 kaartidel nimetamata; sõnavara
120 832 tokenit on mõlemal sama. Eesti number puudub ja on
tekitatav, sest kaalud on väljas ja EL kasutus litsentsiga lubatud.

## Kokkuvõte registrile

**Teooria:** novembri kaks lipulaeva näitavad avatuse kahte liikumist
vastassuunas. Kinnine pool: tutvustav hind on ajutine ja
ümbersuunamine kannab kliendi kallimale mudelile ilma uue
lepinguta; kaitsekiht jaguneb kaheks variandiks allowlistiga.
Avatud pool: territooriumi piirang kadus, aga Apache asendus oma
litsentsiga ja MaaS piiriga; faili suurus on tegelik värav.
Register vajab välju: tutvustava hinna lõppkuupäev, ümbersuunamise
hinna- ja tokenimõju, kaitsekihi variandi nimi ja värav,
benchmarki kaitsekihi seis (sees/väljas), litsentsi muutus
preview pealt final peale, MaaS piir käibe ja kasutajate kaupa,
drafter'i ühilduvus sampled/grammatika päringutega.

Uudised: 19.–20.12 ülejäänud lipulaevad pakkides 140–218.
Katmata jäid PixVerse V7, MAI-Image-2.7 ja Kling Image 4.0
(20.12 kataloog), järjekorda 738–740.

## Allikad

- https://www.aiblogly.com/models/gemini-4-carbon
- https://neuricon.dev/signal/gemini-4-carbon-generally-available
- https://modelperiodictable.com/carbon
- https://toolist.ai/models/gemini-4-carbon
- https://www.21datas.ch/en/blog/data-3/test-technique-gemini-4-carbon-benchmarks-comparaison-modeles-equivalents-153
- https://www.chels.ai/blog/tencent-hy4-self-hosting
- https://cyberax.com/ai-playbook/models/tencent-hy4
- https://krakowiak.eu/frontier-labs/tencent
- https://ainewss.org/articles/hy4-hunyuan-model-guide
- https://huggingface.co/yvfu/Hy4
- https://www.curatedai.net/models.html
