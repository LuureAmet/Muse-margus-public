# Pakk 109 — Eesti benchmarki privaatne osa: EstLLM 8 testi saastumise kontroll ja värske kaksik GSM1k eeskujul

Kuupäev: 2026-12-17 05:42 EET. Järjekorra teema 89 (pakist 30).
Küsimus: kas EstLLM 8 avalikku eesti testi mõõdavad veel keeleoskust või
juba mälu — ja kuidas ehitada privaatne osa, mis eristab need kaks?
Pluss uudiste kaart: Sabi-Noema-1.5 (17.12.2026).

Lühivastus: **kõik 8 testi on avalikud ja vähemalt pool neist on
tõlgituna või algallikana veebis ringelnud aastaid enne EstLLM-i.**
See ei tähenda, et skoorid valed on. See tähendab, et keegi ei tea,
mitu punkti on mälu. GSM1k näitas inglise matemaatikas langust kuni
8 punkti värskel kaksikul. Eesti keeles sellist kaksikut ei ole.
Selle paki protokoll ehitab selle: 8 testi värske privaatne kaksik,
ankur + rotatsioon, kanaar ja räsi, paarismõõtmine avalik vs värske.

## 1. Kaheksa testi: päritolu ja saastumisrisk

**Fakt:** EstLLM-i diskrimineeriv eesti komplekt on 8 testi:
Belebele-et, Exam-et, Grammar-et, Declension/Inflection-et,
Trivia-et, WinoGrande-et, XCOPA-et, GlobalPIQA-et. Skoorid
logitide põhjal, 0-shot (WinoGrande erand). Allikas: EstLLM paper
ja mudelikaardid (tartuNLP).

| Test | Päritolu | Avalik alates | Saastumisrisk | Miks |
|---|---|---|---|---|
| Belebele-et | Meta Belebele, FLORES lõigud tõlgitud 122 keelde | 2023 | Kõrge | Inglise originaal ja tõlked avalikud; FLORES laused treeningkorpustes |
| Exam-et | Eesti eksamiküsimused (TalTech/Tartu komplekt) | 2025 (komplekt) | Keskmine-kõrge | Eksamid ise veebis aastaid; komplekt avalik HF-il |
| Grammar-et | Eesti grammatikaülesanded | 2025 | Keskmine | Vormid korpuses legitiimselt; ülesande kuju avalik |
| Declension-et | TalTechNLP inflection_et, käändevormide genereerimine | 2025 | Madal-keskmine | Vormid on keel ise; sõnaloend avalik, genereerimine mitte valikvastus |
| Trivia-et | TalTechNLP trivia_et, 800 küsimust lauamängust "Eesti mälumäng" | 2025 | Keskmine | Küsimused mängust, mitte veebist; nüüd HF-il avalikud |
| WinoGrande-et | Tõlgitud WinoGrande (inglise 2019) | originaal 2019 | Kõrge | Inglise originaal igas korpuses; tõlge ei peida sisu |
| XCOPA-et | Tõlgitud XCOPA (inglise COPA 2011) | originaal 2011 | Kõrge | 500 lauset, aastakümme ringelnud |
| GlobalPIQA-et | Tõlgitud Global PIQA | 2025 | Keskmine | Uuem, aga avalik ja tõlgitav tagasi |

**Fakt:** TalTech eesti native benchmark (Lillepalu, Alumäe,
arXiv 2510.21193) on teine komplekt: 7 andmestikku, kõik
algupärasest eesti allikast ilma masintõlketa, 4 uut + 3 olemasolevat,
lm-eval-harness konfiguratsioonid GitHubis. Kaks komplekti kattuvad
osaliselt (Exam, Trivia, Declension, Grammar) — sama nimi eri
komplektis ei ole sama mõõtmine, nagu pakk 108 ReverseBenchil.

**Fakt:** EstLLM CPT treeningus on Eesti Rahvuskorpus (ENC)
8,6B tokenit ühe epohhina, kokku umbes 35B tokenit (8B) ja 60B
(70B). ENC sisaldab veebiteksti, ajakirjandust, ilukirjandust.
**Tõenäoline:** Exam-et ja Trivia-et küsimuste algallikad (eksamid,
mälumängu faktid) on ENC-s sees kas tekstina või faktina. See on
legitiimne keeleõpe, mitte pettus — aga see tähendab, et
"nägemata ülesanne" eeldus ei kehti ühegi avaliku eesti testi kohta,
mida EstLLM-i enda treeningkorpus puudutab.

**Teooria:** Eesti keeles on saastumise küsimus teravam kui inglise
keeles, mitte nõrgem. Inglise korpus on nii suur, et üks benchmark
lahustub. Eesti korpus on väike: ENC 8,6B tokenit on sisuliselt
kogu avalik eesti tekst. Kes treenib eesti keele peal, treenib
paratamatult ka testide algallikate peal. Seega ei saa eesti
benchmarki puhtust kunagi tõestada korpuse puhastamisega — ainult
värske kaksikuga, mida korpuses ei ole, sest see kirjutati pärast.

## 2. Mida GSM1k tegelikult näitas

**Fakt:** GSM1k (Scale AI, 2024, arXiv 2405.00332): 1205 uut
ülesannet, inimeste kirjutatud, ilma LLM abita ja ilma GSM8K
parafraseerimiseta, sobitatud inimeste lahendusmäära, sammude arvu
ja vastuse suuruse järgi. Tulemus: langus kuni 8 punkti (43,7 pealt
35,7 peale standardpromptiga), Phi ja Mistral perekondades
süstemaatiline, tippmudelitel minimaalne. Mudeli tõenäosus
genereerida GSM8K näidet korreleerus skoorivahega (Spearman
r-ruut 0,36). Andmestik hoiti avaldamata; nüüd on küsimused avalikud
ja GSM1k ise on saastatav nagu iga avalik test.

Kolm õppetundi eesti komplektile:

1. **Värske kaksik on ainus tõend.** N-gram filter püüab sõnasõnalise
   koopia, embedding filter parafraasi lävega, kanaar ainult faili,
   kus ta sees on. Ükski ei tõesta avalikku testi puhtaks.
2. **Langus ei ole ühtlane.** Perekonniti erinev: kes treenis
   benchmarki lähedal, langeb; tipp ei lange. Eesti keeles on
   ennustus vastupidine: kohandatud mudel (EstLLM) langeb värskel
   Exam/Trivia kaksikul rohkem kui üldmudel, sest tema treening
   puudutas algallikaid tihedamalt. See on mõõdetav ennustus, mitte
   süüdistus.
3. **Privaatsus aegub.** GSM1k hoiti kinni ja on nüüd avalik.
   Privaatne osa vajab rotatsiooni ja pensioniplaani algusest peale,
   mitte igavest saladust.

## 3. Protokoll: eesti värske kaksik

### 3.1 Kaks kihti

- **Ankur (privaatne, püsiv):** 8 testi x 200 ülesannet = 1600
  ülesannet, kirjutatud üks kord, kunagi avaldamata, ainult
  logitud harnessis. Mõõdab trendi ajas samade ülesannetega.
- **Rotatsioon (privaatne, värske):** iga kvartal uus 8 x 100 =
  800 ülesannet, pärast eelmise kvartali mudelite cutoff'i
  kirjutatud või uutest allikatest (värsked eksamid, uued
  mälumänguküsimused, uued tekstid). Mõõdab saastumist: avalik
  miinus rotatsioon on mälu osa hinnang.
- **Avalik kiht jääb alles:** 8 avalikku testi arenduseks ja
  võrdluseks teistega. Avalik skoor ilma värske paarita on
  poolik arv, nagu pakk 108 ID-katse ilma kasu mõõtmiseta.

### 3.2 Ülesannete kirjutamine testi kaupa

| Test | Värske kaksiku allikas | Kirjutaja |
|---|---|---|
| Belebele-et | Uus eesti tekst (uudis, ametlik dokument) + 4 valikvastust | Inimene, tekst pärast cutoff'i |
| Exam-et | Avaldamata eksamiülesanded või uued samal õppekaval | Õpetaja/ekspert |
| Grammar-et | Uued laused sama reegli kohta, haruldased vormid sees | Keeleteadlane + Vabamorf kontroll |
| Declension-et | Haruldased ja uued sõnad (uudissõnad, nimed), vormid Vabamorfiga kontrollitud | Automaatne genereerimine + inimkontroll |
| Trivia-et | Uued mälumänguküsimused, faktid pärast cutoff'i või vähetuntud | Mälumängur |
| WinoGrande-et | Uued eesti kaksiklaused, mitte tõlge | Inimene, eesti algupära |
| XCOPA-et | Uued põhjus-tagajärg laused eesti olust | Inimene |
| GlobalPIQA-et | Uued füüsilise maailma küsimused eesti kontekstis | Inimene |

**Fakt:** Declension on ainus test, mille värske kaksik on peaaegu
tasuta: vormigenereerimine uudissõnadega, õigsus Vabamorfi
analüsaatoriga kontrollitav (pakk 106: morfoloogia on keele Lean).
Siin mõõdab värske kaksik reegli õppimist, avalik test sõnaloendi
mälu. Vahe on puhas signaal.

### 3.3 Valimiarvutus

Arvutusena, p = 0,5 halvimal juhul, Wilsoni vahemik:

| Ülesandeid testi kohta | Ühe skoori SE | Kahe skoori vahe SE | Tabatav vahe (95%) |
|---|---|---|---|
| 100 | 5,0 punkti | 7,1 punkti | umbes 14 punkti |
| 200 | 3,5 punkti | 5,0 punkti | umbes 10 punkti |
| 400 | 2,5 punkti | 3,5 punkti | umbes 7 punkti |
| 1000 | 1,6 punkti | 2,2 punkti | umbes 4,4 punkti |

GSM1k langus oli kuni 8 punkti. Eesti kaksik 200 ülesandega testi
kohta tabab 10-punktise vahe, 400-ga 7-punktise. Soovitus: ankur
400/test (3200 ülesannet) ühekordselt, rotatsioon 200/test
kvartalis. Keskmine üle 8 testi: vahe SE jaguneb ruutjuur 8-ga,
ehk 200/test annab keskmise vahe täpsuse umbes 1,8 punkti SE —
piisab 3-4 punktise mälu osa tabamiseks keskmises, kuigi üksik
test jääb mürarikkaks.

Kulu arvutusena: 3200 ankruülesannet, inimene kirjutab ja kontrollib
umbes 10-20 ülesannet tunnis valikvastusega testides, Declension
automaatne. Umbes 200-300 töötundi ühekordselt, rotatsioon
50-80 tundi kvartalis. Võrdlus: GSM1k 1205 ülesannet oli ühe
firma kõrvalprojekt. Eesti mastaabis on see ühe inimese
kvartalitöö või TalTech/Tartu üliõpilasprojekt — mitte riiklik
programm.

### 3.4 Hügieen

1. **Kanaar igas failis:** unikaalne GUID iga kihi failis, BIG-bench
   eeskujul. Kanaar ei lukusta, ta on otsinguvõti ja filtrisignaal
   korpusetegijatele (pakk 108: kanaariga sisu ei meenutatud 0/12,
   kanaarita 12/12 — filtrina töötab seal, kus koos liigub).
2. **Räsi ja ajatempel enne esimest jooksu:** SHA-256 kanonilisest
   failist, ülesannete arv, loomiskuupäev registrisse. Tõestab,
   milline komplekt ja millal, ilma sisu avaldamata.
3. **API-leke on reaalne piir:** privaatne ülesanne, mis läheb
   välise API kaudu, on tootja logis. LiveBench hoiab uued
   küsimused kuu kinni samal põhjusel. Eesti protokollis: API
   mudelid saavad rotatsioonikihi, mitte ankrut; ankur ainult
   kohalikele kaaludele. Nii ei põle ankur ühe API-jooksuga.
4. **CapBencher nipp valikuliselt:** mitu loogiliselt õiget vastust,
   võtmes üks — avaldatud kiht ei anna tõde ära ja läve ületamine
   on saastumise signaal (arXiv 2505.18102). Sobib avaliku kihi
   uutele ülesannetele, mitte ankrusse.
5. **Pension:** iga rotatsioonikiht avaldatakse 12 kuu pärast
   koos skooridega. Nii saab avalik kiht värsket materjali ja
   privaatne osa ei muutu igaveseks saladuseks, mida keegi
   kontrollida ei saa.

### 3.5 Mida mõõta ja kuidas raporteerida

Iga mudeli kohta kolm arvu testi kaupa ja keskmisena:
avalik skoor, värske skoor, vahe koos vahemikuga. Vahe ei ole
pettuse mõõt; vahe on mälu osa hinnang koos veaga. Mudel, mille
vahe on nulli lähedal, on tõendatult üldistav. Mudel suure vahega
võib olla hea ja aus — tema treening lihtsalt puudutas allikaid.
Register vajab välja: benchmarki versioon, kiht (avalik/ankur/
rotatsioon + kvartal), ülesannete arv, harness, kuupäev.

Ennustused, mida protokoll otsustab (Teooria, mõõdetav):
- EstLLM Exam/Trivia vahe suurem kui üldmudelitel (ENC kattuvus).
- Declension vahe väike kõigil, sest vormireegel üldistub;
  kui vahe suur, õpiti sõnaloendit, mitte reeglit.
- Tõlgitud testide (WinoGrande, XCOPA, Belebele) vahe suurem
  inglise tippmudelitel kui eesti kohandatud mudelitel, sest
  originaal on nende korpuses.

## 4. Uudiste kaart: Sabi-Noema-1.5

**Fakt:** Sabi (Palo Alto, aju-arvuti liidese firma) avaldas
17.12.2026 Sabi-Noema-1.5: 27B avatud kaalud Apache 2.0, BF16
55 GB ja GGUF alates 16 GB Q4_K_M, baas Qwen3.8-27B, kontekst
256K/262K. Omadus on LoopRes (R=2): keskmised 32 kihti jooksevad
kaks korda, 23 FP32 ruuteritensorit, iga token saab 96 kihi
järjestikust arvutust 27B mälujälje juures. Tootja mõõtmisel
Terminal-Bench 2.1 76,0-78,7% (allikad lahknevad, baas 73,0%),
tau2-bench 92,1, IFBench 79,3, MCPMark 76,4; võidab Inkling 2 Mini
ja Gemma 4 31B kõigil ridadel, GPT-6 Luna ja Claude Haiku 5.5
8/11 testil — kõik tootja harness, sõltumatu kordus puudub.

| Väli | Väärtus |
|---|---|
| Mudel | Sabi-Noema-1.5 |
| Firma / riik | Sabi, USA (Palo Alto) |
| Release | 2026-12-17 |
| Tüüp | Agent/kood, post-training RL avatud keskkondades |
| Arhitektuur | Qwen3.8-27B hübriid + LoopRes R=2, 32 keskmist kihti x2 |
| Parameetrid | 27B (27,4B teises allikas), mälu 27B, sügavus 96 kihti |
| Kontekst | 256K natiivne |
| Juurdepääs | Apache 2.0 kaalud + GGUF, HF sabicap |
| Äpid | Ryzen AI isiklik riistvara sihiks |
| Huvitav omadus | Sügavus ilma parameetriteta; aga stock vLLM/SGLang/llama.cpp jätab teise läbimise vaikselt vahele — vaja pluginat/patchi |
| Päritolu | Qwen3.8-27B fine-tune, Noema liin oktoobrist 2026 |
| Staatus | Elus, värske |
| Silt | Fakt release'i kohta, tootja skoorid Tõenäoline |

**Fakt:** Vaikne vahelejätmine on selle kaardi kõige olulisem rida:
mudel, mille käitumine sõltub patchist, annab stock mootoris teise
mudeli sama nime all, ilma hoiatuseta. See on paki 33 vaikse
asenduse peegelpilt: seal vahetas tootja mudeli nime all, siin
vahetab kasutaja mootor mudeli nime all. Registri väli: vajalik
mootori patch/plugin ja logi kinnitus (loopres = R=2).

**Tõenäoline:** Loopimine on koondumas oma klassiks: Inkling 2 Mini
looped MoE (pakk 39), Looped Qwen3.8-27B adapter 27.11.2026
(16 kihti, 62,8M parameetrit, +6,3 punkti LiveCodeBench tootja
mõõtmisel, tokenid pooleks), nüüd Sabi-Noema-1.5 tootmismudelina.
Kolm sõltumatut tiimi sama baasi peal kuue nädalaga.

## 5. Kuumad leiud

1. **Fakt:** Kõik 8 EstLLM eesti testi on avalikud; kolm on tõlked
   aastakümneid ringelnud inglise originaalidest (WinoGrande 2019,
   XCOPA/COPA 2011, Belebele/FLORES 2023) ja EstLLM treeningus on
   ENC 8,6B tokenit ehk sisuliselt kogu avalik eesti tekst.
   Puhtust ei saa korpuse puhastamisega tõestada, ainult värske
   kaksikuga.
2. **Fakt:** GSM1k 1205 värsket ülesannet langetas mõne perekonna
   skoori kuni 8 punkti, tippe peaaegu mitte; nüüd on GSM1k ise
   avalik ja saastatav. Privaatsus aegub, rotatsioon on osa
   disainist, mitte lisand.
3. **Teooria:** Eesti kaksiku ennustused on suunaga: EstLLM langeb
   Exam/Trivia peal rohkem (ENC kattuvus), inglise tipud langevad
   tõlgitud testidel rohkem (originaal korpuses), Declension vahe
   on väike kõigil, kui reegel õpiti. 400 ülesannet testi kohta
   tabab 7-punktise vahe; ankur 3200 ülesannet on 200-300 töötundi.
4. **Fakt:** Sabi-Noema-1.5 (17.12, Apache 2.0, 27B Qwen3.8 baasil)
   jookseb keskmised 32 kihti kaks korda, 96 kihi sügavus 27B
   mäluga; stock mootor jätab teise läbimise vaikselt vahele.
   Vaikne asendus kasutaja poolel, registrile patchi väli.

## Allikad

- EstLLM paper: https://arxiv.org/html/2603.02041v2
- EstLLM mudelikaart: https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-8B-0525
- Eesti native benchmark: https://arxiv.org/pdf/2510.21193v1.pdf
- GSM1k: https://lacuna.dev.tiptreesystems.com/work/a-careful-examination-of-large-language-model-performance-y9gz
- CapBencher: https://arxiv.org/html/2505.18102v6
- Saastumiskindla komplekti disain: https://sourcex.si/ai-data/evaluation/contamination-resistant-evaluation-design
- Sabi-Noema-1.5 kaart: https://huggingface.co/sabicap/sabi-noema-1.5
- Sabi-Noema-1.5 GGUF: https://huggingface.co/sabicap/sabi-noema-1.5-GGUF
- Looped Qwen3.8-27B: https://rits.shanghai.nyu.edu/ai/looping-a-frozen-qwen3-8-27b-buys-depth-for-0-23-more-weights/
