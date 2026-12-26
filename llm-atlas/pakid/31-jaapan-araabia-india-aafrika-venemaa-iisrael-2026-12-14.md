# Pakk 31 — Jaapani väikemudelid, araabia murded, India kõne ja koodivahetus, Aafrika väikemudelid, Venemaa ja Iisrael

Kuupäev: 2026-12-14 19:12 EET. Järjekorra teema 9.
Sildid: Fakt / Tõenäoline / Teooria. Iga arv koos loendusmeetodiga.
Allikad URL-idega lõpus. Tootja enda mõõtmine on märgitud tootja mõõtmiseks.

## 0. Lühivastus

**Fakt:** Kuus piirkonda näitavad kuut erinevat teed sama probleemi juurde:
keel, mida inglise baasmudel halvasti kannab.

| Piirkond | Peamine tee | Näide | Juurdepääs |
|---|---|---|---|
| Jaapan | palju oma laborid, riik katsetab | LLM-jp, PLaMo, tsuzumi, Sarashina | segamini: avatud + API |
| Araabia | murre eraldi mõõdetud | Jais 2, Falcon-H1-Arabic, Fanar 2 | osalt Apache 2.0 |
| India | kõne ja koodivahetus enne teksti | Sarvam Saaras, AI4Bharat, Bhashini | API + avatud andmed |
| Aafrika | väike nullist mudel + andmekogukond | InkubaLM-0.4B, Masakhane | CC BY-NC, avatud andmed |
| Venemaa | pank ja otsingufirma, suured avatud kaalud | GigaChat 4, AliceAI Foundation | MIT / Apache 2.0 väited |
| Iisrael | mittetulundus hoiab keelt, firma lahkub | DictaLM 3.0, AI21 Jamba | Apache 2.0 / API |

**Teooria:** Keele saatust ei otsusta keele suurus. Otsustab see, kes maksab
andmete, mõõtmise ja hoolduse eest pärast esimest release'i. Jaapanil on
kümme perekonda, Aafrikal üks 0,4B mudel ja kogukond, Iisraelil üks
mittetulundus. Eesti on Iisraeli ja Aafrika vahel, mitte Jaapani pool.

## 1. Jaapan: väike ei ole üks mudel, vaid kümme perekonda

### 1.1 Loendus

**Fakt:** Üks jälgija loendab 10 Jaapanis arendatud üldmudeli perekonda:
Sakana Fugu/Namazu, Preferred Networks PLaMo, Stockmark, NTT tsuzumi,
SoftBank Sarashina, KDDI ELYZA, Rakuten AI, Fujitsu Takane, NEC cotomi ja
NII LLM-jp. Neist kuus eeltreenivad oma mudelit nullist: PLaMo, tsuzumi,
Sarashina, cotomi, Stockmark-2 ja LLM-jp. Ülejäänud ehitavad võõra avatud
baasi peale. Loendusmeetod: jälgija perekonnaloend, uuendatud detsember
2026, mitte iga fine-tune.

**Fakt:** Teine ülevaade loendas märtsis 2026 üle 30 suure Jaapani LLM
variandi. Kaks arvu ei ole vastuolus: 10 perekonda versus 30+ varianti.

### 1.2 Tabel

| Mudel | Firma / labor | Riik | Aasta | Parameetrid | Juurdepääs | Baas |
|---|---|---|---|---|---|---|
| LLM-jp-4 / 4.1 | NII | Jaapan | 2026 | 8B, 33B; MoE 32B, aktiivne u 3,8B | Apache 2.0, allalaaditav | oma, 11,7T tokenit kaardi järgi |
| ELYZA-Thinking-1.0 | ELYZA, KDDI grupp | Jaapan | 2026-10-02 | 33B; 32B-A3B | Apache 2.0 | LLM-jp-4, enne Llama |
| GPT-OSS Swallow, Qwen3 Swallow | Institute of Science Tokyo, AIST | Jaapan | 2026-02-20 | 20B, 120B; 8B, 30B-A3B, 32B | Apache 2.0 | gpt-oss, Qwen3 |
| PLaMo 3 base / Translate | Preferred Networks, NICT | Jaapan | 2026 | 0,8B kuni 31B | kogukonna litsents, klikk | oma |
| PLaMo 3.1 Prime | Preferred Networks | Jaapan | 2026-10-27 | avaldamata | API / kohapeal | oma |
| tsuzumi 2 | NTT | Jaapan | 2025-10-20, uuendus 2026-05 | u 30B pressi järgi | kohapeal / privaatpilv, üks GPU | oma |
| Sarashina3 mini / nano | SB Intuitions, SoftBank | Jaapan | 2026-06-30 | avaldamata, treening üle 30T tokeni | API, tasuta beeta alates 2026-10-13 | oma |
| Rakuten AI 3.0.1 | Rakuten | Jaapan | 2026-03-17, 3.0.1 nov 2026 | 671B, aktiivne 37B | Apache 2.0, värav, EL-is keelatud ühe ülevaate järgi | DeepSeek-V3-0324 kaardi järgi |
| Namazu Small | Sakana AI | Jaapan | 2026-11-25 | avaldamata | API | Nemotron 3 Nano peale treenitud |

**Fakt:** Riik on ostja, mitte ainult rahastaja. Digitaalamet valis 2026-03-06
seitse kodumaist mudelit katsetamiseks Gennai platvormil, umbes 180 000
ametnikule, 15 kandidaadi seast. Katse tulemused lubati osaliselt
2027-01. See on hoolduse mehhanism: riik annab kasutajad ja võrdluse.

**Fakt:** Tokenizer on Jaapanis omaette võistlus. PFN mõõtmisel viisakas
jaapani tekstis: PLaMo 2 2,007 märki tokeni kohta, Sarashina 2 1,946,
LLM-jp 3 1,805, Llama 3.1 1,294, GPT-4o 1,228. Meetod: PFN enda benchmark,
tootja mõõtmine. Arvutus selle tabeli põhjal: 100 000 märki on PLaMo 2-ga
u 49 826 tokenit, Llama 3.1-ga u 77 280 tokenit. Vahe u 1,55 korda.

**Tõenäoline:** Jaapani väikemudel ei võida suurust, võidab märgihinda ja
riigi katset. Eesti paralleel on TildeOpen tokeniser pakist 12: sama
mehhanism, väiksem raha.

## 2. Araabia: kirjakeel ja murre on kaks eri keelt

### 2.1 Loendus ja mõõtmine

**Fakt:** Üks ülevaade loendas 15 araabia-keskset või araabia kohandusega
tekstimudelit augustist 2023 kuni 2026-10-14, tehniliste raportite, kaartide
ja litsentside põhjal. Detsembrist 2025 kuni oktoobrini 2026 tulid Jais 2,
Falcon-H1-Arabic, Fanar 2.0 ja Falcon-Emirati.

**Fakt:** DialectalArabicMMLU, LREC 2026: 3000 küsimust käsitsi tõlgitud ja
kohandatud viide murdesse — Süüria, Egiptus, Emiraadid, Saudi, Maroko —
kokku 15 000 paari, inglise ja kirjakeelega 22 000. Testiti 19 avatud
kaaluga mudelit 1B kuni 13B. Tulemus: murrete vahe suur, kirjakeele skoor
ei ennusta murret.

**Fakt:** Samas tabelis kirjakeel / murrete keskmine: Falcon-H1-7B 62,4 /
63,5, Nile-Chat-12B 63,8 / 60,3, Fanar-1-9B 61,3 / 58,3, ALLaM-7B 60,3 /
55,6, Jais-13b-chat 52,0 / 47,6. Qwen3-4B kirjakeel 31,2, murded 54,3 —
vastupidine muster. Meetod: 19 mudelit, üks benchmark, 2026.

**Fakt:** Alyah test, TII, jaanuar 2026: käsitsi kirjutatud emiraadi murde
küsimused tervituste, kommete, pärandi ja luule kohta. Väike TII araabia
mudel 82%, ALLaM 77%, umbes kümme korda suurem Qwen 75%, Llama 70%.
Falcon-Emirati, 2026-10-06, peaaegu 85% instituudi järgi.

**Fakt:** Mudel saab murdest aru, aga vastab kirjakeeles. TII hinnatud
testis Falcon-Emirati-7B vastas emiraadi murdes truudusega 0,52, neli
teist mudelit 0,05 või vähem. Arusaamine ja rääkimine on eri oskused.

**Fakt:** Kõne on nõrgim lüli. Ühel Saudi tele testil tegid avatud
tuvastajad khaliji murdes 48% kuni 93% sõnavigu, kirjakeeles 19% kuni 66%.
Meetod: Sada test, Open Universal Arabic ASR Leaderboard.

### 2.2 Tabel

| Mudel | Firma / labor | Riik | Aasta | Parameetrid | Juurdepääs |
|---|---|---|---|---|---|
| Jais 2 | Inception, MBZUAI, Cerebras | AÜE | 2025-12-09 | 8B, 70B | Apache 2.0, nullist |
| Falcon-H1-Arabic | TII | AÜE | 2026-01-05 | 3B, 7B, 34B | osalt teenusena ülevaate kontrolli ajal |
| Falcon-Emirati | TII | AÜE | 2026-10-06 | 7B klass | instituudi teade |
| Fanar 2 | QCRI | Katar | 2026 | 27B instruct | Apache 2.0 ülevaate järgi |
| ALLaM | Saudi labor | Saudi Araabia | 2025-2026 | 7B, 34B | 34B teenusena kontrolli ajal |
| AceGPT | ülikoolitiim | AÜE / Hiina seos | 2024-2026 | 32B klass | Apache 2.0 ülevaate järgi |

**Teooria:** Araabia õppetund Eestile: ametlik keel ja igapäevane keel
vajavad eri testi. Eesti puhul on see kirjakeel versus kõnekeel, murded
ja vene-eesti koodivahetus. Üks eesti skoor peidab selle vahe ära, nagu
kirjakeele skoor peitis murde.

## 3. India: kõne ja koodivahetus on toode, tekst on kõrvalasi

**Fakt:** India põhiseaduses on 22 ametlikku keelt, 2011 loendus lisas 99
keelt. Helistaja vahetab keelt lause sees: Hinglish on hindi grammatika
inglise sõnadega, sageli ladina kirjas.

**Fakt:** Kolm kihti. Sarvam AI: äri, Saaras V4 kõnetuvastus
2026-09-25, 22 keelt pluss inglise, häälestatud 8 kHz telefonikõnele;
Bulbul V4 Flash kõnesüntees 2026-10-13, 11 keelt, alla 250 ms esimese
helini tootja järgi. AI4Bharat, IIT Madras: avatud andmed ja mudelid.
Bhashini: riigi platvorm, kõneteenused 22 keeles, tekstiteenused 36
keeles, üle 350 mudeli ja andmestiku.

**Fakt:** IndicVoices: 7348 tundi kõnet, 16 237 kõnelejat, 145 ringkonda,
22 keelt, 2024. Uuem ülevaade nimetab 12 000 tundi, 22 563 kõnelejat,
208 ringkonda. Kaks arvu, kaks lugemiskuupäeva — andmestik kasvas.
IndicWhisper treeniti 10,7 tuhande tunni peal 12 keeles ja võitis 59
Vistaar benchmarkist 39-l madalaima WER-iga.

**Fakt:** Koodivahetuse väljund on omaette režiim. Saaras annab neli
vormi: emakeelne kiri, ladina transliteratsioon, koodisegatud vorm kus
inglise sõnad jäävad ladina kirja, või inglise tõlge. WER karistab õiget
vastust vales kirjas: inglise sõna Devanagari kirjas loetakse veaks.

**Fakt:** Sarvam avaldas 2026 alguses avatud kaaluga 30B ja 105B MoE
mudelid Apache 2.0 all, treenitud Indias IndiaAI Mission arvutusega.
Sarvam on üks 12 organisatsioonist, kelle riik valis; toetus 246,72 crore
ruupiat raha ja arvutust valitsuse teate järgi. BharatGen Param2, 17B MoE,
tuli veebruaris 2026.

| Kiht | Tegija | Mis on avatud | Mis on teenus |
|---|---|---|---|
| Andmed | AI4Bharat | IndicVoices, benchmarkid | — |
| Platvorm | Bhashini, riik | ULCA kataloog | API-d 22 keeles |
| Toode | Sarvam | 30B, 105B kaalud Apache 2.0 | Saaras, Bulbul API |
| Konsortsium | BharatGen | Param2 teade | riigi summiti toode |

**Teooria:** India järjestus on kõne, siis tekst. Eesti järjestus pakist 19
on sama: TalTech kuulab, Tartu räägib. Vahe on skaala: India riik ostab
22 keelt korraga, Eesti üks keel korraga. Koodivahetuse režiim puudub
eesti toodetel teadaolevalt — vene-eesti ja inglise-eesti segakõne on
auk, mitte tõestatud puudumine.

## 4. Aafrika: 0,4B nullist ja kogukond andmete taga

**Fakt:** InkubaLM-0.4B, Lelapa AI, Lõuna-Aafrika, oktoober 2024: 0,422B
parameetrit, nullist treenitud, 2,4 miljardit tokenit, sellest 1,9
miljardit viies aafrika keeles — isiZulu, joruba, hausa, suahiili,
isiXhosa — pluss inglise ja prantsuse. Litsents CC BY-NC 4.0, äriline
kasutus vajab luba. Arhitektuur LLaMA-7B disaini järgi, kaalud oma.

**Fakt:** N-ATLaS, Nigeeria, teatatud 2025-09-21: joruba, hausa, igbo ja
Nigeeria inglise. Sõltumatu hindamine käsitleb seda Llama-3-8B
fine-tune'ina, mitte nullist mudelina. Nigeerias on üle 500 keele
ministeeriumi järgi.

**Fakt:** Masakhane ei ole mudel, on kogukond: üle 2000 liikme, andmestikud
ja benchmarkid kümnetele keeltele. MasakhaNER 2.0 katab 20 keelt,
MasakhaNEWS 16 keelt. AFROBENCH hindab 64 aafrika keelt. Jacaranda Health
UlizaLlama, Keenia: viis keelt, emade tervis, avatud. Lesan, Etioopia:
amhari ja tigrinja tõlge võitis testitud paaridel Google ja Microsoft
tõlget ühe ülevaate järgi.

**Fakt:** Loendusmeetodi hoiatus: Aafrikas on üle 2000 elava keele ühe
ülevaate järgi, Lanfrica kataloogib 2500+ keele uurimist. 2025 ülevaade:
käputäis keeli on kindlalt toetatud, enamik on toetamata. Septembri 2026
DataLens Africa edetabeli järgi on aafrika keelte benchmarkide tipus
endiselt enamasti välismaised mudelid.

**Teooria:** InkubaLM on Eesti suurusklassi aus näide: 0,4B, 2,4B tokenit,
viis keelt. See ei võida üldmudelit, see hoiab keele sees ja jookseb
odavalt. Eesti 1,3 miljonit kõnelejat on ühe aafrika keele mõõtu, mitte
Jaapani mõõtu. Masakhane mudel — andmed ja benchmark enne mudelit — on
Eestile lähemal kui Sarashina mudel.

## 5. Venemaa: pank ja otsing, suured kaalud avatud väitega

**Fakt:** GigaChat 4, Sber, 2026-11-26: 708B MoE, aktiivne 41B, kontekst
1 048 576 tokenit, MIT litsents 708B mudelil, 37B õde mitteärilise
litsentsiga. Arhitektuur: 256 eksperti, 8 aktiivset pluss üks jagatud,
Gated DeltaNet kihid ja hõre tähelepanu. Kõik skoorid Sberi enda
mõõtmised, sõltumatut hindamist ei leitud kahe ülevaate järgi detsembri
alguses.

**Fakt:** AliceAI-Foundation-80B-A3B-Base, Yandex, tehniline raport
2026-11-25: 80B, aktiivne 3B, kontekst 262 144, Apache 2.0, nullist
eeltreenitud, ilma järelteeningu ja joonduseta, kaart ütleb otse et see
ei ole valmis toode. Kaart avaldab ka treeningvea ekspertide skoorides.
Alice AI lipulaev teenuses on 235B MoE ja kinnine ühe ülevaate järgi.

**Fakt:** T-pro 2.0, T-Technologies: avatud kaalud Apache 2.0, Qwen baas,
optimeeritud kirillitsa tokeniser, EAGLE spekulatiivne dekodeerimine,
T-Wix 500k juhendkorpus, T-Math vene olümpiaadimatemaatika benchmark.
Paber EACL 2026.

**Fakt:** Vene keele pime eelistusedetabel, november 2026 snapshot, 112
mudelit, hääled kuni 2026-11-09: GigaChat 3.5 seitsmes 1121 Elo, liider
Gemini 3 Pro Preview 1199, vahe 78 punkti. Alice AI LLM kahekümnes 1069,
T-pro-it-2.0 kolmekümne kuues 1024. Meetod: eelistushääled vene keeles,
mitte eksam.

| Mudel | Firma | Riik | Aasta | Parameetrid | Juurdepääs |
|---|---|---|---|---|---|
| GigaChat 4 | Sber | Venemaa | 2026-11-26 | 708B, aktiivne 41B | MIT väide, HF |
| GigaChat 3.5 Ultra / Omni | Sber | Venemaa | 2026-07 / 11 | 432B, aktiivne 28B | MIT väide |
| AliceAI Foundation 80B | Yandex | Venemaa | 2026-11-25 | 80B, aktiivne 3B | Apache 2.0, base |
| Alice AI LLM | Yandex | Venemaa | 2026 | 235B MoE | kinnine teenus |
| T-pro 2.0 / 2.1 | T-Technologies | Venemaa | 2026 | 32B Qwen baas | Apache 2.0 |

**Tõenäoline:** Venemaa avatus on kaalude avatus, mitte andmete avatus.
Skoorid on tootja omad. Eesti jaoks on see naabri kaart: vene keele
mudel on tugev ja avatud kaaluga, eesti-vene koodivahetuse test puudub
mõlemal poolel teadaolevalt.

## 6. Iisrael: firma lahkub, mittetulundus jääb

**Fakt:** AI21 Labs, Tel Aviv, asutatud 2017: Jurassic ja Jamba perekond.
Mais 2026 teatas firma enamiku töötajate koondamisest ja Calcalisti järgi
Jamba arenduse lõpetamisest; Maestro agentplatvorm jäi põhiliseks
tooteks. Wordtune suleti aprillis 2025 ühe ülevaate järgi. Jamba API
aliaste seis: jamba-large-1.7-2025-07 ja jamba-mini-2-2026-01 ühe
kontrolli järgi.

**Fakt:** DictaLM 3.0, DICTA mittetulundus koos riikliku NLP programmiga,
paber arXiv 2602.02104, 2026-02-02: kolm suurust — 24B Mistral Small 3.1
baasilt, 12B Nemotron Nano V2 hübriid-SSM baasilt, 1,7B Qwen3 baasilt.
Kõik jätkuvalt eeltreenitud umbes 150B tokenil, 75% heebrea ja 25%
inglise, kontekst 65k tokenit, umbes 26k heebrea sõna. Apache 2.0,
Hugging Face, base ja chat, tööriistakutsed.

**Fakt:** Dicta tõi ka mõõtmise: heebrea chat benchmark tõlke, kokkuvõtte,
Winograd, Iisraeli trivia ja nikud ehk vokaalimärkide lisamisega.
Open Hebrew LLM Leaderboard hindab kuut ülesannet. Nikud on keelespetsiifiline
ülesanne, mida üldmudel ei tea vajada — nagu eesti käändevormid.

**Teooria:** Iisrael on Eesti lähim peegel: väike keel, tugev tehnoloogiasektor,
äriline labor lahkub keele juurest, mittetulundus ja riiklik programm
hoiavad avatud mudelit ja benchmarki. TartuNLP ja Dicta on sama roll.
Vahe: Dicta avaldab 1,7B servamudeli ja 24B lipulaeva ühe perekonnana.

## 7. Uudiste kontroll 2026-12-14

**Fakt:** DeepSeek-V4.1-Flash-1214 ilmus täna, 2026-12-14. Kaks allikat
lähevad kaalude osas lahku: üks ütleb MIT kaalud Hugging Face'is ja
ModelScope'is, teine ütleb et allalaadimislinki ei ole ja uusim võimekus
tuli API kaudu. API nimi deepseek-flash ja hind muutmata mõlema järgi.
Terminal-Bench 4.1 tõus 39,2 pealt 61,1 peale tootja mõõtmisel.
Vastuolu ise on leid: kaalude olemasolu tuleb kontrollida repo, mitte
teate järgi. Järjekorras on see teemana 73 juba olemas, sinna lisandub
kaalude kontroll.

**Fakt:** Bienenelfe-Mini, Aleph Alpha, teatatud detsembri alguses ja
uudistes 2026-12-14: 11,9B MoE, aktiivne 0,65B, saksa-inglise, Apache 2.0,
üks GPU, treeningu vahecheckpointid avatud. See on järjekorra teema 10
osa, mitte uus teema.

## 8. Süntees Eesti nurga alt

1. **Fakt:** Tokenizeri hind on mõõdetav ja suur: Jaapanis 1,55 korda
   PFN tabeli arvutuse järgi, Eestis 2,26 korda pakist 12. Keelemudeli
   kaart ilma tokeniseri hinnata on poolik.
2. **Fakt:** Murre ja kõnekeel on eri test: araabia kirjakeel 62,4 ja
   murded 63,5 ühel mudelil, teisel 31,2 ja 54,3. Üks skoor valetab.
3. **Teooria:** Eesti vajab kolme asja Dicta ja Masakhane eeskujul:
   avatud perekond mitmes suuruses, keelespetsiifiline benchmark
   käändevormide ja koodivahetusega, hooldaja kes ei lahku. Mudel üksi
   ei ole taristu.
4. **Teooria:** Riik ostjana on Jaapani ja India ühine mehhanism: Gennai
   180 000 ametnikku, Bhashini 22 keelt. Bürokratt pakist 30 on Eesti
   sama koht, mudelikiht on seal veel teadmata.

## 9. Järjekorda lisatud

- Jaapani Gennai katse tulemused 2027-01: milline seitsmest jääb, millise
  mõõduga.
- Eesti kõnekeele ja koodivahetuse test: vene-eesti ja inglise-eesti
  segakõne ASR ja LLM, araabia murdetesti eeskujul.
- DictaLM 3.0 ja EstLLM võrdlus ühe protokolliga: 1,7B servamudel, nikud
  versus käändevormid.
- InkubaLM järglane ja Lelapa Vulavula API seis: kas 0,4B kasvab või jääb
  sümboliks.
- GigaChat 4 ja AliceAI Foundation sõltumatu hindamine: kas MIT ja
  Apache väited ja skoorid peavad.
- AI21 Jamba pension: API aliase seis ja kaalude saatus pärast arenduse
  lõpetamist.

## Allikad

- https://flexicloud.co/blogs/japanese-korean-ai-models-gpus
- https://asiaai.fyi/guides/japan-frontier-models-tracker/
- https://www.hpcwire.com/off-the-wire/nvidia-showcases-japanese-ai-development-built-on-nemotron-models/
- https://www.techiesjournal.com/preferred-networks-plamo-japan-ai-ecosystem/14054/
- https://aclanthology.org/2026.lrec-1.251.pdf
- https://qantara.systems/insights/arabic-language-models
- https://innerbrat.org/andyf/articles/arabic-dialect-benchmarks/
- https://www.azrty.com/blog/best-arabic-llm-for-business-jais-2-falcon-or-gpt-5
- https://www.extendfuture.com/blog/voice-agents-for-india/
- https://www.rapidxai.com/guides/indian-language-voice-ai/
- https://www.gepton.com/services/custom-ai-development/indian-language-ai
- https://thearchitecthighlevel.com/2026/11/25/african-ai-models-inkubalm-natlas-masakhane/
- https://huggingface.co/lelapa/InkubaLM-0.4B
- https://betar.africa/2026/03/29/africa-language-ai-infrastructure-stack-2026/
- https://aclanthology.org/2026.eacl-demo.22.pdf
- https://aiworldwire.org/articles/russia-open-weight-gigachat-4-yandex-aliceai/
- https://aibuzzwire.news/en/article/sber-gigachat-4-open-weights-708b-1m-token-context-mit-license-deepseek-glm
- https://app.hamidun.com/en/news/17830/gigachat-7th-in-the-world-on-a-blind-russian-language-rankin
- https://dicta.org.il/dicta-lm-3
- https://arxiv.org/abs/2602.02104
- https://wiki-ai.co.il/israeli-ai-startup-map/en/
- https://www.ainvest.com/news/deepseeks-new-model-has-no-download-link-2612/
- https://aiexplorershub.com/news/2026-12-14-deepseek-ships-v4-1-flash-1214-as-open-mit-weights-with-terminal-bench-4-1-up-fr/
- https://english.khabaree.com/ai/2026/12/14/aleph-alpha-releases-11-9b-open-weight-ai-model-bienenelfe-mini.html
