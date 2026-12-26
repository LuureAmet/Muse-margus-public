# Pakk 55 — Suveräänsus kaks kuju ühel päeval: Korea AI for All ja Viridian-1-8B

Kuupäev: 2026-12-15 13:12 EET run. Uudiste kontrolli pakk: järjekorra
ülemised teemad nõuavad GPU-d/kontosid või on 6 kuu kordus (32), aga
täna käivitus Lõuna-Korea riiklik AI for All ja eile õhtul ilmus
ai-forever Viridian-1-8B eelvaade. Mõlemad on suveräänsuse küsimus,
vastupidiste kihtidega: Korea avab juurdepääsu ja hoiab kaalud kinni,
Viridian avab kaalud, andmed ja retsepti ning toodet ei müü.

## 1. Korea AI for All: riik maksab, kolm konsortsiumi käitavad

**Fakt:** 15.12.2026 kell 10.00 Seouli aja järgi käivitus AI for All
(korea hüüdnimi Modu AI): kolm tasuta ja piiramatu põhilise
vestlusega agenti kodumaiste mudelite peal, teadus- ja
infotehnoloogiaministeeriumi programm, konsortsiumid valitud augustis,
ametlik teade 04.09.2026. Avalik katse 15.–30.12 kogub täpsuse,
kallutatuse ja ohutuse tagasisidet, testijate seas 80 AI Safety
Guardiansi liiget. Lubadus: üldvestlus ja riigisüsteemidega seotud
teenused tasuta vähemalt 2030. aastani.

| Teenus | Käitaja/riik | Kanal | Mudelid plaani järgi | Kasutus |
|---|---|---|---|---|
| A.ll | SK Telecom, Lõuna-Korea | telefonikõne ja SMS 1532-1000, äpp, veeb | A.X K2, Solar Open 2, Motif 3, K-EXAONE 2.0 | 79 liiki riigidokumente, KTX rongipiletid, helistab poodi/asutusse kasutaja loal |
| EeumCube | KT, Lõuna-Korea | telefon 100, TV (Genie TV), äpp, veeb | Mi:dm K Pro 2.5, Solar Pro 4, Motif 3 | seitse erialaagenti: kinnisvara, rahandus, haridus, sotsiaalabi jt |
| Dr. TalkTalk | Kakao + LG, Lõuna-Korea | KakaoTalk sees, äpp, veeb | Kanana, EXAONE, K-EXAONE 2.0 | piletid otsingust maksmiseni, Hangul dokumentide toimetamine, toetuste teated |

**Fakt:** Mudelite nimekiri on augusti valikuteate plaanidest;
tootmises jooksvate versioonide loendit ei ole avaldatud. Osalejate
loendus lahkneb meetodist: ühes loenduses 51 firmat (sh kiibifirmad
FuriosaAI ja Rebellions, mudelifirma Upstage), teises konsortsiumide
liikmed 19 + 14 + 16 = 49. Mõlemad arvud jäävad registrisse oma
meetodiga.

**Fakt:** 2027 eelarve umbes 250 miljardit wonni (umbes 189M USD):
umbes 170 miljardit arvutuse rendile, 30 miljardit käitamisele
(10 miljardit konsortsiumi kohta), 50 miljardit erialastele agentidele
väliste firmadega. Eraldi umbes 203 miljardit wonni offline AI for All
salongidele, kus inimesi õpetatakse kasutama. Arvutusraha eeldus ühe
kirjelduse järgi 10 miljonit igapäevast kasutajat; 2026 lubati 512
NVIDIA B200 GPU-d, 2027 rendi kirjeldus ühes allikas 2000 B200.
Ühe analüüsi arvutus: 250 miljardit wonni 23 miljoni generatiivse AI
kasutaja kohta on umbes 10 870 wonni ehk 8,20 USD kasutaja kohta
aastas — nende nimetaja, mitte riigi arv.

**Fakt:** Kvaliteediväide ilma meetodita: minister ütles detsembris
kabinetis, et teenus on umbes 90 protsenti tasuliste välismaiste
teenuste tasemest; firmad ütlevad oma testides umbes 90 protsenti
ChatGPT ja Claude tasuta versioonidest, KT ja Kakao tunnistavad
nõrkust koodis, Kakao ka pildis. Ükski teade ei nimeta benchmarki,
võrdlustoodet ega testimeetodit. Sõltumatu mõõtmine annab teise pildi:
Artificial Analysis Intelligence Index alusmudelitel 8–11 (K-EXAONE
2.0 ühes lugemises 7,6, teises 8; A.X-K2 9,0) versus tipu Anthropic
mudel 65 samal nädalal. K-EXAONE 2.0 on 150B parameetriga ja oma
suurusklassi alumises osas selle indeksi järgi.

**Teooria:** Korea suveräänsus on jaotus- ja eelarvekiht, mitte
kaalukiht. Mudelid on kodumaised, aga arvutus on renditud NVIDIA
B200 peal (170/250 miljardist ehk 68 protsenti eelarvest on
arvutusrent) ja kaalud ei ole kodanikule allalaaditavad. Vastupidine
kiht on kanal: telefonikõne, SMS ja TV ilma äpita on varjatud mudeli
loogika (pakk 22) riiklikul tasemel — juurdepääs inimestele, kes
äppi ei paigalda. Eesti jaoks kopeeritav osa ei ole 250 miljardit
wonni, vaid kuju: üks bränd, mitu käitajat, kanalid olemasolevate
harjumuste sees, riigidokumendid ja piletid kohe sees, mitte
vestlus üksi.

## 2. Viridian-1-8B: täisavatud hübriid Venemaalt

**Fakt:** ai-forever (Sber AI uurimisrühm) avaldas 14.12.2026
21:27 UTC Viridian-1-8B eelvaate. Kaart algallikast
(Hugging Face mudelikaart, loetud 15.12.2026):

| Väli | Väärtus |
|---|---|
| Nimi | Viridian-1-8B (Preview), 7 checkpointi |
| Firma/riik | ai-forever / Sber AI, Venemaa |
| Aasta | eelvaade 14.12.2026; täisrelease lubatud hiljem suurema tokenieelarve, agentic RL ja kvantiseerimisega |
| Parameetrid | 8B põhimudel + 0,25B MTP pea; salvestatud kokku 8 313 537 098 |
| Arhitektuur | hübriid decoder-only: 32 kihti, 24 KDA (Kimi Delta Attention) + 8 NoPE MLA, Attention Residuals; Flash variant Qwen Sparse Attention + liugaken + attention sinks |
| Kontekst | baas native 256K, laiendatav 1M väitega; SFT checkpoint 64K, SFT Flash efektiivne aken 256K |
| Treening | eeltreening 5,26T tokenit 4K peal, midtraining 151,03B + 150,86B + 100,12B, SFT 21,6B; kokku umbes 5,68T tokenit |
| Andmed | tootja väitel kõik avalikud lubavate litsentsidega; fookus matemaatika ja agentic ülesanded, vene keele andmed lisati midtrainingus |
| Juurdepääs | Apache 2.0 kaaludele ja koodile; täis retseptid, andmesegud, konfiguratsioonid, hindamiskood; Transformers + vLLM plugin |
| Äpid | toodet ei ole; kohalik käitamine ühe GPU peal, tööriistakutsed GCML vormis |
| Silt | Fakt kaardi kohta; benchmarkid tootja mõõtmised |

**Fakt:** Tokenieelarve suurus parameetri kohta: 5,68T / 8B on
umbes 710 tokenit parameetri kohta, Chinchilla optimaalne umbes 20.
See on SmolLM3 liini (pakk 14: umbes 3700 tokenit parameetri kohta
3B peal) keskmine aste: väike mudel treenitakse kallilt, et
käitamine oleks odav ja kohalik. Iga etapi järel model souping EMA
kaaludega — merge on siin treeningu osa, mitte kogukonna lisand
(võrdle pakk 46).

**Fakt:** Tootja benchmarkid ausa poolena: baasmudeli MMLU 70,2
(Midtrain Stage 3) versus Qwen3 8B Base 78,5 samas tabelis —
Viridian kaotab teadmises oma suurusklassi kinnisemale liidrile.
Instruct tabelis võrdlus ainult avatud mudelitega: MMLU 80,24,
MMLU-Pro 69,04, GPQA Diamond 54,55 (128K mõtlemiseelarvega, tärn
kaardil), MGSM-ru 89,2, HumanEval 94,97, IFEval 85,77. Pikk kontekst:
RULER 256K 71,0 (NIAH osa 93,2), 512K 69,1 native aknast väljas.
Kiirus ühe H100 peal vLLM-iga tootja mõõtmisel: Flash decode 256K
prompti juures 106,7 tok/s versus tihe SFT 47,5 ehk 2,24 korda;
1K prompti juures Flash on aeglasem, 107,7 versus 126,2 ehk 0,85
korda. Hõredus maksab lühikeses kontekstis ja võidab pikas.

**Fakt:** Sugupuu ületab riigipiire kolmes kohas: KDA on Kimi
(Moonshot, Hiina) delta-tähelepanu liin, MLA on DeepSeeki
(Hiina) latent-tähelepanu, Flashi hõre tähelepanu on Qweni
(Alibaba, Hiina) QSA. Vene mudel on ehitatud Hiina arhitektuuride
peale ja avaldatud Apache 2.0 all maailmale. Samal päeval ilmus
sama rühma FRIDA V2: embedding 2B Qwen3.5-2B baasil MIT ja
otsustusmudelid 1,8B ja 28B-A2.5B Qwen3.6 baasil Apache 2.0 —
otsustuskiht (pakk 36) on ka Sberi perekonnatoode.

**Tõenäoline:** Eesti keelt kaardil ei nimetata; vene keel tuli
sisse alles midtrainingus (umbes 400B tokeni etapis 5,68T seast),
sõnavara 128 256. Eesti number puudub ja tokenizeri eesti hind on
mõõtmata — auk, järjekorda pandud. Eelvaade tähendab ka seda, et
RL joondust veel ei ole: kaart hoiatab ise ohutusfiltri puudumise
eest. See on base/SFT avatus ilma kaitsekihita, vastupidine
Fable vormile (pakk 34).

## 3. Kaks kuju kõrvuti

| Kiht | Korea AI for All | Viridian-1-8B |
|---|---|---|
| Kaalud | kinni, kodumaised mudelid teenuses | Apache 2.0, 7 checkpointi koos vaheetappidega |
| Andmed/retsept | avaldamata | tootja väitel täielikult avalikud andmed + retseptid |
| Arvutus | renditud NVIDIA B200, 68 protsenti eelarvest | treeningukoht ja kiip avaldamata |
| Juurdepääs | iga kodanik tasuta, telefon/SMS/TV/äpp | kes tahab, laeb alla ja käitab ise |
| Kvaliteediväide | 90 protsenti ilma meetodita; sõltumatu indeks 8–11 vs 65 | tootja tabel, kaotus Qwen3 8B-le kaardil näha |
| Riigi roll | maksab ja korraldab, firmad käitavad | riigipanga uurimisrühm avaldab, toodet ei müü |
| Surmakindlustus | teenus sureb eelarvega 2030 järel | kaalud jäävad ka firma surma järel |

**Teooria:** Suveräänsus ei ole üks omadus, vaid kihtide valik
(pakk 18 jätk). Korea valis jaotuse ja teenuse, Viridian kaalud ja
retsepti; kumbki ei valinud kiipi. Eesti kombinatsioon pakist 18
(täisavatud baas + eesti kiht + äriline hooldus) saab siit kaks
täpsustust: jaotuskanal peab olema harjumuse sees (telefon, sõnum,
TV), mitte eraldi äpp; ja täisavatud baasi tõestus on vaheetappide
checkpointid koos retseptiga, mitte ainult lõppkaalud — Viridian
ja Prelude (pakk 18) on selle vormi kaks detsembri näidet eri
riikidest.

## Allikad

- Viridian mudelikaart: https://huggingface.co/ai-forever/Viridian-1-8B-Preview-SFT
- Viridian Flash kaart: https://huggingface.co/ai-forever/Viridian-1-8B-Preview-SFT-Flash
- Korea käivitus: https://www.koreajoongangdaily.com/business/korea-launches-free-ai-agents-nationwide/13023255
- Korea eelarve ja mudelid: https://i10x.ai/news/analysis-south-korea-ai-for-all-free-ai-agents-budget-model-scores
- Korea ülevaade: https://www.ilinmaks.com/blog/en/korea-ai-for-all
- Reutersi kokkuvõte: https://businessnews.com.my/south-korea-ai-for-all-free-service-launch/
- FRIDA V2 teade: https://www.mlllm.io/news/3941-sber-ai-forever-releases-frida-v2-two-model-lines/
