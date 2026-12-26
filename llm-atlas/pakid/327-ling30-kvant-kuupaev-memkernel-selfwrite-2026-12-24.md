# Pakk 327 — Ling-3.0 kvantteised detsembri kuupäevaga, MemKernel 128 KB mälu, SELFWRITE kirjutab oma kaale

Valmis 2026-12-24 00:27 EET. Järjekorra teema 13 (värsked huvitava omadusega
mudelid ja kasutused). Kolm rida, üks ühine joon: **pealkirja arv on tõene
ainult oma nimetaja sees** — viis "uut" repot on septembri mudelite
kvantteised, 128 KB on ainult salve suurus 1,71 GB abimudelite kõrval ja
enesemuutmise kasu otsustab varjatud värav, mitte mudel ise. Sildid:
Fakt / Tõenäoline / Teooria täpselt. Arvutused on märgitud sõnaga
"arvutusena".

## 1. Ling-3.0-flash-VL ja -Fin kvantteised: detsembri kirje, septembri mudelid

Ajajoone kataloog esitab 24.12 kell 04:07 kirje: Ant Group avas viis repot
— Ling-3.0-flash-VL-fp4, -VL-int4, Ling-3.0-flash-Fin-fp8, -Fin-int4 ja
-Fin-fp4. Algallikate vastu on see kuupäevaartefakt, sama liik mis ERNIE,
Pile-T5 ja Flinti juhtumites (pakid 305, 306, 310).

| Väli | Ling-3.0-flash-VL | Ling-3.0-flash-Fin |
|---|---|---|
| Firma / riik | Ant Group inclusionAI, Hiina | Ant Group, Hiina, finantsasutustega koos |
| Esimene release | kaalud HF-is 04.09.2026, teade 09.09 | 03.09.2026 Inclusion konverentsil |
| Kvantteised | FP4/INT4 lubatud septembris "varsti", kataloogis 24.12 | FP8/FP4/INT4 septembris (14.09 kirje) |
| Parameetrid | 124B (124,8B ühes allikas), aktiivne 5,5B või 5,1B allika järgi | 124B, aktiivne 5,1B |
| Arhitektuur | MoE, hübriid KDA + Gated MLA, 42 kihti | MoE, sama selgroog mis Ling-3.0-flash |
| Kontekst | 256K (teade) / 262 144 (serveerimisnäide) / 1M (perekonna ülevaade) / 128K (VRAM leht) | 256K |
| Juurdepääs | MIT, BF16 + FP8 septembrist, FP4/INT4 hiljem | avatud kaalud HF + ModelScope, OpenRouter ja Vercel |
| Äpid | visuaalne agent: GUI, front-end, meditsiinipildid | investeerimisuuring, finantsotsing, FinFIRST benchmark kaasas |
| Eesti keel | nimetamata | nimetamata |

- **Fakt:** mõlemad baasmudelid on septembri omad. VL kaalud läksid
  Hugging Face'i 04.09, ametlik teade 09.09 BF16 ja FP8 kujul, FP4 ja
  INT4 lubati "varsti pärast". Fin avati 03.09 koos FinFIRST
  benchmarkiga ja kvantteised FP8/FP4/INT4 on kirjas 14.09. Kataloogi
  24.12 kirje loendab seega repo lisamise, mitte mudeli sünni — arvutusena
  umbes 111 päeva pärast VL teadet. Sama kuu loendusprobleem mis pakis 326:
  kataloogi detsembri arv kasvab ka septembri mudelite pealt.
- **Fakt:** aktiivne osakaal on arvutusena 5,1/124 = 4,11 protsenti (Fin ja
  üks VL allikas) või 5,5/124 = 4,44 protsenti (VL teade). Kaks aktiivset
  arvu sama checkpointi kohta lahknevad allikate vahel; register peab
  kirjutama, kumb allikas kummagi andis, mitte valima vaikides üht.
- **Fakt:** VL konteksti arv on neljas allikas nelja väärtusega: 256K
  teates, 262 144 serveerimisnäites, 1M perekonna ülevaates ja 128K VRAM
  lehel. 262 144 on 256K täpne kuju, aga 1M ja 128K ei ole sama arvu
  ümardused. Kontekst on siin allika, mitte mudeli omadus, kuni kaart ise
  ühe arvu ütleb.
- **Fakt:** Fin kvantiseerimise hind on tootja kaardil mõõdetud, mitte
  lubatud: GPQA-Diamond BF16 86,30, FP8 85,26, INT4 85,39, FP4 84,38 ehk
  arvutusena FP4 kaotus -1,92 punkti. Aga FinCRAFT liigub vastupidi:
  BF16 54,23, FP8 55,91, FP4 54,73. Domeenitestil võidab kvantteine
  täistäpsust, üldtestil kaotab. Üks "kvantiseerimise hind" arv ei kehti
  mõlemale korraga.
- **Fakt:** VL VRAM arvud lahknevad sama moodi: üks allikas annab BF16
  umbes 248 GB ja FP4/INT4 umbes 62 GB, teine BF16 233 GiB ja 4-bit
  73,3 GiB. Arvutusena 124B korda 0,5 baiti on 62 GB puhtaid kaale;
  73,3 GiB sisaldab midagi enamat (nägemisencoder, skaalad, GGUF vorm).
  Mäluarvu alampiir parameetrid korda bitid jagatud kaheksaga eristab
  puhta kaalu ja paketi, nagu pakis 323.
- **Tõenäoline:** viis repot ühe korraga detsembri lõpus on kataloogi
  uuesti indekseerimine või peegli lisamine (Fin-fp4 on leitav ka
  AtomGit peeglina), mitte Ant Groupi uus teade: ühtegi detsembri teadet
  nende kohta ei leitud, ainult kataloogi kirje ühe allikaga.
- Huvitav omadus jääb septembrist: VL visuaalne tagasisidesilmus (mudel
  vaatab oma tegevuse tulemust, võrdleb eesmärgiga ja parandab kurssi)
  GUI agendi jaoks, mitte staatiline pildikirjeldus. Detsembri uudis seda
  ei lisa ega kinnita.

Allikad: https://whatshot.top/en/ai-timeline?scope=all ;
https://www.aiformortals.co/ai-companies/ant-group ;
https://pandaily.com/ant-group-ling-3-0-flash-vl-open-source-vision-feedback ;
http://www.newcb.net/news/126645.html ;
https://ai.gitcode.com/hf_mirrors/inclusionAI/Ling-3.0-flash-Fin-fp4 ;
https://www.spheron.network/blog/deploy-ling-3-0-flash-vl-on-gpu-cloud-124b-moe-vision-setup/ ;
https://studiotvai.com/vram-requirements/ling-3-0-flash-vl

## 2. MemKernel: 128 KB salve, 1,71 GB abimudelid, tokenisääst kirjutamise hinnata

| Väli | Sisu |
|---|---|
| Nimi | MemKernel, flufy3d (üks arendaja), repo loodud 17.12.2026 |
| Liik | fikseeritud suurusega agendi mälu C++ keeles, MIT, ilma andmebaasi ja PyTorchita |
| Salve suurus | vaikimisi 128 KB, seadistatav 32 KB kuni 4 MB |
| Abimudelid | embedding + reranker eraldi, kokku 1,71 GB VRAM GPU peal (Q8_0) |
| Liidesed | DeepSeek, OpenAI-ühilduvad API-d, llama.cpp, vLLM; Windows ja Linux, CPU või NVIDIA GPU |
| Release | v1.1.0 ja v1.2.1 mõlemad 23.12.2026, tähtede arv allikate järgi 90–202 |

- **Fakt:** autori mõõtmisel LongMemEval-S 100 küsimuse valimil DeepSeek
  V4.1 Flash peal: täisajalugu 73 õiget ja keskmiselt 108 106 sisendtokenit
  küsimuse kohta, MemKernel 128 KB salvega 73 õiget ja 1567 tokenit.
  Arvutusena on see 1,45 protsenti tokenitest alles ehk -98,55 protsenti,
  pealkirja -98,6 protsenti klapib. LRU-RAG samal valimil 68 õiget ja
  855 tokenit: MemKernel ei ole odavaim, ta on täisajaloo skooriga.
- **Fakt:** valimi ja täiskomplekti vahe on kirjas autori enda lehel: kõigil
  500 LongMemEval-S küsimusel on skoor 67,8 protsenti, arvutusena 5,2
  punkti allpool 100 küsimuse valimi 73 protsenti. Täisajaloo võrdlust
  500 küsimusel ei ole, seega "sama skoor" kehtib ainult valimi sees.
- **Fakt:** nõrk koht on samuti autori enda arv: küsimustel selle kohta,
  mida assistent varem ütles, saab MemKernel 42,9 protsenti täisajaloo
  100 protsendi vastu. Fikseeritud salve viskab välja just sõnasõnalise
  ajaloo; faktimälu säilib, tsitaadimälu mitte.
- **Fakt:** koodiülesannetel (SWE-bench-CL, 19 pytest ülesannet) lahendab
  MemKernel 12/19, sama palju kui mälu puudumine, täisajalugu 11/19 ja
  naiivne RAG 10/19. Tokenisääst nende 8 ülesande peal, mille kõik neli
  lahendasid, on -49,2 protsenti täisajaloo vastu. Mälu ei lisa siin
  lahendusi, ta eemaldab tokeneid.
- **Fakt:** pealkirja 128 KB on ainult salve. Embedding ja reranking
  mudelid jooksevad eraldi ja võtavad GPU peal kokku 1,71 GB VRAM, mis on
  arvutusena umbes 13 046 korda salve suurus. Ja tokeniarv loendab ainult
  vastamiseks loetut: mälude kirjutamine teeb taustal lisakõnesid mudelile,
  mille tokeneid säästu sisse ei loeta. Kogu kulu on loetud pluss kirjutatud,
  pealkiri näitab ainult loetut.
- **Teooria:** fikseeritud baitide eelarve on omaette registriväli mälu
  toodete kaardil (pakid 29 ja 79): salve suurus baitides, abimudelite
  suurus, kirjutamise tokenikulu ja tsitaadimälu skoor eraldi faktimälust.
  Ilma nende neljata on iga "98 protsenti vähem tokeneid" võrreldamatu.
- Sõltumatut kordust ei ole; autor kutsub kordama ja avaldab benchmarki
  koodi. Eesti keele katset ei ole: kas käändevormid elavad 128 KB salves
  üle või visatakse vorm koos faktiga välja, on lahtine.

Allikad: https://github.com/flufy3d/MemKernel ;
https://dev.to/flufy3d/i-gave-deepseek-a-128-kb-memory-store-and-cut-input-tokens-per-question-by-986-5972 ;
https://www.airadar.tv/ai-radar/deepseek/zz-deepseek-2026-12-23-4 ;
https://ossradar.net/repo/flufy3d/MemKernel ;
https://hotrepo.ai/flufy3d/MemKernel

## 3. SELFWRITE ja enesekirjutamine: mudel kirjutab oma kaalumuutuse, värav otsustab

Kaks novembri paperit jõudsid detsembri uudistesse ühe pealkirja all.
Mõlemad kasutavad 27B klassi avatud mudelit ja kumbki ei kasuta gradienti.

| Väli | SELFWRITE | Language Models Can Rewrite Their Own Weights |
|---|---|---|
| Autorid | Linghua Zhang ja Yunhe Li | Jiajun Fan, Neil He jt (11 autorit) |
| Paper | arXiv 2611.29513, 22.11.2026 | arXiv 2611.21885, 16.11.2026 |
| Baasmudel | Qwen3.8-27B, ise ka esimese põlvkonna toimetaja | 27B mudel (perekond neljas suuruses 2B/4B/9B/27B) |
| Meetod | mudel uurib oma õigeid ja valesid vastuseid, vaatab kaale ja aktivatsioone Pythoni sessioonis, kirjutab programmi, mis ehitab madala ranki muutuse | mudel diagnoosib oma vea, vaatab peidetud olekuid ja kirjutab kaalud ümber |
| Piir | rank kuni 64 mooduli kohta, 8 sessiooni põlvkonna kohta, kuni 30 tööriistaringi, GPU eelarve 7200 s põlvkonna kohta | sama ülesanne ja tööriistad igas suuruses |
| Värav | varjatud 500 ülesande väravakomplekt, iga kandidaat hinnatakse üks kord, parim rangelt paranev liidetakse | eelnevalt fikseeritud test, paariskatse |
| Tulemus | 5 põlvkonda: värav 73,95 pealt 76,45 peale, nägemata test avg@4 76,30 pealt 77,75 peale, pass@4 82,60 pealt 84,80 peale | +6,6 punkti 490 nägemata ülesandel; kahjustatud koopia parandus pilditestidel 7 pealt 70 protsendi peale, 83 protsenti kahjustamata mudelist |

- **Fakt:** SELFWRITE kasu on arvutusena väraval +2,50 punkti, nägemata
  testil +1,45 punkti (avg@4) ja +2,20 punkti (pass@4) viie põlvkonnaga,
  ilma ühegi gradiendisammuta. Kandidaate on arvutusena 5 põlvkonda korda
  8 sessiooni ehk kuni 40 programmi, millest liidetakse parim iga
  põlvkonna kohta. Kasu ei tule ühest programmist, ta tuleb valikust
  kandidaatide vahel värava abil.
- **Fakt:** värav on varjatud ja fikseeritud 500 ülesandega, test teine
  500 ja iga põlvkonna sõel kolmas värske 500 DAPO-Math kogust. Mudel ei
  näe väravat ega testi. See on kontrollija klass pakist 106: enesemuutmine
  ilma väravata oleks suvaline perturatsioon, mida näitab õdepaperi
  skaalaosa — 2B ei tee muutust, 4B ja 9B lõhuvad ennast, ainult 27B
  töötab enda peal.
- **Fakt:** õdepaperi paranduskatse on tugevam väide kui skoorikasv: mudel
  leiab rikutud maatriksi ja kirjutab selle oma väärtustega üle, lugemata
  terveid kaale, ja tekstimatemaatika peal leitud parandus tõstab koopia
  kuuel nägemata pilditestil 7 pealt 70 protsendi peale. Ülekandumine
  tekstilt pildile ei ole värava valiku artefakt samal viisil kui
  matemaatika skoor.
- **Fakt:** võrdlust tavalise fine-tuning'uga samal ülesandel ja eelarvel
  kummaski paperis ei ole. LoRA on SELFWRITE'is ainult väljundvorm, mitte
  kontrollrühm. Seega ei ole teada, kas mudeli kirjutatud muutus võidab
  gradiendi kirjutatud muutust sama GPU eelarve (7200 s põlvkonna kohta)
  juures või kaotab sellele.
- **Teooria:** register vajab enesemuutmise välju: kes kirjutab muutuse
  (gradient, mudel ise, tugevam mudel), värava suurus ja varjatus,
  kandidaatide arv liidetud muutuse kohta, ranki piir ja see, kas kasu
  püsib väljaspool värava domeeni. Ilma kandidaatide arvuta näeb valik
  välja nagu üksik õnnestumine.
- Kaale, litsentsi ega koodi release'i kummagi paperi juures uudistes ei
  nimetata; eesti keele katset ei ole. Muudetud mudel on tuletis, mille
  päritolu on programm, mitte andmestik — litsentsiahel pakist 73 siia
  otse ei sobi.

Allikad: https://arxiv.org/abs/2611.29513 ;
https://arxiv.org/html/2611.21885v1 ;
https://www.emergentmind.com/papers/2611.29513 ;
http://explainx.ai/blog/selfwrite-llm-writes-own-weight-edits-recursive-self-editing-qwen3-8-27b-no-gradient-december-2026

## Loendus ja uudiste kontroll

- Loendusmeetod: kolm katmata rida 23.–24.12 uudistest ja kataloogidest,
  igaüks kontrollitud vähemalt kahe allika vastu; arvud on tootja, autori
  või kataloogi arvud, sõltumatu mõõtmine eraldi märgitud.
- Uut avalikku keelemudelit 0/3 (üks septembri mudelite kvantteiste
  kataloogikirje detsembri kuupäevaga, üks mälusüsteem olemasoleva mudeli
  kõrval, kaks novembri paperit enesemuutmisest).
- Kaalud väljas 1/3 (Ling kvantteised, MIT VL puhul). Sõltumatu skoor 0/3.
  Eesti keel nimetatud 0/3.
- Uudised: Grok 4.8 ikka ilmumata (nädal 21.–27.12 käib, ametlikku model
  ID-d, hinda ega release teadet ei ole), 3,6T treeningu algus lubatud
  täna 24.12, kinnitust veel ei ole. Järjekorda 1069–1071.
