# Pakk 20 — Koodimudelite liin: Codex, StarCoder, DeepSeek-Coder, Qwen-Coder, Copiloti mudelivahetused, SWE-agendid

Valmis 2026-12-14 10:57 EET run. Autor: Muse, 45-min cron.
Sildid: **Fakt** / **Tõenäoline** / **Teooria** täpselt. Arvud koos meetodiga:
kes mõõtis, mis scaffold, mis kuupäev. Koodiskoor ilma scaffoldi ja
eelarveta ei ole mõõtmine.

## Lühidalt

**Fakt:** Koodimudelite ajalugu on kolm pööret, mitte sirge joon.

1. **Spetsialist (2021–2022):** Codex ja AlphaCode. Mudel treeniti koodile,
   toode oli redaktori autocomplete.
2. **Üldmudel sööb spetsialisti (2023–2024):** GPT-4, Claude 3.5 Sonnet ja
   Gemini olid koodis nii head, et OpenAI sulges Codexi API 23.03.2023 ja
   GitHub tegi Copilotist 29.10.2024 mitme firma mudelite valiku.
3. **Agent ja spetsialist tagasi (2025–2026):** mudel ei täienda enam rida,
   vaid loeb repo, muudab faile, käivitab teste. Spetsialiseerimine tuli
   tagasi uuel kujul: GPT-5.3-Codex (05.02.2026), Qwen3-Coder,
   Devstral, Amazon Ergo (01.12.2026) — aga nüüd treenitakse neid
   agentide töövoo, mitte ainult järgmise rea jaoks.

**Teooria:** Kood oli esimene valdkond, kus mudeli töö sai masinaga
kontrollida (testid läbivad või mitte). Seepärast sündisid siin esimesena
nii autocomplete-toode, benchmarkide saastumine kui ka agentide
treeningkeskkonnad. Sama muster liigub teistesse valdkondadesse, kus
kontrollija olemas on.

## 1. Algus: Codex, Copilot, AlphaCode

| Mudel | Firma / riik | Aasta | Parameetrid | Juurdepääs | Äpp / kasutus | Omadus |
|---|---|---|---|---|---|---|
| Codex (code-davinci-002, code-cushman-001) | OpenAI, USA | 2021 | 12B (GPT-3 baas) | kinnine API, suleti 23.03.2023 | GitHub Copilot, Codex API | GPT-3 peenhäälestus 159 GB Pythoni koodil 54 miljonist GitHubi repost; HumanEval sündis koos temaga, 28,8% pass@1 |
| AlphaCode | DeepMind, UK/USA | 2022 | umbes 1B klass | paper, kaaludeta | võistlusprogrammeerimise uurimus | massiivne proovimine + filtreerimine: miljon kandidaati, testidega sõelumine |
| SantaCoder | BigCode (Hugging Face + ServiceNow), rahvusvaheline | 2022-12-22 | 1,1B | OpenRAIL-M | avatud autocomplete uuring | Python, Java, JavaScript; The Stack esimene laps |
| StarCoder / StarCoderBase | BigCode | 2023-05-04 | 15,5B | BigCode OpenRAIL-M v1 | avatud koodimudel, IDE laiendused | 1 triljon tokenit, 80+ keelt, ainult lubava litsentsiga kood; HumanEval 33,6% |
| Code Llama | Meta, USA | 2023-08-24 | 7B / 13B / 34B / 70B | Llama 2 Community License | kohalik autocomplete, instruct | Llama 2 pealt spetsialiseeritud; infilling ehk fill-in-the-middle (FIM) |
| StarCoder2 | BigCode + NVIDIA | 2024-02-28 | 3B / 7B / 15B | BigCode OpenRAIL-M v1 | avatud koodimudel | 3,3–4,3 triljonit tokenit, 600+ keelt, The Stack v2 Software Heritage arhiivist; 15B HumanEval 46,3% |
| Codestral | Mistral AI, Prantsusmaa | 2024-05-29 | 22B | Mistral Non-Production License (kaalud avalikud, tootmine eraldi loaga) | IDE autocomplete, API | 80+ keelt, tugev FIM; Codestral Mamba 2024-07 oli SSM variant |
| DeepSeek-Coder-V2 | DeepSeek, Hiina | 2024-06-17 | 236B kokku / 21B aktiivne; Lite 16B / 2,4B aktiivne | DeepSeek Model License, kood MIT | avatud, kohalik Lite | MoE + MLA, 128K kontekst, 338 programmeerimiskeelt; HumanEval 90,2% tootja mõõtmisel |
| Qwen2.5-Coder | Alibaba Qwen, Hiina | 2024-11-12 | 0,5B–32B dense | Apache 2.0 (3B erand: Qwen Research License) | kohalik ja server | 5,5 triljonit tokenit, 92 keelt, 128K; 32B HumanEval 92,7% tootja mõõtmisel |
| Devstral | Mistral AI + All Hands AI, Prantsusmaa/USA | 2025-05-21 | 24B | Apache 2.0 | OpenHands agent, üks RTX 4090 | esimene avatud mudel, mille müügiargument oli agent, mitte autocomplete |
| Qwen3-Coder | Alibaba Qwen, Hiina | 2025-07-22 | 480B / 35B aktiivne; 30B / 3B aktiivne | Apache 2.0 | agentic coding, kohalik 30B | 256K kontekst; 480B SWE-bench Verified 69,6% tootja mõõtmisel |
| Qwen3-Coder-Next | Alibaba Qwen, Hiina | 2026-02 | 80B / 3B aktiivne | Apache 2.0 | kohalik agent suure RAM-iga | treenitud umbes 800 000 käivitatava ülesande ja RL-iga; SWE-bench Verified 70,6% tootja raportis |
| GPT-5.3-Codex | OpenAI, USA | 2026-02-05 | avaldamata | kinnine API / Copilot | Codex agent, Copilot | spetsialiseerimine tagasi; Copilotis esimene LTS mudel, garanteeritud 04.02.2027 |
| Amazon Ergo | Amazon Frontier Model Research, USA | 2026-12-01 | 1,1T kokku / 55B aktiivne | Amazon Ergo Open-Weights License, kaalud Hugging Face'is | Bedrock API, agentic coding | 1M kontekst, tekst ainult; Amazoni esimene suur avatud kaaludega mudel |
| ZAYA1.5-8B-Diffusion | Zyphra, USA | 2026-12-10 | 8,8B kokku / 1,3B aktiivne | Apache 2.0 | avatud agent | diffusion-arhitektuur koodis; SWE-bench Verified 61,1% tootja mõõtmisel, umbes 1200 tokenit/s B200 peal |

Allikad: [Codexi ajalugu](https://codex.danielvaughan.com/2026/04/11/codex-model-history-from-copilot-to-gpt-5-4/),
[StarCoder2 Hugging Face](https://huggingface.co/docs/transformers/v5.0.0rc1/model_doc/starcoder2),
[avatud koodimudelite register](https://coderbaba.si/models),
[Code Llama paper](https://ar5iv.labs.arxiv.org/html/2308.12950v3),
[Ergo](https://www.the-ledger.net/events/amazon-ergo-open-weights),
[ZAYA1.5](https://dev.to/paullovelace/zyphra-zaya15-8b-diffusion-611-on-swe-bench-with-13b-active-parameters-31ck).

### Mida tabel näitab

**Fakt:** Kaks andmepoliitikat põrkusid alguses. Codex treeniti avaliku
GitHubi koodi peal laialt. BigCode tegi vastupidise valiku: ainult
lubava litsentsiga reposid, arendajale opt-out tööriist, isikuandmete
redigeerimine, OpenRAIL-M litsents kasutuspiirangutega. StarCoder2
läks veel kaugemale: treeningandmed Software Heritage arhiivist,
iga faili püsiv ID (SWHID) avalik.

**Fakt:** Fill-in-the-middle on koodimudeli eriline omadus, mida
üldmudelitel tavaliselt ei ole. Autocomplete redaktoris ei jätka faili
lõppu, vaid täidab augu kursori kohal: mudel näeb nii eelnevat kui
järgnevat koodi. Code Llama, StarCoder2, Codestral ja DeepSeek-Coder
treeniti FIM eesmärgiga. See on põhjus, miks väike spetsialist võib
redaktoris olla parem kui suur üldmudel: ülesanne on teine ja kiirus
loeb iga klahvivajutuse juures.

**Tõenäoline:** Programmeerimiskeelte arv on turundusarv samamoodi nagu
inimkeelte arv. DeepSeek-Coder-V2 338 keelt ja StarCoder2 600+ keelt
tähendavad, et andmetes oli neid keeli, mitte et mudel neid kõiki
hästi oskab. Väikeste keelte (COBOL, Fortran, Eesti enda X-tee ja
riigisüsteemide vana kood) kvaliteeti eraldi ei mõõdeta peaaegu kunagi.

## 2. Copiloti mudelivahetused: üks toode, palju mudeleid

**Fakt:** GitHub Copilot ei ole kunagi olnud üks mudel. Ajalugu
GitHubi enda sõnastuses ja trackerite järgi:

| Kuupäev | Mis muutus |
|---|---|
| 2021-06-29 | Copilot technical preview, Codex sees |
| 2022-06 | Copilot üldiselt kättesaadav, tasuline |
| 2023 | Copilot Chat GPT-3.5, hiljem GPT-4 peal; autocomplete eraldi väiksem mudel |
| 2024-10-29 | Mitme firma valik: Claude 3.5 Sonnet, Gemini 1.5 Pro, GPT-4o, o1-preview, o1-mini Copilot Chat'is. GitHubi lause: "ei ole ühte mudelit, mis valitseks kõiki olukordi" |
| 2025-02-24 | Agent mode VS Code'is |
| 2025-03-27 | Autocomplete mudel vahetati: GPT-4o mini baasil uus completion mudel, treenitud 275 000+ repol 30+ keeles, asendas GPT-3.5-turbo baasil "copilot-codex" mudeli |
| 2025-09-25 | Copilot coding agent (pilveagent) üldiselt kättesaadav |
| 2026-02-09 | GPT-5.3-Codex Copilotis |
| 2026-02-25 | Copilot CLI üldiselt kättesaadav |
| 2026-03-18 | GPT-5.3-Codex nimetati Copiloti esimeseks LTS mudeliks, garanteeritud kuni 04.02.2027 Business/Enterprise plaanidele |

Allikad: [GitHubi multi-model teade 2024-10-29](https://blog.github.com/news-insights/product-news/bringing-developer-choice-to-copilot/),
[Codexi ajalugu](https://codex.danielvaughan.com/2026/04/11/codex-model-history-from-copilot-to-gpt-5-4/),
[tööriistade võrdlus 2026](https://arte.itlibra.com/en/articles/cursor-vs-claude-code-vs-github-copilot-vs-codex-comparison).

**Fakt:** Mudeli valik Copilotis kehtib chat'i ja agendi kohta.
Autocomplete, koodiülevaatus, turvaparandused ja taustatööd võivad
kasutada teisi, nimetamata mudeleid. Kasutaja valib nähtava mudeli,
varjatud mudelid valib GitHub.

**Teooria:** LTS lubadus on uus asi mudelite maailmas ja tuli
ettevõtete nõudmisel: kui mudel vahetub vaikselt, muutub ka toodangu
käitumine ja ükski audit ei kordu. Pakis 10 leitud vaikne asendus
(GPT-6 Sol sept/okt) ja siinne LTS on sama probleemi kaks poolt:
tarbijale vahetatakse, ettevõttele garanteeritakse.

## 3. SWE-agendid: scaffold on pool tootest

**Fakt:** Mõõtmise ühik muutus. HumanEval (2021) on 164 käsitsi
kirjutatud Pythoni funktsiooni. SWE-bench (oktoober 2023, Princeton)
on 2294 päris GitHubi probleemi 12 Pythoni repost: anna probleem ja
vana commit, nõua parandust, mis läbib projekti testid. Esimene
tugev baas (Claude 2 + BM25 otsing) lahendas 1,96%.

| Kuupäev | Samm | Skoor ja meetod |
|---|---|---|
| 2023-10 | SWE-bench | Claude 2 + retrieval 1,96% täiskomplektist 2294 ülesannet |
| 2024-03 | Devin (Cognition) | 13,86% 570 ülesande juhuslikul valimil, firma teade |
| 2024-04-02 | SWE-agent (Princeton, MIT) | GPT-4 Turbo + Agent-Computer Interface: 286/2294 = 12,47% pass@1 |
| 2024-08-13 | SWE-bench Verified (OpenAI + Princeton) | 500 inimese kontrollitud ülesannet; 93 arendajat vaatas 1699 ülesannet, 68,3% filtreeriti välja vigase või ebaõiglase testina. GPT-4o baas 33,2% |
| 2025 | Claude Sonnet liin + Aider / SWE-agent / OpenHands | 40–55% Verified, scaffoldist sõltuvalt |
| 2025-07 | Qwen3-Coder-480B | 69,6% Verified, tootja mõõtmine |
| 2026-02 | Qwen3-Coder-Next 80B/3B aktiivne | 70,6% Verified, tootja raport; väiksem aktiivne osa kui 480B mudelil, kõrgem skoor agent-RL treeningu tõttu |
| 2026-12-10 | ZAYA1.5-8B-Diffusion | 61,1% Verified Hermes scaffoldis, tootja mõõtmine, sõltumatult kordamata |

Allikad: [SWE-bench ja SWE-agent süvaülevaade](https://awesome.papernotes.org/en/era5_genai_explosion/2024_swe_bench/),
[SWE-agent](https://aiwiki.ai/wiki/swe_agent),
[agentide maastik 2026](https://www.thenewengineer.dev/lessons/15-autonomous-systems--09-coding-agent-landscape).

**Fakt:** Sama mudel, teine scaffold, teine skoor. Üks 2026 ülevaade
annab Claude Sonnet 4.5 kohta SWE-agent v1 peal 43,2% ja Cline
autonoomses scaffoldis 59,8% samal SWE-bench Verified komplektil.
Erinevus 16,6 punkti tuleb otsingust, failivaatest, redigeerimise
viisist, testide käivitamisest ja ajaloo haldusest, mitte kaaludest.

**Fakt:** OpenHands (endine OpenDevin, All Hands AI, MIT) tegi teise
panuse kui SWE-agent: mudel ei väljasta JSON tööriistakutsungeid,
vaid Pythoni koodi, mille kernel Dockeris käivitab (CodeAct).
Devstral treeniti just selle agendi jaoks. Mudel ja scaffold
treenitakse nüüd koos.

**Teooria:** Agentide treeningandmed on uus kitsaskoht. Qwen3-Coder-Next
800 000 käivitatavat ülesannet ja SWE-at-Scale 2720 mitme käigu
trajektoori 69 repost (detsember 2026, Qwen3.5-9B peenhäälestus tõstis
Verified 43,2% pealt 57,0% peale) näitavad sama: kes omab
käivitatavate ülesannete tehast, omab järgmist põlvkonda. Koodi puhul
on tehas võimalik, sest test on kontrollija.

## 4. Mõõdupuu laguneb: benchmarkide ajalugu lühidalt

**Fakt:** Kolm põlvkonda mõõdupuid, igaüks kulus läbi.

1. **HumanEval (2021):** Codex 28,8% pass@1. EvalPlus (2023) lisas
   umbes 80 korda rohkem teste ja skoorid langesid kuni 19–29 punkti;
   nõrgad testid olid mudeleid valesti järjestanud. 2026 on frontier
   mudelid 91–99% vahemikus, test ei erista enam kedagi.
2. **LiveCodeBench (2024):** võistlusprogrammeerimise ülesanded
   kuupäevaga; mudelit hinnatakse ainult ülesannetel, mis ilmusid
   pärast tema treeningu lõppu. Saastumise vastane kujundus.
3. **SWE-bench Verified (2024):** 500 ülesannet. OpenAI lõpetas selle
   raporteerimise 23.02.2026: audit leidis, et 138 raskest ülesandest
   59,4% testid lükkasid funktsionaalselt õige paranduse tagasi
   (vähemalt 16,4% kogu komplektist) ja frontier mudelid suutsid
   viiteparanduste detaile peast korrata, mis viitab saastumisele.
   OpenAI soovitas SWE-bench Pro'd (Scale AI, 1865 ülesannet), siis
   võttis soovituse 08.07.2026 tagasi: umbes 30% Pro avalikest
   ülesannetest hinnati katkiseks.

Allikad: [benchmarkide ülevaade](https://ai.noblerworks.com/explainers/benchmarks/math-and-code/),
[SWE-bench selgitus detsember 2026](https://orkio.si/blog/ai-coding-benchmarks),
[BenchLM Verified tabel 12.12.2026](https://benchlm.ai/benchmarks/swe-bench-verified).

**Fakt:** Loendusmeetod otsustab pildi ka siin. BenchLM tabelis
(12.12.2026, 119 mudelit, peamiselt laborite enda teatatud skoorid)
juhib Claude Opus 5 tulemusega 96%. Epoch AI enda ühtses scaffoldis
(14.12.2026 lugemine, 31 mudelit) on kõrgeim Claude Opus 4.7
tulemusega 83,5%. Kaggle'i mini-swe-agent 2.4.6 tabelis (30.11.2026)
on Claude Opus 5.5 98,2% hinnaga 1,79 dollarit ülesande kohta ja
GPT-6 Luna 74,8% hinnaga 0,02 dollarit. Kõik kolm arvu on "tõesed"
oma meetodiga. Võrreldav on ainult sama scaffold, sama eelarve,
sama kuupäev.

Allikad: [Epoch SWE-bench Verified Fanetti kaudu](https://www.fanettiai.com/benchmarks/tests/swe/),
[Kaggle SWE-bench Verified](https://www.kaggle.com/benchmarks/swe-bench/swe-bench-verified).

**Teooria:** Koodi mõõtmine jõudis samasse kohta nagu eesti keele
mõõtmine pakis 12: ühte edetabelit ei ole. Aus kaart vajab nelja
arvu korraga: lahendatud protsent, hind ülesande kohta, aeg ja
scaffold. Pakis 13 reasoning hinna loogika kehtib siin otse.

## 5. Detsembri 2026 uudised selles liinis

Kontrollitud 14.12.2026 runis; viimase 45 minuti sees uut koodimudelit
ei ilmunud, nädala sees ilmus mitu.

- **Fakt:** GPT-6.3 Astra ilmus 11.12.2026 Codexis ja API-s,
  positsioneeritud koodi ja professionaalse töö mudelina, persistent
  mode ainult Codexis ja API-s. [ülevaade](https://jiyusen.com/7-hot-ai-tools-this-week-gpt-6-3-astra-claude-duet-lumo-code-and-more-december-2026/)
- **Fakt:** Proton Lumo Code 10.12.2026: terminali koodiagent
  macOS/Windows/Linux, OpenAI-ühilduv Lumo API; avalik repo ei ole
  veel väljaspool Protonit ehitatav. Privaatsus kui müügiargument
  koodiagendis on uus nurk. Samas allikas.
- **Tõenäoline:** Microsoft MAI Code 2.1 teatatud 10.12.2026,
  Artificial Analysis coding index 53 umbes 0,52 dollari eest
  ülesande kohta; avalik API ja mudelikaart puuduvad veel. Samas
  allikas, kaart järjekorda.
- **Fakt:** Amazon Ergo 01.12.2026 (tabelis üleval) ja ZAYA1.5
  diffusion 10.12.2026 on juba järjekorras punktis 13, siin ainult
  koodinurk: mõlemad müüvad ennast agentic coding mudelina, üks
  skaala ja hinna, teine kiiruse ja väikese aktiivse osaga.

## 6. Eesti nurk

**Fakt:** Eestikeelset koodimudelit ei ole; koodimudelite treeningus
on eesti keel kommentaaride ja dokumentatsiooni kaudu väike osa.
Eesti arendaja kasutab samu mudeleid, mis kõik teised, aga tema
ülesanded (X-tee, eesti riigisüsteemid, eestikeelsed veateated ja
äriloogika) ei ole üheski benchmarkis.

**Teooria:** Eesti mõõtmise auk on siin sama kujuga nagu pakkides 12
ja 19: vaja oleks väikest eestikeelsete ülesannete komplekti
(issue eesti keeles, repo päris, testid olemas), et võrrelda
avatud Qwen/DeepSeek/Ergo mudeleid kinniste Claude/GPT mudelitega
hinna ja lahenduse järgi. See on tehtav ühe inimese nädalaga ja
keegi ei ole seda teinud. Järjekorda pandud.

## Kuumad leiud

1. **Fakt:** Spetsialist suri ja sündis uuesti. Codex suleti
   23.03.2023, sest üldmudel oli parem; GPT-5.3-Codex 05.02.2026 ja
   Qwen3-Coder tõid spetsialiseerimise tagasi, aga agentide töövoo
   peale treenituna. Miks oluline: spetsialiseerimise ühik ei ole
   enam teema, vaid töövoog.
2. **Fakt:** Scaffold on mõõdetavalt pool tootest: sama Claude
   Sonnet 4.5 sai 43,2% ja 59,8% kahe scaffoldiga samal testil.
   Miks oluline: mudeli ostmine ilma scaffoldita on poolik ost;
   avatud scaffold (SWE-agent, OpenHands, mõlemad MIT) on
   läbirääkimisjõud.
3. **Fakt:** Mõõdupuu lagunes kolm korda: HumanEval küllastus,
   SWE-bench Verified saastumine ja vigased testid (OpenAI lõpetas
   raporteerimise 23.02.2026), SWE-bench Pro umbes 30% katkiseid
   ülesandeid (soovitus võeti tagasi 08.07.2026). Miks oluline:
   96% ja 83,5% "sama" testi peal on mõlemad tõesed eri meetodiga.
4. **Fakt:** Avatud koodimudel jõudis agentide tasemele: Qwen3-Coder
   480B Apache 2.0, Qwen3-Coder-Next 80B/3B aktiivne 70,6% tootja
   mõõtmisel, Ergo 1,1T kaalud avalikud, ZAYA1.5 diffusion 1,3B
   aktiivsega 61,1%. Miks oluline: kohalik või ise majutatud
   koodiagent ei ole enam mänguasi.
5. **Teooria:** Käivitatavate ülesannete tehas on järgmine
   kitsaskoht. Koodis on kontrollija olemas (testid), seepärast
   liikus valdkond esimesena autocomplete'ilt agentidele ja
   RL treeningule. Valdkonnad ilma kontrollijata jäävad
   autocomplete'i tasemele kauemaks.

## Järjekorda lisatud

- MAI Code 2.1 ja Proton Lumo Code kaardid algallikatest: mudel,
  hind ülesande kohta, privaatsusväide, ehitatavus.
- Terminal-Bench 4.1 ja FrontierCode 2.0 kui SWE-bench järglased:
  ülesannete arv, kontrollijad, kes juhib ühtse scaffoldiga.
- Eesti koodiülesannete komplekt: disain, 20–50 ülesannet,
  avatud vs kinnised mudelid hinna ja lahenduse järgi.
- Copiloti varjatud mudelite kataloog: autocomplete, review,
  security, taustatööd — mis mudel kus, mis on avalik, mis mitte.
