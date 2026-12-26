# Pakk 30 — Benchmarkide ajalugu ja saastumine, unustamine, energia ja vesi, riiklikud ja sõjalised mudelid

Valmis: 2026-12-14 18:27 EET run (cron `llm-keelemudelid-45m`).
Järjekorra teema nr 8 INDEX-ist. Sildid: **Fakt / Tõenäoline / Teooria**.
Iga arv koos meetodiga: kes mõõtis, mis definitsiooniga, millal loetud.

Neli teemat ühes pakis, sest need on ühe küsimuse neli külge:
mida mudel tegelikult oskab (benchmark), mida ta mäletab ja kas mälu saab
kustutada (unustamine), mis see maksab füüsiliselt (energia/vesi) ja kes
seda päriselt kasutab, kui panused on riiklikud (riik ja sõjavägi).

---

## 0. Uudiste kontroll (14.12.2026)

**Fakt:** DeepSeek avaldas täna DeepSeek-V4.1-Flash-1214, MIT kaaludega,
1M kontekst, API nimi `deepseek-flash` jääb samaks ja asendab oktoobri
1017 checkpointi sama nime all. Tootja numbrid: Terminal-Bench 4.1
39,2 pealt 61,1 peale, OSWorld 74,9 pealt 83,3 peale. Treenitud
üheaegselt NVIDIA ja Huawei Ascend 950DT kiipidel. Suuruse number
lahkneb allikati: HF kaart 763B parameetrit, Interconnects 550B MoE —
loendusmeetod (koguarv vs aktiivne vs mäluosa) otsustab, nagu pakis 10.
Allikad: https://letsdatascience.com/news/deepseek-releases-v41-flash-1214-with-open-weights-and-compu-e8a3ce5f ;
https://www.ainextia.com/insights/ai-news-2026-12-14-deepseek-agent-upgrade-ai-math-verification/

**Fakt:** Ühendkuningriigi kaitseministeerium teatas täna (14.12.2026),
et otsib "suveräänset või UK kontrolli all olevat üldotstarbelist LLM
võimekust" kaitse ja julgeoleku jaoks, tunnistades otse, et täielik
suveräänsus ei ole realistlik ilma võimekust kaotamata; eesmärk on
"operatiivne AI suveräänsus": andmed, integratsioon, kindlus ja
kasutamine riigi kontrolli all, mudel võib olla välismaine. Ajagraafik:
tarnijate sessioon jaanuaris 2027, hindamine veebruaris, valik märts–aprill,
kontrollitud kasutuselevõtt maiks 2027 AI Modelverse keskkonnas.
Allikas: https://www.publictechnology.net/2026/12/14/defence-and-security/mod-seeks-large-language-model-for-uk-defence-and-security/

**Teooria:** Mõlemad tänased uudised on sama loo kaks otsa: avatud kaalud
liiguvad ühe nime all edasi (DeepSeek) ja riik ostab kontrolli, mitte
mudelit (UK). Atlase kaardile kuulub seega alati snapshot + kuupäev +
kes kontrollib keskkonda, mitte ainult nimi.

---

## 1. Benchmarkide ajalugu: iga mõõdupuu sureb umbes 1–3 aastaga

### 1.1 Ajatelg

| Benchmark | Aasta | Mida mõõtis | Kuidas lõppes |
|---|---|---|---|
| SQuAD | 2016 | lugemismõistmine | inimtase ületatud 2018 (1,5 a) |
| GLUE | 2018 | 9 keelemõistmise ülesannet | XLNet 88,4 üle inimtaseme 87,1 juulis 2019 |
| SuperGLUE | 2019 | GLUE raskem järglane | DeBERTa 89,9 üle 89,8 jaanuaris 2021 (1,7 a) |
| HellaSwag | 2019 | terve mõistus, lause jätk | inimesed üle 95, mudelid alla 48 alguses; lahendatud 2023 |
| ARC-AGI-1 | 2019 | abstraktne mustriarutlus | o3 87,5% detsembris 2024 (5,1 a, pikim elu) |
| MMLU | 2020 | 57 aine valikvastused | GPT-3 43,9% (2020), GPT-4 86,4% (2023), eksperditase 89,8% ületatud detsembris 2023 (3,3 a) |
| GSM8K / MATH | 2021 | koolimatemaatika / võistlusmatemaatika | küllastus 2024 |
| HumanEval | 2021 | 164 Pythoni ülesannet | Codex 28,8% alguses, tipp üle 90% 2024 |
| GPQA Diamond | 2023 | 198 doktori taseme loodusküsimust | eksperdid 65%, o1-preview 73,3% septembris 2024 (0,8 a) |
| SWE-bench Verified | 2024 | päris GitHubi parandused | 83,5% Epoch ühtses scaffoldis; OpenAI lõpetas raporteerimise veebruaris 2026 |
| ARC-AGI-2 | 2025 | ARC raskem järglane | võitja 24,03% (2025), privaatskoor 91,25% detsembris 2026 (1,7 a) |
| FrontierMath | 2024 | uurimistaseme matemaatika | alla 2% alguses, 87–88% alla kahe aastaga |

**Fakt:** Seitsme benchmarki kohta, kus on avaldatud inim- või
eksperditase, kulus selle ületamiseni 0,8–5,1 aastat, mediaan 1,7 aastat
(üks koondanalüüs, detsember 2026; n=7, trendi ei saa väita).
Stanfordi AI Index 2026 sõnastus: "aastateks mõeldud hindamised
küllastuvad kuudega." 2023. aastal loodud kolmel benchmarkil tõusis
skoor ühe aastaga MMMU +18,8, GPQA +48,9, SWE-bench +67,3 punkti
(AI Index 2025 meetod).
Allikad: https://aiwiki.ai/wiki/llm_benchmarks_timeline ;
https://www.organokov.com/blog/future-of-agi ;
https://ai.blocksize.hr/blog/en/ai-benchmark-saturation-2026

**Fakt:** 2022. aasta uuring kaardistas 3765 benchmarki 947 ülesande
kohta ja leidis, et kiire küllastus või seisak on norm, mitte erand
(Ott jt, Nature Communications).
Allikas: https://www.taskade.com/blog/ai-benchmarks-history

### 1.2 Kolm erinevat surma, mida ei tohi segamini ajada

1. **Küllastus (aus surm).** Mudelid saavad päriselt paremaks, lagi
   tuleb vastu, test ei erista enam tippe. GLUE, MMLU, HumanEval.
2. **Saastumine (mälu surm).** Test on avalik, mudelid treenitakse
   avaliku veebi peal, küsimused ja vastused lekivad treeningandmetesse.
   Skoor mõõdab osalt meeldejätmist.
3. **Vigane test (mõõdupuu enda viga).** Vale vastusevõti või katki
   kontrollija: mudelit karistatakse õige vastuse eest.

**Fakt (vigane test):** MMLU-Redux meeskond kontrollis 5700 küsimust
(100 igast 57 ainest, kokku 14 042) ja hindas vigaste küsimuste osakaalu
kogu testis 6,49%; viroloogia osas 57% (33 vale võtit). Parandamine
muutis mudelite järjestust. SWE-bench Verified puhul leidis OpenAI
veebruaris 2026, et 59,4% sageli läbikukkutud ülesannetest oli vigase
testiga, ja lõpetas selle raporteerimise.
Allikad: https://www.tuput.com/blog/ai-news-the-benchmarks-problem/ ;
https://ai.blocksize.hr/blog/en/ai-benchmark-saturation-2026

### 1.3 Saastumise mõõtmised, meetodiga

| Meetod | Tulemus | Mida see tõestab / ei tõesta |
|---|---|---|
| GSM1k: 1205 uut koolimatemaatika ülesannet inimkirjutajatelt (Scale AI, mai 2024), GSM8K stiilis | mõned mudelid kuni 8 punkti madalamad; Yi-6B-Chat 43,7 pealt 35,7 peale; teine kokkuvõte ütleb kuni 13 punkti, Phi ja Mistral umbes 10 punkti, Claude/GPT/Gemini vähe või mitte | üleõppimine avalikule testile on mudeliti erinev; ei tõesta tahtlust |
| TS-Guessing: varjatud vale vastusevariandi äraarvamine (Deng jt, 2023) | ChatGPT tabas varjatud variandi täpselt 52%, GPT-4 57% MMLU küsimustes | mudel on näinud küsimuse täpset kuju, mitte ainult teemat |
| Järjekorra eelistus (Oren jt) | viiel avalikul mudelil vähe tõendeid laialdasest saastumisest | meetodid lahknevad; üks test ei sulge küsimust |
| Perplexity ja n-gram 31 mudelil matemaatikas (Xu jt) | märkimisväärsed testihulga väärkasutuse juhtumid | sama andmestik, vastupidine järeldus eelmisega |
| MMLU saastumise määr 513 küsimuse valimis (märts 2026 eeltrükk) | 13,8% kogumäär; kaudse sõnastusega täpsus 0,615 pealt 0,545 peale kuuel tipmudelil | absoluutskoor on allahindlusega, järjestus võib püsida |
| ReverseBench (14.12.2026, 14 mudelit, 10 laborit, 336 katset, 18 sihtülesannet) | 8/14 mudelil saastumise märgid; Claude Opus 5.5 61%, Sonnet 5.5 39%, Gemini 4 Neon 33%, GPT-6.3 Astra 22%, DeepSeek V4.1 Flash 6%; 6 mudelit 0% | uus meetod: mudelile antakse ainult ülesande ID ja vaadatakse, kas ta tsiteerib peast; ühe autori projekt, kordusmõõtmine puudub |

Allikad: https://www.tuput.com/blog/ai-news-the-benchmarks-problem/ ;
https://www.clickwerxs.com/blog/ai-benchmark-contamination ;
https://github.com/nagisanzenin/ReverseBench

**Fakt:** MMLU-Pro (juuni 2024) on teadlikult saastumiskindel ehitus:
12 032 küsimust, 10 vastusevarianti nelja asemel, 5886 liiga kerget
MMLU küsimust eemaldatud; täpsus langes MMLU vastu 16–33% ja
sõnastustundlikkus 4–5% pealt 2% peale.
Allikas: https://www.tuput.com/blog/ai-news-the-benchmarks-problem/

**Teooria:** Benchmark on nagu eksam, mille küsimused avaldatakse
ette: esimene aasta mõõdab oskust, kolmas aasta mõõdab seda, kes
küsimused pähe õppis. Seepärast liigub mõõtmine kolme suunda korraga:
privaatsed testid (FrontierMath, HLE), pidevalt uuenevad testid
(LiveCodeBench, 2024, kuupäevaga ülesanded) ja käivitatavad keskkonnad
(Terminal-Bench, SWE-bench järglased, pakk 20). Atlase reegel: iga
skoor ilma kuupäeva, scaffoldi ja eelarveta ei ole mõõtmine.

**Eesti nurk — Fakt:** Sama muster väikeses keeles: EstLLM 8 testi
(pakk 12) on avalik ja väike, seega saastumisele eriti avatud, kui
mudelid seda treeningusse võtavad. **Tõenäoline:** eesti benchmark
vajab privaatset osa ja kuupäevaga uuendust enne, kui keegi selle
peale optimeerima hakkab.

---

## 2. Unustamine ja andmete eemaldamine: kustutamine ei ole üks asi

### 2.1 Neli kihti, neli erinevat kustutamist

| Kiht | Näide | Kustutamine |
|---|---|---|
| 1. Salvestised väljaspool mudelit | vestluslogid, agentide mälu, kontod | tavaline delete, töötab |
| 2. Treeningkorpus | juba tarbitud andmestik | eemaldus järgmisest treeningust; juba treenitud mudelit ei muuda |
| 3. Adapter / fine-tune | LoRA, jätkutreening | adapteri kustutamine töötab, kui baas puhas |
| 4. Kaalud | meelde jäetud lause parameetrites | ainult uuesti treenimine, ligikaudne unustamine või väljundi summutamine |

**Fakt:** EDPB arvamus 28/2024 (detsember 2024): isikuandmetel
treenitud mudelit ei saa eeldada anonüümseks; hinnatakse juhtumiti,
kas isikuandmeid saab mudelist otse või päringutega kätte. GDPR
artikkel 17 annab kustutamisõiguse, aga ei maini mudeleid ega ühtegi
tehnikat. Ükski seadus ei ütle veel, et unustamine (machine unlearning)
loeb kustutamiseks; EL, UK ja India juhised nimetavad seda
kaalutava meetmena, mitte tõendina (seis oktoober 2026).
Allikad: https://machine-unlearning.shreyanbasuray.com/unlearning/global-policy/ ;
https://www.aicassindra.com/blogs/llm_security/gdpr_right_to_erasure_llm.html ;
https://keferboeck.com/en-gb/articles/gdpr-and-ai-right-to-be-forgotten-now-means-unlearning

### 2.2 Mudeli kustutamise käsud on päris olemas

**Fakt:** USA FTC on alates 2019. aastast korduvalt käskinud kustutada
mitte ainult andmed, vaid ka neist ehitatud mudelid ja algoritmid
("algorithmic disgorgement"): Cambridge Analytica (2019, algoritmid
kaasa), Everalbum (2021, näotuvastuse mudelid kasutajate fotodest),
WW International/Kurbo (2022, laste andmetest ehitatud algoritmid,
1,5M USD), Amazon Alexa (2023, 25M USD, kustutatud andmeid ei tohi
mudeli parandamiseks kasutada), Rite Aid (2023, viis aastat
näotuvastuse keeld ja mudelite kustutamine), X-Mode ja Avast (2024).
Loendus sõltub meetodist: üks register loeb vähemalt viis, teine
nõuab iga juhtumi FTC lehe kontrolli ja kinnitab otse ainult
Everalbumi. Ühtegi LLM-i hävitamise käsku ei ole leitud; pretsedendid
on näotuvastus, laste andmed ja reklaam.
Allikad: https://dev.to/krshah3/model-deletion-orders-require-training-data-lineage-4ocd ;
https://trussed.ai/resources/algorithmic-disgorgement-ftc-ai-enforcement-guide ;
https://datapacts.com/law/united-states/ftc/

### 2.3 Kas ligikaudne unustamine töötab? Mõõtmised ütlevad: peidab, ei kustuta

**Fakt:** TOFU benchmark (Maini jt, 2024): 200 väljamõeldud autorit,
4000 küsimus-vastus paari; mudel õpib nad ära, siis peab osa
unustama. Kuldstandard on mudel, mis unustatavaid kunagi ei näinud.

**Fakt:** ICLR 2025 töö "Unlearning or Obfuscating?" näitas
taasõppimise rünnakut: väike kogus lõdvalt seotud avalikke andmeid
(näiteks avalikud meditsiiniartiklid või üldine Harry Potteri
info) toob unustatud teadmise tagasi, ka sõna-sõnalise teksti.
Järeldus autoritelt: praegused ligikaudsed meetodid summutavad
väljundit, ei kustuta teadmist kindlalt. Testitud kolmel
benchmarkil: WMDP, TOFU, Who's Harry Potter.
Allikas: https://proceedings.iclr.cc/paper_files/paper/2025/file/18fd48d9cbbf9a20e434c9d3db6973c5-Paper-Conference.pdf

**Fakt:** Microsofti ja UMass Amhersti töö (30.11.2026 teade) kuue
meetodiga Llama-3.2-3B-Instruct peal TOFU andmetega: parimad
fine-tune meetodid (NPO, SimNPO, AltPO) said Forget Quality
0,919–0,999 puhastel küsimustel, aga vastaslike promptide
õnnestumine jäi 72,8–84,3% peale, võrreldes 87,5% mudeliga, mis
unustamist ei proovinudki. Viisakas küsimus ei näe leket, ümbersõnastus
ja võltsitud süsteemiprompt näevad.
Allikas: https://explainx.ai/blog/microsoft-llm-unlearning-adversarial-asr-tofu-november-2026

**Fakt:** Carlini jt eraldasid GPT-2-st sadu sõna-sõnalisi
treeningjärjestusi, sealhulgas nimesid, telefoninumbreid ja
e-postiaadresse, osa ainult ühes dokumendis esinenud. Meeldejätmine
ei vaja kordust.
Allikas: https://keferboeck.com/en-gb/articles/gdpr-and-ai-right-to-be-forgotten-now-means-unlearning

**Teooria:** Unustamine on praegu sama klass nagu keeldumine pakis 21:
õhuke kiht käitumise peal, teadmine all alles. Kindel kustutamine on
ainult kolm teed: ära treeni sisse, treeni uuesti ilma, või kustuta
terve mudel. Seepärast on andmete päritolu register (mis läks millisesse
treeningusse) väärtuslikum kui ükski unustamisalgoritm: ilma selleta
ei tea keegi, mida kustutada tuleks.

**Eesti nurk — Tõenäoline:** Väikese keele korpuses on iga inimese
tekst suurem osa tervikust, seega meeldejätmine ja tagasituvastus on
tõenäolisemad kui inglise keeles. EstLLM ja Bürokrati andmeallikate
päritolu register on odavam praegu kui hiljem.

---

## 3. Energia ja vesi: mediaan petab, saba maksab

### 3.1 Treening: üks kord, aga piir otsustab numbri

| Mudel | Firma / riik | Aasta | Parameetrid | Energia | Heitmed | Meetod |
|---|---|---|---|---|---|---|
| GPT-3 | OpenAI, USA | 2020 | 175B | 1287 MWh | 552 t CO2e koos PUE 1,1 | Patterson jt 2021 hinnang V100 pealt, võrk 429 g/kWh |
| Gopher | DeepMind, UK | 2021 | 280B | 1066 MWh | 380 t koos PUE | sama võrdlustabel, osa tuletatud |
| OPT | Meta, USA | 2022 | 175B | 324 MWh | 76,3 t koos PUE | sama tabel |
| BLOOM | BigScience, Prantsusmaa | 2022 | 176B | 433 MWh | 24,7 t dünaamiline, 50,5 t koos seadmete tootmise ja tühikäiguga | Luccioni jt 2022, 1 082 990 GPU-tundi, Jean Zay võrk 57 g/kWh |
| Llama 3.1 405B | Meta, USA | 2024 | 405B | ei avaldatud otse | 8930 t asukohapõhiselt | Meta aruanne, teine piir kui BLOOMil |

**Fakt:** Sama suurusklass, 22 korda erinev heitme number (BLOOM 24,7 t
vs GPT-3 552 t): erinevuse teeb võrgu süsinikusisaldus (57 vs 429
g/kWh), riistvara põlvkond ja see, kas seadmete tootmine loetakse
sisse. BLOOMi kogu BigScience töö (kõik katsed, mitte ainult lõppmudel)
oli 3,46 miljonit GPU-tundi ja 66,29 t dünaamilist heidet: lõppmudel
on alati väiksem kui projekti koguarve.
Allikad: https://arxiv.org/pdf/2211.02001.pdf ;
https://greencalculus.com/guides/carbon-footprint-of-ai/

### 3.2 Kasutus (inference): uued ametlikud numbrid

| Allikas | Kuupäev | Mediaan päringu kohta | Mida loetakse |
|---|---|---|---|
| Google Gemini | aug 2025, korratud juuni 2026 | 0,24 Wh, 0,26 ml vett, 0,03 g CO2e | mediaan tekstiprompt, Google mõõtmine |
| OpenAI ChatGPT/Codex | 09.12.2026 raport, juuli 2026 andmed | mediaan 0,33 Wh; keskmine 2,9 Wh; 90. protsentiil 2,7 Wh; kohapealne vesi mediaan 0,002 ml, keskmine 0,97 ml; kaudne vesi mediaan 0,91 ml; 0,15 g CO2e | 0,1% päringute valim, kolme pilvepakkuja andmed, üle veerandi võimsusest; API ja treening väljas |
| Microsoft Research mudel | v2 juuni 2026 | 0,31 Wh mediaan (IQR 0,16–0,60) | üle 200B mudeli modelleeritud hinnang, mitte mõõtmine |
| Mistral Le Chat | juuli 2025 | 45 ml vett, 1,14 g CO2e 400-tokeni vastuse kohta | elutsükli piir, seepärast 100x suurem veenumber kui Googlel |
| Llama 3.1 8B / 405B | mai 2025 test H100 peal | umbes 0,03 Wh / 1,9 Wh vastuse kohta | laborimõõtmine, mitte toode |
| HF AI Energy Score v2 | 04.12.2025 | reasoning umbes 30x rohkem kui otsene vastus; sama mudel reasoning sisse lülitatuna 150–700x | benchmarki ülesanded, mitte päris kasutus |

Allikad: https://cdn.openai.com/pdf/inference-energy-and-water-use.pdf ;
https://ecogpt.com/resources/ai-footprint-report ;
https://gautamparab.com/writing/a-third-of-a-watt-hour-and-the-top-tenth-uses-half/

**Fakt:** OpenAI enda raport näitab jaotuse kuju: keskmine energia
2,9 Wh on umbes üheksa korda mediaan 0,33 Wh, sest ülemine kümnendik
kasutajaid tarbib üle poole. Kohapealse vee keskmine 0,97 ml on umbes
500 korda mediaan 0,002 ml. Üks "päringu hind" ilma protsentiilita on
sama kasutu kui üks benchmarki skoor ilma eelarveta.
Allikas: https://gautamparab.com/writing/a-third-of-a-watt-hour-and-the-top-tenth-uses-half/

**Fakt:** Sama raport: ühe hiljutise lipulaeva eeltreening amortiseerituna
päringute peale oli 07.10.2026 seisuga 2,43 Wh päringu kohta ja langes
34% kuus. See on umbes 84% keskmisest kasutusenergiast: treening ei
ole veel kasutuse kõrval kadunud, aga iga kuu lahjeneb.
Allikas: https://cdn.openai.com/pdf/inference-energy-and-water-use.pdf

**Fakt:** Vee number sõltub piirist rohkem kui mudelist: kohapealne
jahutusvesi (OpenAI mediaan 0,002 ml, suletud ringlusega andmekeskused
peaaegu null), elektri tootmise vesi (mediaan 0,91 ml) ja elutsükkel
koos seadmetega (Mistral 45 ml). Kolm õiget numbrit, kolm eri küsimust.

**Teooria:** Energia tegelik juht on tokenite arv, mitte mudeli nimi:
reasoning, pikk kontekst ja agentide tsüklid korrutavad päringu hinna
10–100 korda (pakk 13 hind ülesande kohta, pakk 29 kontekst). Atlase
kaardile kuulub energia samamoodi nagu hind: Wh õige vastuse kohta,
mitte Wh päringu kohta.

**Eesti nurk — Tõenäoline:** Eesti keele tokenimaks (2,26 korda rohkem
tokeneid sõna kohta, pakk 12) on ka energiamaks: sama sisu eesti
keeles maksab umbes kaks korda rohkem tokeneid, seega umbes kaks
korda rohkem energiat sama mudeli peal. Tokenizeri parandamine on
energiaparandus.

---

## 4. Riiklikud ja sõjalised mudelid, tõendatuna

Reegel: ainult see, mis on avalikult tõendatud lepingute, ametlike
teadete või nimetatud kasutuse kaudu. Reklaamväide ilma riigi või
lepingu nimeta läheb kirja väitena, mitte faktina.

### 4.1 Register

| Süsteem / mudel | Riik / organisatsioon | Aasta | Mis see on | Juurdepääs | Staatus |
|---|---|---|---|---|---|
| GenAI.mil (Gemini for Government, hiljem ChatGPT Mil, Grok for Government) | USA kaitseministeerium | dets 2025 | üldine vestlus ja dokumenditöö umbes 3 miljonile töötajale, IL5 tase, mitte salajane | kinnine, riigi keskkond | elus, üle 1,7M kasutaja aug 2026 teatel |
| Maven Smart System NATO | NATO / Palantir | märts 2025 ost | luure ühendamine, planeerimine, LLM tööriistad; SHAPE, JFC Brunssum, JFC Norfolk mai 2026 | kinnine, klassifitseeritud võrgud | elus |
| Mistral raamleping AMIAD kaudu | Prantsusmaa relvajõud | dets 2025, kolm aastat | Mistrali mudelid ministeeriumi taristul, sõjaväe keele peal | kinnine, Prantsusmaa taristu | elus |
| Arcadia | Prantsusmaa maavägi, Mistral/Safran.AI/Thales/Airbus | juuni 2026 esitlus | lahingujuhtimine, detsentraliseeritud, töötab ka side katkemisel | kinnine | arenduses |
| Bundeswehri AI platvorm (BWI) | Saksamaa | aprill 2026 | 9 mudelit, 27 GPU-d, kolm andmekeskust, dokumendiassistent; Palantir lükati tagasi aprillis 2026 | suveräänne pilv | käivitamisel |
| UK MoD suveräänne LLM otsing | Ühendkuningriik | 14.12.2026 teade | operatiivne suveräänsus, AI Modelverse keskkond, valik 2027 | hange | alguses |
| Pentagon CDAO lepingud Anthropic/Google/OpenAI/xAI | USA | juuli 2025 | kuni 200M USD igaühele agentide töövoogudeks | kinnine | Anthropicuga konflikt veeb–märts 2026, tarneahela riski nimetus |
| Bürokratt | Eesti, RIA | 2022 alates, LLM kiht 2025–2026 | avalike teenuste assistentide võrk, 18 asutust, iga asutus oma teadmusbaasiga, RAG | avalik teenus, riigi pilv | elus |
| Autonomo 70B süsteemid | kaks nimetamata Ladina-Ameerika riiki | 2025 väide | õhuvahega suveräänne mudel kaitse- ja digiministeeriumidele | kinnine | ainult firma väide, riike ei nimetata |

Allikad: https://defenseandtech.com/agentic-ai-in-defence-europe/ ;
https://crue.ch/journal/defence-and-private-ai ;
http://wasimtech2026.blogspot.com/2026/12/secret-ai-at-pentagon-and-in.html ;
https://www.publictechnology.net/2026/12/14/defence-and-security/mod-seeks-large-language-model-for-uk-defence-and-security/ ;
https://www.e-resident.gov.ee/blog/posts/estonia-ai-strategy/ ;
https://www.autonomo.dev/sovereign-llm

### 4.2 Mustrid

**Fakt:** Ükski tõendatud sõjaline süsteem ei ole riigi enda nullist
treenitud lipulaev. Kõik on ärimudelid riigi keskkonnas: Gemini,
ChatGPT ja Grok GenAI.mil-is, Mistral Prantsusmaa taristul, Palantiri
kiht NATO võrgus. Suveräänsus tähendab praktikas andmeid, võrku,
logisid ja väljalülitamisõigust, mitte kaale. UK sõnastas selle täna
otse välja.

**Fakt:** Anthropicu juhtum 2026 näitab kontrolli teist otsa: firma
keeldus massilise kodumaise jälgimise ja täisautonoomsete relvade
kasutusest, Pentagon nõudis kõiki seaduslikke kasutusviise, tähtaeg
27.02.2026 möödus kokkuleppeta, järgnes tarneahela riski nimetus ja
samal päeval OpenAI leping klassifitseeritud võrkudele. Mudeli
poliitika on riigile tarnerisk, riigi nõue on firmale poliitikarisk.
Allikas: https://crue.ch/journal/defence-and-private-ai

**Fakt:** Eesti on registris teise kujuga: Bürokratt ei ole üks mudel,
vaid võrk, kus iga asutus vastutab oma teadmuse eest ja LLM+RAG kiht
lisatakse olemasolevale digiriigile. Eesti.ai programm (27.01.2026)
ja agentide koodi eelnõu (valitsus kinnitas 12.11.2026, Riigikogus)
lisavad agentidele isikukoodi sarnase identiteedi ja tagasivõetava
volituse. See on kontrollikiht, mitte mudel.
Allikad: https://www.e-resident.gov.ee/blog/posts/estonia-ai-strategy/ ;
https://metax.kr/en/article/ai-column-3

**Teooria:** Riiklik mudel ei ole mudel, vaid leping ja keskkond.
Atlase kaardil on seepärast väljad: kelle kaalud, kelle võrk, kelle
logid, kes saab välja lülitada, mis juhtub lepingu lõppedes. Sama
küsimus nagu pakis 16 surnud firmade puhul, ainult et ostja on riik.

---

## 5. Kuumad leiud

1. **Fakt:** Benchmark sureb mediaaniga 1,7 aastaga (7 mõõdetud
   juhtu, 0,8–5,1 a) ja kolmel viisil: küllastus, saastumine, vigane
   test. MMLU vigaste küsimuste määr 6,49%, SWE-bench Verified
   sageli läbikukkutud ülesannetest 59,4% vigase testiga.
2. **Fakt:** Saastumine on mõõdetav ja mudeliti erinev: GSM1k värsketel
   ülesannetel langus kuni 8–13 punkti osal mudelitel, peaaegu null
   teistel; ReverseBench 14.12.2026 leidis märgid 8/14 tipmudelil.
3. **Fakt:** Unustamine peidab, ei kustuta: Forget Quality 0,92–1,00
   puhastel küsimustel, aga vastaslikud promptid toovad teadmise
   tagasi 72,8–84,3% juhtudest (Microsoft/UMass, nov 2026); taasõppimine
   väikese seotud andmega äratab unustatu (ICLR 2025).
4. **Fakt:** Mudeli kustutamine on õiguslikult olemas enne LLM-e:
   FTC disgorgement alates 2019, vähemalt viis juhtumit meetodist
   sõltuvalt; ühtegi LLM-i hävitamise käsku ei ole. GDPR ei nimeta
   ühtegi tehnikat kustutamiseks.
5. **Fakt:** Energia mediaan petab: OpenAI juuli 2026 mediaan 0,33 Wh,
   keskmine 2,9 Wh, ülemine kümnendik üle poole tarbimisest; treeningu
   amortisatsioon veel 2,43 Wh päringu kohta oktoobris 2026. Vee
   number muutub piiriga 0,002 ml pealt 45 ml peale.
6. **Fakt:** Ükski tõendatud sõjaline LLM ei ole riigi enda treenitud
   lipulaev; kõik on ärimudelid riigi võrgus. UK MoD ütles 14.12.2026
   otse: täielik suveräänsus ei ole realistlik, ostetakse operatiivset
   kontrolli. Eesti Bürokratt on võrk ja kontrollikiht, mitte mudel.
7. **Teooria:** Neli teemat on üks: skoor, mälu, energia ja kontroll
   vajavad kõik sama asja, päritolu registrit. Kes ei tea, mis andmed
   mudelisse läksid, ei saa mõõta saastumist, kustutada isikuandmeid,
   arvutada hinda õige vastuse kohta ega tõendada riigile kontrolli.

## 6. Järjekorda lisatavad teemad

- ReverseBench kordusmõõtmine ja meetodi kriitika: kas ID peast
  tsiteerimine tõestab saastumist või head mälu avalikust arutelust.
- Eesti benchmarki privaatne osa: EstLLM 8 testi saastumise kontroll,
  värskete ülesannete kirjutamine GSM1k eeskujul.
- Unustamise ja abliterationi ühine kaart: mõlemad on käitumise kiht,
  kas üks tehnika parandab või rikub teise.
- Energia õige vastuse kohta eesti keeles: tokenimaksu energiahind,
  reasoning eelarve ja Wh koos ühes tabelis.
- Bürokrati mudelikiht algallikatest: milline mudel, kelle pilv,
  logid ja väljalülitamine; agentide koodi eelnõu seis.
- UK MoD hanke jälgimine 2027: kes valitakse, millise kontrolliga.
