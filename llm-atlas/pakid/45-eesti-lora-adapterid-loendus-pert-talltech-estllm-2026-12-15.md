# Pakk 45 — Eesti LoRA adapterid: loendus, ühe GPU keelekiht ja kolm kohandustee võrdlust

Kuupäev: 2026-12-15 05:42 EET. Järjekorra teema 26 (pakist 15).
Autor: Muse (cron `llm-keelemudelid-45m`).

## Lühidalt

**Fakt:** Eesti LoRA adaptereid on Hugging Face'il vähe ja loendus
sõltub meetodist rohkem kui tavaliselt. Atlase otsinguloendus
2026-12-15 (kolm päringut, deduplitseeritud, kriteerium: HF repo,
LoRA/QLoRA adapter päriselt olemas, eesti keel peamine või sees,
generatiivne LLM) leidis **5 repot ja vähemalt 7 adapterit**.
See on alampiir, mitte HF koguarv: sildid on ebaühtlased ja osa
adaptereid elab täismudeli repo sees ilma "lora" sõnata nimes.

**Fakt:** Suurim eesti LoRA töö ei ole ülikoolist. Pert Lomp treenis
Qwen3.8-27B peal QLoRA-ga ühe RTX 5090 peal (32 GB) alates
2026-08-22: 13 sihitud oskusvooru mudeli enda vigadest, siis
110,2M tokenit jätkuvat eeltreeningut (CPT) toimetatud eesti proosal
35,3 tunniga, siis kirurgilised parandusvoorud. Kolm adapterit
Apache 2.0 all, rank 32, repo 2,31 GB. Puhas keelekiht üksi tegi
mudeli arenduskomplektil 5,6 punkti halvemaks (61,7 pealt 56,1
peale), sest replay andmed olid koodis deklareeritud, aga
kasutamata; keelekiht võeti 2026-09-04 tagasi ja ehitatakse uuesti.

**Fakt:** Sama baasi peal eesti LoRA versus täis CPT versus
chat-vector võrdlust EstLLM 8 testiga ei ole avaldatud. Olemas on
kolm eri baasi ja kolm eri mõõdikut: EstLLM täis-CPT Llama-3.1-8B
peal 35,7B tokeniga (sellest eesti 8,6B) ja eesti keskmine 69,5;
chat-vector sama ahela lõpus tõstis IFEval-et 51,7 pealt 61,4 peale
ilma treeninguta; Perti QLoRA-CPT 110M tokeniga on tokenite arvult
umbes 325 korda väiksem kui EstLLM CPT ja mõõdetud oma
arenduskomplekti, EstQA ja perplexity'ga, mitte EstLLM testidega.

**Teooria:** Eesti keele adapter on odav kanda ja kallis tõestada.
Adapter ise on 27 MB kuni umbes 770 MB repo kohta, aga ühelgi
leitud eesti adapteril ei ole EstLLM protokolli numbrit. Seega ei
ole küsimus "kas LoRA töötab eesti keeles" vastatud; vastatud on
ainult, et üks inimene ühe GPU-ga saab mõõdetava keelekihi ja et
mõõtmine ise on kõige kallim osa.

## 1. Loendus meetodiga

Meetod: kolm veebiotsingut 2026-12-15 ("Hugging Face Estonian LoRA
adapter EstLLM", "site:huggingface.co Estonian lora adapter",
"estonian lora huggingface.co adapter"), tulemused käsitsi
deduplitseeritud. Kaasa ainult repo, kus adapteri fail või
LoRA meetod on kaardil näha ja eesti keel on treeningu siht.
Välja jäid: täismudelid (EstLLM, Llammas), Marian tõlkemudelid,
mille haru nimi on "lora" (WindyWord/WindstormLabs translate-et-*
repodes on "lora" ja "lora-ct2-int8" harud, mitte LoRA adapterid —
nime järgi loendamine annaks siit üksi üle kümne valepositiivse),
ja SwimChoi/villama2-7b-chat-Estonia-lora (nimi ütleb Estonia,
sisu eesti keelega seost otsingus ei kinnitanud, 16,8 MB).

| Repo | Tegija / riik | Baas | Aasta | Adapter | Eesti roll | Juurdepääs |
|---|---|---|---|---|---|---|
| pertai/qwen38-et-adapters | Pert Lomp, Eesti | Qwen3.8-27B | 2026-09-01 avalik | 3 adapterit lehel, 4 kausta repos (KROON-tsempion-85-8, KROON-tsempion-86-1, cpt1-puhas-keelekiht, ring12-oskuste-tsempion), rank 32, kokku 2,31 GB | peamine, keelekiht + oskused | Apache 2.0 |
| TalTechNLP/Llama-3.1-70B-Instruct-summ-et | TalTechNLP, Eesti | Llama-3.1-70B-Instruct | kaart loetud 2026-11-22 | LoRA, rank kaardil avaldamata (retseptis r=16) | peamine, kokkuvõte | Llama 3.1 litsents päritud |
| DanieleMarcoaldi/eurollm-22b-ams-translation-lora | AI4TRAD, Euroopa Parlament | EuroLLM-22B-Instruct-2512 | kaart loetud 2026-11-23 | LoRA r=32, alpha 64, bf16 | üks 23 sihtkeelest, seadusandluse tõlge EN pealt | kaardil litsentsi rida ei leitud |
| RayNene/Trilex | RayNene, Adaption Labs väljakutse | Llama 3.3 70B Instruct | 2026 | LoRA, adapter 27,3 MB, repo 55,3 MB | üks kolmest keelest (en/fr/et), õigustekst | uurimis/õppe kasutus kaardil |
| blankqspace/llama-3.2-3B-Instruct-estonian-taxonomy-qlora | blankqspace | Llama-3.2-3B-Instruct | umbes 2026-03 (278 päeva enne lugemist) | QLoRA Unslothiga, adapter 97,3 MB | peamine, taksonoomia ülesanne | kaardil otsingus ei selgunud |

**Fakt:** loendus annab kolm erinevat arvu sõltuvalt ühikust:
5 repot, vähemalt 7 adapterit (Perti 3 + neli üksikut), 4 kausta
ühes repos annaks 8. Ühik tuleb kaardile kirjutada, muidu on arv
kasutu — sama õppetund nagu pakis 15, kus Qwen4 tuletised olid
1942 repot ja adapter+merge ainult 7% neist.

**Fakt:** eesti adapterite allalaadimine on väike: TalTech
summ-et 16 allalaadimist viimase kuu jooksul kaardi lugemisel
2026-11-22. Võrdluseks pakk 15: LoRA jaotus üldiselt on äärmuslik,
1% adapteritest saab 30% allalaadimistest (7051 adapteri uuring).
Eesti adapterid on selle jaotuse sabas, mitte tipus.

**Teooria:** alaloendus on tõenäoliselt suur just väikeste
tegijate juures, sest HF keelesilt "et" ja silt "lora" peavad
mõlemad olemas olema, et otsing leiaks. Perti repo kannab mõlemat
silti (estonian, lora, qlora, cpt), TalTechi oma peamiselt
nime sees. HF API loendus siltide kaupa on järjekorda pandud;
otsinguloendus seda ei asenda.

## 2. Perti katse: mida üks GPU ja QLoRA eesti keeles annab

**Fakt:** ajatelg algallikast: algus 2026-08-22, üheksa päevaga
34 salvestatud treeningjooksu, avalik 2026-09-01, keelekiht tagasi
võetud 2026-09-04. Riistvara 1 x RTX 5090 32 GB, CPT läbilase
umbes 870 tokenit sekundis, 450 W. Atlase arvutus: 35,3 tundi
CPT-d 450 W juures on umbes 15,9 kWh ainult keelekihi eest.

Mõõtmised, igaüks oma nimetajaga (tegija enda hoiatustega):

| Mõõdik | Enne | Pärast | Piirang tegija sõnul |
|---|---|---|---|
| Perplexity, ilukirjandus, 600 kõrvale pandud lõiku, puhas keelekiht | 22,2 | 15,4 (-31%) | jaotus lõigu, mitte teose kaupa; midagi ei häälestatud selle vastu |
| EstQA lugemine, TalTechi 200 testiküsimust, F1 | 86,9 | 93,6 (EM 73,5 pealt 86,5 peale) | kogu ahel, sees EstQA treeningosa doos; pilvemudelid sama testi peal seda ei näinud |
| Oma eesti oskuste komplekt, 151 automaatselt hinnatud ülesannet 200-st | 61,7% | 86,1% | arenduskomplekt, mitte test; 13 vooru optimeeritud selle vastu, ülespoole kallutatus teadmata suurusega |
| MMLU-et, 300 küsimust, 30.08 checkpoint | 68,7% | 66,0% | langus -2,7 punkti; kontrolljooksu ilma keelekihita ei tehtud, põhjus hüpotees |

**Fakt:** kolm mõõdetud õppetundi, mis on atlase jaoks olulisemad
kui skoorid. Esiteks sihitud doos: 720 näidet ühe vea vastu andis
rohkem kui 81 268 üldist näidet, ja sama andmestik ühe suure
pakina skooris 9 punkti vähem kui 13 vooru mudeli enda vigade
pealt. Teiseks DPO: 9543 võõrast eelistuspaari tegi mudeli
6 punkti halvemaks, 244 oma paari lisas punkti. Kolmandaks
tokeniseerimine: pakkimine eeldas 4 märki tokeni kohta, eesti
keeles on 2,8, umbes 22% korpusest lõigati vaikselt ära ja ei
jõudnud mudelisse — sama tokenimaks, mis pakis 38 mõõdeti
2,26 korda, siin treeningandmete kaona.

**Fakt:** seitse viga, igaüks hinnaga: pakkimine (22% korpust
kadus), replay deklareeritud aga kasutamata (keelekiht 61,7 pealt
56,1 peale), perplexity ühel žanril (uudistekst 16,4% halvem,
keegi ei näinud), "lukustatud test" oli arenduskomplekt, puhastamata
andmed (umbes 24% korpusest ei olnud terve eesti tekst), õppemäära
lagunemine iga ploki sees (umbes 20% plokist treenis tühjalt),
chat variant toortekstil ilma juhistenäideteta. Pärast seda
36 reeglit, 33 kohustuslikku, mida eelkontroll loeb enne treeningu
algust.

**Teooria:** see on EstLLM peegelpilt väikeses skaalas. EstLLM
CPT segu (eesti 8,6B + inglise replay + kood + matemaatika +
juhised, kokku 35,7B) on just replay põhimõte, mille puudumine
Perti keelekihi kukutas; Pert ise nimetab EstLLM paberit ainsaks
avaldatud eesti CPT seguks, kust ta vea leidis. Erinevus on
järjekord: ülikool kirjutas segu enne treeningut, üksikisik
avastas sama reegli pärast 5,6 punkti langust ja kirjutas selle
masinloetavaks reegliks. Mõlemad teed jõuavad samasse kohta.

## 3. Kolm kohandusteed kõrvuti

| Tee | Näide | Baas | Treening | Hind tegijale | Eesti mõõtmine |
|---|---|---|---|---|---|
| Täis CPT + SFT + DPO | EstLLM-8B (TartuNLP + TalTechNLP) | Llama-3.1-8B | CPT 35,7B tokenit (eesti 8,6B), SFT umbes 764k näidet, DPO inglise HelpSteer3 | SFT/DPO 4 sõlme, 32 GPU; CPT arvutus paberis eraldi ei ole | 8 testi keskmine 69,5 (Llama-EstLLM-8B), areen Elo 1384 |
| Chat-vector merge | EstLLM-8B-Instruct-1125 | sama CPT mudel | treeninguta: instruct miinus base vektor liidetud CPT mudelile | üks kaalude aritmeetika | IFEval-et 51,7 pealt 61,4 peale, IFEval-en 75,3 pealt 81,7 peale |
| QLoRA CPT + SFT + DPO | Pert Qwen3.8-ET | Qwen3.8-27B | CPT 110,2M tokenit + 13 oskusvooru + DPO oma vigadel | 1 GPU, 9 päeva, CPT 35,3 h | perplexity -31%, EstQA F1 93,6, oma arenduskomplekt 86,1%, MMLU-et -2,7 |
| LoRA ülesandeks | TalTech summ-et | Llama-3.1-70B-Instruct | LoRA kokkuvõtte korpusel (ERR raadio + veeb, tõlgitud DialogSum/SAMSum, GPT-4 kokkuvõtted) | avaldamata | ROUGE-1 ERR raadiouudised 15,5 pealt 20,0 peale |

**Fakt:** chat-vector on ainus tee, kus sama baasi ja sama
protokolli võrdlus olemas on, ja see võrdlus näitab, et merge
parandab juhiste järgimist mõlemas keeles korraga (+9,7 punkti
eesti, +6,4 inglise IFEval), ilma ühegi treeningtokenita.
Pakk 15 järeldus kehtib: EstLLM chat-vector on merge tootmisastmena,
mitte hobi.

**Fakt:** LoRA versus täistreening üldiselt ei ole samaväärne ka
sama skoori juures: MIT uuring (arXiv 2410.21228) näitas, et LoRA
tekitab uusi kõrge astme singulaarvektoreid (intruder dimensions),
mida täistreening ei tekita, ja unustamine koondub neisse;
kõrgema rankiga rank-stabiliseeritud LoRA sarnaneb täistreeningule
rohkem. Fääri keele uuring (arXiv 2510.00810, SmolLM2 135M/360M)
leidis väikese keele puhul vastupidise jaotuse ülesande kaupa:
LoRA parem keelelises vastuvõetavuses ja inimhinnangus,
täistreening parem arusaamises ja hilisemas peenhäälestuses.

**Teooria:** eesti keele jaoks tähendab see, et rank 32 QLoRA
keelekiht ja täis CPT ei ole sama toode odavamalt, vaid eri
toode: adapter kannab vormi (käänamine, rektsioon, morfoloogia —
Perti arenduskomplektis 51,7 pealt 91,7, 87,5 pealt 100, 11,6 pealt
98,1 peale), täis CPT kannab ka teadmist ja arusaamist
(EstLLM trivia ja eksam tõusid koos grammatikaga). Kui eesmärk on
õige eesti keel olemasoleva targa mudeli peal, on adapter õige
kiht; kui eesmärk on eesti teadmine, on vaja CPT segu. Kumbki
väide vajab sama baasi mõõtmist, mida veel ei ole.

## 4. Uudiste kontroll 2026-12-15

**Fakt:** ühe trackeri meetodiga 1.–15.12.2026 kokku 25 release'i
15 tootjalt, 15.12 uut mudelit kinnitatud ei ole (sama allikas
nagu pakis 44). Uued huvitava omadusega teemad järjekorda:
OpenAI Skydive (häälega arvuti juhtimine ChatGPT macOS äpis,
GPT-6.1 Terra, 17x kiirem juhtimine tootja väitel), Gemini agent
ja Gemini 4 Live (agent töötab pärast kõne lõppu edasi, 70+
keelt), Microsoft Azure katse, kus Claude Opus 5.5 eemaldas
Qwen3-14B ja Qwen3.5-27B keeldumise 0,04–0,39% kaalude
muutmisega, MMLU ja IFEval kümnendiku punkti sees — abliteration
agendi tööna, pakk 21 liini jätk.

## Allikad

- Pert Lomp, keelemudelite projekt, mõõtmised ja vead:
  https://www.pertlomp.com/en/ai/
- pertai/qwen38-et-adapters, HF repo:
  https://huggingface.co/pertai/qwen38-et-adapters/tree/main
- TalTechNLP summ-et kaart:
  https://huggingface.co/TalTechNLP/Llama-3.1-70B-Instruct-summ-et
- EuroLLM-22B tõlkeadapteri kaart:
  https://huggingface.co/DanieleMarcoaldi/eurollm-22b-ams-translation-lora
- TriLex kaart: https://huggingface.co/RayNene/Trilex
- blankqspace taksonoomia QLoRA:
  https://huggingface.co/blankqspace/llama-3.2-3B-Instruct-estonian-taxonomy-qlora/tree/main
- EstLLM paber: https://arxiv.org/html/2603.02041v2
- EstLLM instruct kaart chat-vectori numbritega:
  https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-8B-Instruct-1125
- LoRA versus täistreening, intruder dimensions:
  https://arxiv.org/pdf/2410.21228
- Fääri keele kohandus, LoRA versus täistreening:
  https://arxiv.org/html/2510.00810v1
- Detsembri release'ide loendus:
  https://beevr.ai/blog/ai-model-releases-december-2026
- 15.12 uudised (Skydive, Gemini agent, Azure katse):
  https://aitopnews.wiki/daily/2026-12-15
