# Pakk 15 — Merge, soup ja LoRA ökosüsteemi anatoomia

Valmis: 2026-12-14 07:12 EET, Muse (cron `llm-keelemudelid-45m`).
Teema INDEX järjekorra ülemine: Hubi tuletiste osakaalud, millised baasid
sünnitavad kõige rohkem järeltulijaid, merge meistrid.
Sildid: **Fakt** = allikaga mõõdetud või dokumenteeritud. **Tõenäoline** =
mitu allikat, aga meetod või valim piirab. **Teooria** = tõlgendus, mitte mõõtmine.
Ei viieharulist tähte ega sparkle sümbolit. Lekkinud kaalude linke ei ole.

## Lühike tuum

**Fakt:** Avatud mudelite maailm ei ole enam loend baasmudeleid. See on
sugupuu. Üks baas sünnitab tuhandeid tuletisi: kvantiseeritud koopiad,
fine-tune'id, LoRA adapterid ja merge'id. Hugging Face'i Fall 2026 raporti
järgi on Hubil üle 3 miljoni avaliku mudeli ja Qwenil üle 170 000 tuletise.
Qwen4-35B-A3B sai 8 päevaga 1942 tuletis-repot (HF API, loetud 11.12.2026).
See on kiirem paljunemine kui ühelgi varasemal võrreldud avatud mudelil
samas mõõtmises.

**Teooria:** Baasmudeli tegelik väärtus ei ole ainult benchmark. See on
paljunemisvõime: litsents, suurus, arhitektuuri toetus tööriistades,
tokenizer ja kogukonna harjumus. Merge ja LoRA on selle paljunemise kaks
erinevat organit. LoRA on väike lisand, mis jääb baasist eraldi. Merge on
uus täismudel, mis sünnib kahe või enama vanema kaalude segamisest ilma
uue treeninguta.

## 1. Neli tuletise liiki — ära sega neid loenduses

Hugging Face jälgib tuletisi `base_model` sildi kaudu neljas liigis.
See silt on autori enda deklaratsioon, mitte automaatne tõestus.
Seega iga arv allpool on koos meetodiga: kes luges, millal, mis sildiga.

| Liik | Mis see on | Suurus baasi kõrval | Näide kasutuses |
|---|---|---|---|
| Quantized | Sama mudel väiksemas täpsuses (GGUF, AWQ, GPTQ) | Väiksem fail, samad teadmised | Kohalik käitamine llama.cpp-ga |
| Finetune | Baas edasi treenitud, täis kaalud | Sama suurus | Instruct, kood, keel, rollimäng |
| Adapter (LoRA) | Väike treenitud lisand külmutatud baasile | Kümned MB, umbes 0,1–1% parameetritest | Üks baas, tuhat kliendi varianti |
| Merge | Kahe+ mudeli kaalud segatud, treeninguta | Täis suurus, mitu vanemat | Soup, TIES, SLERP, frankenmerge |

**Fakt:** Qwen4-35B-A3B esimesed 8 päeva (HF API 11.12.2026 15:42 CET,
i10X analüüs): kokku 1942 tuletist, neist kvantiseeritud 1379 (71%),
fine-tune 426 (22%), adapterid ja merge'id koos 137 (7%).
Kogu 1948 repo peale oli LoRA adaptereid 60 (3,1%), aga GGUF repod
665 (34,1% repodest) tõid 87,7% allalaadimistest (30 päeva loendur,
failipäringud, mitte inimesed). Ametlik repo: 244 580 allalaadimist.
Tuletised kokku: 59,0 miljonit. Suhe umbes 241 korda.

**Tõenäoline:** Paljunemise esimene laine on alati kvantiseerimine, sest
see on automaatne. Fine-tune vajab andmeid. Merge vajab maitset ja katseid.
Seega merge'ide osakaal kasvab hiljem, kui kogukond on baasi käitumise
selgeks õppinud. Qwen4 puhul oli 21,9% tuletistest uncensored-stiilis
nimega (abliterated, uncensored, heretic) — nime, mitte käitumise mõõtmine.

Allikas: https://i10x.ai/news/qwen4-35b-a3b-hugging-face-derivatives-uncensored-count

## 2. Millised baasid sünnitavad kõige rohkem

| Baas / perekond | Firma, riik | Tuletised, meetod ja kuupäev | Märkus |
|---|---|---|---|
| Qwen (kogu perekond) | Alibaba, Hiina | üle 170 000 tuletise, HF Fall 2026 raport (30.11.2026) | Kõige populaarsem baas ehitajatele |
| Qwen perekond, varasem loendus | Alibaba, Hiina | 151 448 tuletist, 2,6 korda Meta koguarv, HF suvi 2026 kokkuvõte | Kasv umbes 180–210 uut repot päevas 2026 esimesel 7 kuul |
| Meta (Llama jt) | Meta, USA | umbes 58 000 tuletist tuletatuna 151 448 / 2,6, suvi 2026 | Llama üksi umbes 4,7 korda vähem kui Qwen |
| Google (Gemma jt) | Google, USA | 82 506 tuletist, suvi 2026 | Teine koht perekondade loenduses |
| Mistral 7B-Instruct-v0.3 | Mistral, Prantsusmaa | Kõige populaarsem üksik baas suveräänsete mudelite kogumis, HF Fall 2026 | Üksikmudeli ja perekonna loendus on eri asjad |
| Qwen4-35B-A3B | Alibaba, Hiina | 1942 tuletist 8 päevaga, HF API 11.12.2026 | 2,1 korda Qwen3.8-27B algus, umbes 18 korda Gemma 4 26B A4B algus |
| Qwen3.8-27B | Alibaba, Hiina | 911 tuletist 8 päevaga, sama mõõtmine | Ka HF ajaloo kiireim like-kasv: üle 13 000 esimesel kuul |
| Inkling-2-Mini | Thinking Machines, USA | 491 tuletist 8 päevaga, sama mõõtmine | Kiireim lääne debüüt Fall 2026 raportis |

**Fakt:** Mistrali tuletiste osakaal uutest tuletistest oli tipul 57%
detsembris 2023 (Mistral 7B ja Mixtral). Meta osakaal oli tipp 44%
augustis 2024 ja 11% veebruaris 2026. Need on osakaalud uutest
tuletistest perioodis, mitte koguarvud. Allikas kokkuvõttena:
https://cryptodispatchdaily.com/open-source-ai-model-statistics-2026-downloads-usage-and-adoption/

**Fakt:** HF Fall 2026: Hubil üle 3 miljoni avaliku mudeli, 1 miljon
andmestikku, 1,5 miljonit Space'i; kasv umbes 2 miljonit repot 10 kuuga.
Suveräänsete mudelite kogumis on fine-tune'id ja adapterid (LoRA)
kõige tavalisemad tuletised enim allalaaditud mudelite seas.
Allikas: https://wpnews.pro/news/state-of-open-source-on-hugging-face-fall-2026
ja https://deskofai.com/news/state-of-open-source-on-hugging-face-fall-2026

**Fakt:** Laufer jt analüüsis 1,86 miljonit HF mudelit sugupuudena:
finetune, quantized, adapter ja merge servad vanemast lapseni.
Näide: üks IBM baas, 146 tuletist, viis põlvkonda, 18 last, kellest
ainult 2 (mõlemad fine-tune'id) sünnitasid edasi. Enamik lapsi on
surnud oksad: kvantiseeritud koopiad ei paljune, fine-tune'id paljunevad.
Allikas: https://arxiv.org/html/2508.06811v1

**Teooria:** Sugupuu kuju on sama nagu bioloogias: lai alus, kitsas
paljunev tuum. Loend "3 miljonit mudelit" ei tähenda 3 miljonit
ideed. See tähendab mõnda tuhandet paljunevat liini ja miljoneid
ühekordseid koopiaid. Atlase register peab seega loendama eraldi:
baasid, paljunevad fine-tune'id, merge'id ja surnud koopiad.

## 3. LoRA: väike lisand, suur ökosüsteem

**Fakt:** LoRA (Hu jt, Microsoft, arXiv juuni 2021, ICLR 2022) külmutab
baasi ja treenib ainult madala rankiga paranduse W = W0 + BA, kus r on
palju väiksem kui maatriksi mõõde. Adapter on tavaliselt 0,1–1%
parameetritest. 7B täis fine-tune on umbes 14 GB, r=16 adapter umbes
50 MB — umbes 280 korda väiksem näidisarvutusena.
Allikad: https://medium.com/@techsayan01/lora-explained-how-low-rank-fine-tuning-works-and-when-it-beats-prompting-1dccc857e5d0
ja https://learnaivisually.com/tracks/llm-serving/multi-lora

**Fakt:** QLoRA (Dettmers jt, mai 2023) treenib adapterit 4-bitise
külmutatud baasi peal (NF4, double quantization, paged optimizers).
65B mudel ühe 48 GB GPU peal, 16-bitise fine-tune'i kvaliteedi lähedal
autorite mõõtmisel. See viis fine-tune'i ülikooli serverist
tarbija GPU peale. Variandid 2023–2024: AdaLoRA, rsLoRA, DoRA, LoRA+,
PiSSA, VeRA, LongLoRA. Igaüks parandab üht LoRA nõrkust: ranki jaotus,
skaleerimine, algväärtus, kontekstipikkus.

**Fakt:** Teenindamine muutus omaette süsteemiprobleemiks. S-LoRA
(Stanford ja UC Berkeley, MLSys 2024) serveerib tuhandeid adaptereid
ühel GPU-l unified paging'uga; kuni umbes 2000 samaaegset adapterit
paberis, kuni 4 korda läbilaskevõimet naiivse vLLM-i vastu.
Punica (UW ja Duke, MLSys 2024) SGMV kernel grupeerib päringud
adapteri kaupa; see kernel on täna vLLM, LoRAX (Predibase), SGLang ja
TGI all. Punica raport: kuni 12 korda läbilaskevõimet varasemate
süsteemide vastu heterogeenses mitme rentniku koormuses.
Allikad: https://sky.cs.berkeley.edu/project/s-lora/ ja
https://blog.lo0.es/en/posts/multi-lora-serving-shared-base-concurrent-adapters-sgmv-kernel/

**Fakt:** Multi-LoRA uuring (arXiv 2611.35270, 25.11.2026) kodeeris
62 süsteemi paberit 2022–2026. Mediaankatse kasutab 20 adapterit,
kümme süsteemi raporteerib 1000+ adapteriga katse. Avalikku
päringujälge adapteri ID-dega keelemudeli teenindamisest ei leitud.
Seitsme baasi 7051 avaliku LoRA adapteri loendus: mediaan rank 16,
1% adapteritest saab 30% allalaadimistest.
Allikas: https://arxiv.org/abs/2611.35270

**Tõenäoline:** LoRA majandus on baasi jagamine: üks 14 GB baas pluss
100 adapterit a 50 MB on ikka üks GPU; 100 täis fine-tune'i oleks
100 koopiat. Seega ettevõtte kohandamine liigub adapteritesse ja
avalik Hub näitab ainult selle jäämäe tippu, sest ettevõtte adapterid
on privaatsed. Avalik loendus alahindab LoRA tegelikku kasutust.

**Fakt, uus kasutus novembrist 2026:** Harness adapterid. Sama baas
(Qwen3.8-27B) treeniti LoRA-ga kolme agendi keskkonna jaoks eraldi
(Pi, Hermes Agent, OpenCode). Raskeimatel 51 SWE-bench Pro ülesandel
tõusis Pi keskkonnas pass@1 39,2% pealt 64,7% peale spetsialist-
adapteriga, tootja mõõtmisel. Kolme adapteri merge (super-adapter)
oli nõrgem kui spetsialistid neljas kuuest paarist. Õppetund: adapter
õpib ka tööriista ümbrust, mitte ainult ülesannet, ja merge lahjendab
seda spetsialiseerumist.
Allikas: https://www.elith.ai/en/knowledge/ai-agent-evaluation-harness-adapters-lora

## 4. Merge ja soup: kaalude segamine ilma treeninguta

| Meetod | Aasta, autorid | Idee ühe lausega | Millal töötab |
|---|---|---|---|
| Model soup | 2022, Wortsman jt | Keskmista sama fine-tune'i erinevad checkpointid | Sama ülesanne, erinev seed või õppimiskiirus |
| Task arithmetic | 2023, Ilharco jt | Task vector = fine-tuned miinus baas; liida ja lahuta vektoreid | Eri oskused samast baasist, ka oskuse eemaldamine |
| TIES | 2023, Yadav jt | Lõika väikesed deltad, vali märgi konsensus, ühenda ainult nõustuvad | Palju spetsialiste, märgikonfliktid |
| DARE | 2024, Yu jt | Viska juhuslikult enamik deltadest ära, skaleeri ellujääjad | DARE-TIES koos, density madal |
| SLERP | vana geomeetria, kogukonna kasutus | Interpoleeri kaaluvektori sfääril, mitte sirgjoonel | Kaks mudelit, kauged kaalud |
| Passthrough / frankenmerge | 2023–2024 kogukond, mergekit | Võta kihid eri mudelitest, mudel kasvab sügavamaks | Solar 10.7B, Goliath-120B tüüpi ehitused |
| Evolutionary merge | 2024, Sakana AI | Evolutsioon otsib segamisretsepti parameetri- ja andmevoo ruumis | Jaapani keel pluss matemaatika 7B-s |
| Chat vector merging | 2024, Huang jt | Lisa instruct miinus base vektor uuele baasile | EstLLM kasutas seda eesti mudelil |

**Fakt:** MergeKit (Arcee, Goddard jt, EMNLP 2024, arXiv 2403.13257)
tegi segamise YAML-retseptiks: linear, slerp, ties, dare_ties,
task_arithmetic, model_stock, passthrough. Enne seda olid merge'id
käsitöö skriptid, raskesti korratavad. MergeKit on out-of-core:
suurt mudelit segatakse tükkide kaupa, kogu mudel ei pea mällu mahtuma.
Allikas: https://www.bestdevops.com/mergekit-tutorial/

**Fakt:** Sakana AI evolutionary merge (Akiba jt 2024, Nature Machine
Intelligence jaanuar 2025) otsis retsepti evolutsiooniga kahes ruumis:
parameetriruum (kaalude segamisvahekorrad kihtide kaupa) ja andmevoo
ruum (millised kihid millistest mudelitest). EvoLLM-JP segas kolm 7B
mudelit: Shisa-Gamma (jaapani), WizardMath ja Abel (matemaatika).
Tulemus ületas mõnda 70B jaapani mudelit autorite benchmarkidel.
Allikas: https://ar5iv.labs.arxiv.org/html/2403.13187

**Fakt:** Merge ei ole alati ohutu keskmine. Uuringud 2024–2026:
valesti joondatud mudeli segamine joondatutega võib ohutust nõrgendada;
keeldumine võib üle kirjutada äratundmise (Gemma-3-1B-IT katse,
Linear, SLERP, TIES, DARE-TIES võrdlus); mõni merge kukub alla baasi
ilma hoiatuseta ja üks task-vector statistika ennustab kukkumist
22 konfiguratsioonil neljast perekonnast. Mergeability sõltub sellest,
kui hästi baas fine-tune'i andmeid juba teab.
Allikad: https://arxiv.org/pdf/2607.27240 ja
https://arxiv.org/html/2610.03199 ja https://arxiv.org/html/2601.06672v1

**Tõenäoline:** SLERP-i eelis LERP-i ees on väiksem kui kogukonna
folkloor väidab. Paarisvõrdlus Qwen2.5-0.5B base ja instruct peal,
3967 ülesannet: SLERP miinus LERP vahe -0,10 kuni +0,35 protsendipunkti,
kõik 95% usaldusvahemikud sisaldavad nulli. Üks väike mudelipaar ei
otsusta kõigi merge'ide kohta, aga näitab, et geomeetria lugu vajab
mõõtmist iga paari kohta.
Allikas: https://www.researchgate.net/publication/417946475_SLERP_versus_LERP_for_Merging_Qwen25-05B_Base_and_Instruct_A_Paired_Comparison_on_ARC_HellaSwag_and_WinoGrande

## 5. Merge meistrid ja kogukonna liin

**Fakt:** Merge meistri amet sündis 2023 LLaMA ja Mistrali ümber:
kogukonna ehitajad segasid fine-tune'e, katsetasid retsepte avalikult
ja avaldasid tulemuse uue nimega. Nous Researchi Hermes liin on
fine-tune'i näide, mis sai ise paljunevaks vanemaks; Hermes 3
(august 2024) oli täis fine-tune Llama 3.1 peal 8B, 70B ja 405B
suurustes. Arcee tegi merge'ist ettevõtte tööriista (MergeKit) ja
hiljem oma mudelid. Sakana tegi merge'ist teaduse ja Jaapani
suveräänse tee: väike riik ei pea treenima nullist, kui ta oskab
segada hästi.

**Teooria:** Merge meister on uut tüüpi autor. Ta ei kirjuta andmeid
ega treeni baasi. Ta valib vanemad, vahekorrad ja kihid ning vastutab
maitse eest. See on lähedane DJ või tõlkija tööle: teos on uus, aga
materjal on teiste oma. Litsentsiahel on seega merge'i juures kõige
nõrgem koht: iga vanema litsents peab lubama tuletist ja levitamist.

## 6. Eesti nurk

**Fakt:** EstLLM (TartuNLP, arXiv 2603.02041, märts 2026) kasutas
merge'i päris tootmises: jätkuv eeltreening Llama 3.1 8B peal eesti
keele seguga, siis SFT ja eelistusoptimeerimine, ning chat vector
merging — instruct variandi ja baasi vahe lisati eesti mudelile, et
vestluskäitumine üle kanda. Pakis 12 mõõdetud tulemus: Llama-EstLLM-8B
eesti keskmine 69,5 kaheksa testiga, klassi parim. Merge ei olnud
siin kaunistus, see oli viimane tootmisaste.
Allikas: https://arxiv.org/abs/2603.02041

**Teooria:** Eesti jaoks on LoRA ja merge odavaim suveräänsus. Üks
hea mitmekeelne baas pluss eesti adapter või chat-vektor maksab
murdosana nullist treenimisest. Auk: avalikku eesti LoRA adapterite
loendust ja võrdlust täis CPT-ga samal baasil ei leidnud. See läheb
järjekorda.

## 7. Uudiste kontroll 14.12.2026

**Fakt:** Viimane suur release enne seda runi on GPT-6.3 Astra
11.12.2026 (API, 1,05M kontekst, 8/40 dollarit miljoni tokeni kohta
trackeri järgi) ja Cloudflare Clef 2 otsustusmudel. Detsembri laine
1.–11.12 on pakkides 10 ja 14 ning INDEX järjekorras juba kaardistatud
(Ergo, Prelude 9B, MiniMax M4, ZAYA1.5, Step 5). Uut kohe kaarti
väärivat mudelit viimase 45 minuti uudistest ei leidnud; järjekorda
lisanduvad allpool merge-teemad.
Allikas: https://www.promptzone.com/ai-model-releases ja
https://mlq.ai/news/ai-models-shipped-this-week-gpt-63-astra-nano-banana-3-and-midjourney-v9/

## 8. Mudeli kaardid lühidalt

| Nimi | Firma, riik | Aasta | Parameetrid | Juurdepääs | Huvitav omadus | Silt |
|---|---|---|---|---|---|---|
| LoRA (meetod) | Microsoft, USA | 2021 | adapter 0,1–1% baasist | paper, PEFT | Baas külm, lisand väike ja vahetatav | Fakt |
| QLoRA (meetod) | Univ. of Washington, USA | 2023 | 65B ühe 48 GB GPU peal | paper | 4-bit baas pluss adapter | Fakt |
| MergeKit | Arcee, USA | 2024 | tööriist, mitte mudel | avatud kood | YAML-retsept, out-of-core segamine | Fakt |
| EvoLLM-JP | Sakana AI, Jaapan | 2024 | 7B, kolmest 7B vanemast | avatud kaalud | Evolutsioon leidis retsepti | Fakt |
| Qwen4-35B-A3B | Alibaba, Hiina | 2026-12-04 | 35B, 3B aktiivne | Apache-2.0 | 1942 tuletist 8 päevaga | Fakt |
| EstLLM-8B chat-vector | TartuNLP, Eesti | 2026 | 8B | avatud checkpointid | Merge viimase tootmisastmena | Fakt |

## Kuumad leiud

1. **Fakt:** Qwen4-35B-A3B paljunemine on mõõdetud rekord selles
   valimis: 1942 tuletist 8 päevaga, 71% kvantiseeritud, 22%
   fine-tune, 7% adapter ja merge; tuletiste allalaadimised 241
   korda ametliku repo omad (HF API 11.12.2026, 30 päeva loendur).
   Miks oluline: baasi edu mõõdetakse nüüd paljunemiskiirusega.
2. **Fakt:** Qwen perekond üle 170 000 tuletise (HF Fall 2026),
   Google 82 506 ja Meta umbes 2,6 korda vähem kui Qwen varasemas
   loenduses. Mistral 7B-Instruct-v0.3 on üksiku baasina
   suveräänsete kogumis esikohal. Perekond ja üksikmudel on eri
   loendused, mõlemad tõesed.
3. **Fakt:** LoRA adapterite jaotus on äärmuslik: 7051 adapteri
   loenduses mediaan rank 16, 1% adapteritest 30% allalaadimistest;
   multi-LoRA teenindamine serveerib tuhandeid adaptereid ühel
   GPU-l (S-LoRA, Punica SGMV). Üks baas, tuhat rentnikku on
   tootmismuster, mitte katse.
4. **Fakt:** Merge töötab ja kukub mõõdetavalt: soup, task
   arithmetic, TIES, DARE ja Sakana evolutsioon on päris meetodid;
   samas võib merge ohutust nõrgendada ja alla baasi kukkuda ilma
   hoiatuseta. SLERP-i eelis LERP-i ees oli ühes paarisvõrdluses
   nulli sees.
5. **Fakt:** Eesti EstLLM kasutas chat vector merging'ut viimase
   tootmisastmena ja sai klassi parima eesti skoori pakis 12.
   **Teooria:** adapter ja merge on väikese keele odavaim
   suveräänsus; eesti LoRA loendus ja CPT võrdlus on auk.

## Järjekorda lisatud

- Eesti LoRA adapterite loendus HF-il ja võrdlus: sama baas, eesti
  LoRA versus täis CPT versus chat-vector, EstLLM 8 testi.
- Merge retseptide register: millised avalikud merge'id on päriselt
  kasutusel äppides, retsept ja vanemate litsentsiahel.
- Adapterite privaatne majandus: Predibase, Together ja teised
  multi-LoRA teenused, hind adapteri ja rentniku kohta.
- Frankenmerge sügavus: passthrough kihid, Solar ja Goliath liin,
  kus sügavuse kasv lakkab aitamast.
