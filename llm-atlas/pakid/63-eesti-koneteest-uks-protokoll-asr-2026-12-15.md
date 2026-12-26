# Pakk 63 — Eesti kõnetest üks protokoll: kaheksa kandidaati, ühtegi ühist numbrit

Kuupäev: 2026-12-15 19:12 EET. Järjekorra teema 42 (pakist 19):
eesti kõnetest üks protokoll — Whisper large-v3/turbo, TalTech mudelid,
BuzzASR, Parakeet v3, Cohere Transcribe 2; jutusaated + Common Voice +
vestlus eraldi, hallutsinatsioon loendatud.
Uudiste kontroll samas runis: Genmo Mochi 2 järjekorda teema 200,
tinyasr hu-fi-et lisatud kandidaadiks otse siia pakki.

## Lühivastus

**Fakt:** Parakeet v3 toetab eesti keelt. NVIDIA kaart loetleb 25
Euroopa keelt, `et` sees, automaatse keeletuvastusega. Eesti WER
FLEURS-is tootja tabelis 17,73%, CoVoST 2-s 22,04%. Sõltumatu
100-salvestise FLEURS valim (oktoober 2026, M2 Pro): Parakeet v3
14,2%, Whisper large-v3-turbo 19,9%. Apple SpeechTranscriber eesti
keelt ei toeta samas katses.

**Fakt:** Cohere Transcribe 2 ja Nano eesti keelt ei toeta: 14 keelt
(ar, de, el, en, es, fr, it, ja, ko, nl, pl, pt, vi, zh), 9 EL 24
ametlikust keelest, Balti keeled väljas. See on protokolli negatiivne
kontroll, mitte kandidaat: mudel, mis eesti keelt ei nimeta, ei saa
eesti numbrit, ükskõik kui hea inglise WER 4,39% on.

**Fakt:** Olemasolevad eesti numbrid ei ole omavahel võrreldavad.
TalTech xls-r-300m-et: jutusaated test 6,1%, Common Voice 6.1 12,5%.
BuzzASR estonian: FLEURS WER 13,87%, Common Voice 25 WER 0,52%.
Viimane number on peaaegu kindlasti treeningu ja testi ülekatte
jälg (järjekorra teema 43 kontrollib), mitte 12-kordne paremus.
Iga number vajab oma testikomplekti, normaliseerimise ja
treeningu-ülekatte rea — muidu on tabel vale.

**Teooria:** Eesti kõne võitja ei ole üks mudel, vaid kihtide valik:
ringhäälingu vestlusele TalTech kohandus, seadme dikteerimisele
Parakeet v3 või tinyasr, vaikuse ja müra peal VAD värav enne
ükskõik millist Whisperi sugulast. Protokoll allpool mõõdab kihid
eraldi, et valik oleks arv, mitte maitse.

## 1. Kandidaadid: loendus meetodiga

Loendusmeetod: kandidaat on mudel, mille kaalud või API on
15.12.2026 kättesaadavad ja mille kaart nimetab eesti keele või
millel on avaldatud eesti number; pluss üks negatiivne kontroll
(Cohere). Kokku 8 rida: 7 eesti keelega, 1 ilma. See ei ole kõigi
ASR mudelite loendus, vaid protokolli stardirida.

| Mudel | Firma/labor, riik | Aasta | Parameetrid | Juurdepääs | Eesti seis |
|---|---|---|---|---|---|
| Whisper large-v3 | OpenAI, USA | 2023 | 1,55B | avatud kaalud MIT | et sees, FLEURS WER umbes 19,1 (teiste tabel) |
| Whisper large-v3-turbo | OpenAI, USA | 2024 | 0,8B | avatud kaalud MIT | et sees, FLEURS 18,44 Q8_0 GGUF / 19,9 sõltumatu 100 valim |
| TalTechNLP xls-r-300m-et | TalTech keeletehnoloogia labor, Eesti | 2022 | 300M | avatud kaalud | ainult et, jutusaated 6,1, CV6.1 12,5 |
| TalTechNLP whisper-large-v3-turbo-et-verbatim-2604 | TalTech, Eesti | 2026 | 0,8B | avatud kaalud, GGML kogukonnalt | ainult et sõna-sõnalt, puhas kõne 10,90 (FLEURS+VoxPopuli, 287 üksust) |
| BuzzASR/estonian | LeMN Lab / EleutherAI seos, USA | 2026 | 1,55B (Whisper v3 fine-tune) | avatud kaalud | ainult et, FLEURS 13,87, CV25 0,52 kahtlane |
| Parakeet TDT 0.6B v3 | NVIDIA, USA | 2025-08-14 | 600M | avatud kaalud | 25 keelt, et sees, FLEURS 17,73 tootja / 14,2 sõltumatu |
| tinyasr hu-fi-et | dkaraush / LifeAi-dev, riik kaardil nimetamata | 2026-12-11 | INT4 fail 42,2 MB | avatud failid | hu+fi+et ühes failis, FLEURS et 10,42 / CV 14,92 tootja tabelis |
| Cohere Transcribe 2 + Nano | Cohere, Kanada | 2026-12-07 | 2B / 450M | Apache 2.0 | et puudub 14 keele nimekirjast — negatiivne kontroll |

**Fakt:** tinyasr on detsembri vaikne release samas mustris nagu
pakis 56: 38 faili, umbes 30–38 MiB mudel, 75 keelt, eesti fail
uuendatud 11.12.2026. Tootja FLEURS et 10,42% oleks tabeli parim,
aga meetod (normaliseerimine, valim, treeningu kattuvus) on kaardil
lahti kirjutamata. Silt: Fakt release'i kohta, Tõenäoline numbri
kohta kuni protokoll kordab.

**Fakt:** TalTech verbatim mudeli kaart annab protokollile valmis
tükid: 287 üksust, umbes 65 minutit, FLEURS et + VoxPopuli et +
degradeeritud variandid (müra 10/5/0 dB, AMR-NB telefon, 1,25x
kiirus, -30 dB) + mittekõne. Ilma VAD-ita hallutsineerib vaikusel,
müral ja muusikal kuni 80 vale sõna minutis; soovitatud ahelaga
0,0 vale sõna minutis. Q8_0 sama WER kui F16 (10,90 puhas), Q4_0
degradeeritud kõnel 19,39 vs 16,96.

## 2. Miks olemasolevad numbrid ei liitu

Kolm eri asja kannavad sama nime WER:

1. **Testi valdkond.** Jutusaated on ringhäälingu vestlus, FLEURS on
   loetud Wikipedia laused vaikuses (350 testlauset keele kohta,
   umbes 12 tundi keele kohta kokku), Common Voice on vabatahtlike
   loetud laused kodumikrofoniga (eesti: 62 valideeritud tundi,
   70 salvestatud tundi, 1127 kõnelejat, 09.12.2026 lugemine).
   Sama mudel: TalTech 6,1 jutusaadetel, 12,5 Common Voice'il.
   Vahe on valdkond, mitte mudeli kvaliteedi muutus.
2. **Normaliseerimine.** Üks eesti fine-tune näitab sama mudeli
   FLEURS WER 36,56 toorelt ja 13,89 normaliseeritult (väiketähed,
   kirjavahemärgid maha). Verbatim mudelil tuleb umbes 3,5
   protsendipunkti puhta kõne WER-ist sellest, et numbrid ja
   lühendid kirjutatakse sõnadena välja; ilma nendeta umbes 7,5%.
   Protokoll peab jooksutama mõlemat rada: sõna-sõnalt ja
   normaliseeritud, eraldi ridadena.
3. **Treeningu ja testi kattuvus.** BuzzASR treenib FLEURS +
   Common Voice 25 peal ja hindab samade testijaotuste peal;
   CV25 WER 0,52 CER 0,22 kõrval on FLEURS 13,87. TalTech treenib
   761 tundi (591 ringhääling, 53 spontaanne, 53 eakate korpus,
   49 loengud, 31 parlament) ja hindab jutusaadetel, mis on sama
   valdkond. Kattuvus ei ole pettus, aga see on rida tabelis:
   iga mudeli juurde märgitakse, milline protokolli test oli tema
   treeningus või samas valdkonnas.

**Fakt:** Hallutsinatsioon on oma mõõdik, mitte WER-i osa.
Barański jt 2025: Whisper large-v3 andis teksti 40,3% mittekõne
klippidest (301 317 klippi, inglise seadistus). Silero VAD enne
mudelit langetas hallutsinatsioonid 21,3% pealt 0,2% peale ja WER
104,8% pealt 8,0% peale kõne+mittekõne segus. Eesti keeles seda
mõõdetud ei ole; TalTech verbatim kaart (80 vale sõna/min ilma
VAD-ita, 0,0 ahelaga) on ainuke eesti ankur.

## 3. Protokoll: üks jooks, neli valdkonda, kolm rada

### Testikomplektid (külmutatud enne jooksu, räsi igale failile)

| Plokk | Sisu | Maht siht | Mida mõõdab |
|---|---|---|---|
| A jutusaated | ringhäälingu vestlus, mitu kõnelejat | 2 tundi, vähemalt 20 saate lõiku | tootmise transkriptsioon |
| B Common Voice et | vabatahtlike loetud laused, testijaotus | 1 tund või kogu testijaotus | kodumikrofon, aktsendid |
| C FLEURS et | loetud Wikipedia, testijaotus 350 lauset | kogu testijaotus | võrreldavus maailmaga |
| D spontaanne vestlus | dialoogid, koodivahetus et/en ja et/ru eraldi alamplokk | 1 tund | päris vestlus, keelevahetus |
| E mittekõne | vaikus, muusika, tänavamüra, telefoniooteheli | 30 minutit | hallutsinatsioon vale sõna/min |
| F degradeeritud | A ja C variandid: müra 10/5/0 dB, AMR-NB, 1,25x, -30 dB | samad üksused teisendatuna | vastupidavus |

Spontaanse kõne allikas: Tartu spontaanse kõne foneetiline korpus
(127 tundi, 195 kõnelejat, 100 tundi käsitsi märgendatud) või
TalTech andmestik; juurdepääsu tingimus kontrollitakse enne jooksu
ja kirjutatakse protokolli, mitte ei oletata. ERR raadiokorpus
(53 000 saadet, 16 000 tundi, 1930–2022) on treeningu varu, mitte
test: selle transkriptsioonid tegi TalTech ASR ise, seega testina
mõõdaks see mudeli sarnasust iseendaga.

### Rajad ja mõõdikud

- **Kaks tekstirada:** sõna-sõnalt (verbatim, numbrid nagu öeldud)
  ja normaliseeritud (väiketähed, kirjavahemärgid maha, eesti
  täpitähed alles, numbreid ei normaliseerita). Mõlemal WER ja CER.
  CER on eesti keeles kohustuslik: käändevormi viga on üks täht,
  aga terve sõna WER-is.
- **Hallutsinatsioon:** vale sõna minutis plokis E, eraldi ilma
  VAD-ita ja VAD ahelaga. Kordusloop loendatakse eraldi.
- **Kiirus ja suurus:** RTF (töötlusaeg / heli kestus) ühel
  nimetatud masinal, faili suurus, mälu tipp. Parakeeti tootja
  RTFx umbes 3333 vs Whisper large-v3 umbes 145,5 (pakk 19) ei ole
  sama masina arv; protokoll mõõdab ühe masina peal.
- **Kõnelejate eristamine:** ainult ahelatel, mis seda pakuvad
  (TalTech teenus), oma mõõdikuga; mudelite tabelisse ei segata.
- **Statistika:** iga WER koos 95% usaldusvahemikuga paariviisilise
  bootstrapiga (10 000 kordust üksuste peal). 100 salvestise valim
  annab laia vahemiku; protokolli maht (umbes 4,5 tundi kõnet
  pluss 30 min mittekõne) on valitud nii, et 2 protsendipunkti
  vahe oleks nähtav, mitte müra.
- **Kattuvuse rida:** iga mudeli juurde, milline plokk oli tema
  treeningus (BuzzASR: B ja C; TalTech: A valdkond; Whisper ja
  Parakeet: teadmata, märgitakse teadmatuks, mitte nulliks).

### Jooksu reeglid

Sama heli, sama normaliseerimiskood, keele seadistus `et` sunnituna
ja automaatse tuvastusega eraldi (Parakeet ja Cohere tuvastavad
ise; Cohere jääb negatiivseks kontrolliks plokis E ja ühe ploki
peal, et näha, mida ta eesti kõnest teeb). Kvantiseerimine oma
reana (F16/Q8/Q4), mitte mudeli nime sisse peidetuna. Kõik
transkriptsioonid avaldatakse koos heli räsidega, nagu sõltumatu
25 keele katse tegi — number, mida ei saa uuesti arvutada, ei ole
protokolli number.

## 4. Uudiste kontroll 15.12

**Fakt:** Genmo Mochi 2 (14.12 raport, 15.12 uudised): 45B sparse
MoE maailmamudel, treenitud üle 70 inim- ja robotkeha videol,
üks külmutatud selgroog kolme peaga (tegutse, simuleeri, hinda),
MolmoSpaces 59,6% tootja enda võrdluses, 56 YAM + 21 Unitree G1
ülesannet kahe katse sees, reaalajas üks B200 p50 1194 ms. Tiimi
liikmed liitusid Amazoni Frontier AI and Robotics rühmaga.
Kaalude/API avatus nimetamata. Atlases puudu — järjekorda teema
200, maailmamudelite mõõdupuu teema 183 kõrvale.

**Fakt:** Detsembri tracker nimetab 15.12 release'ina ka PixVerse
V7, Fugu Max v2 ja Eleven Dubbing v2.5; kõik kolm on juba
järjekorras (teemad 197, 195, 170). Uut keelemudelit viimase
45 minuti uudistes ei olnud; Mochi 2 ja tinyasr on selle runi
leiud.

## 5. Järgmised sammud järjekorda

- Teema 200: Mochi 2 kaart algallikast (raport, kaalude avatus,
  Amazoni ülemineku vorm — kestfirma muster pakist 58).
- Teema 201: eesti kõneprotokolli jooks pakist 63: plokid A–F,
  7 kandidaati + Cohere kontroll, vajab GPU masinat ja spontaanse
  korpuse juurdepääsu; transkriptsioonid avalikuks.
- Teema 202: tinyasr kaart algallikast: treeningu andmed, litsents,
  hu-fi-et ühisfaili põhjus, FLEURS 10,42 meetod; kas 42 MB fail
  võidab 600M Parakeeti eesti keeles protokolli peal.

## Allikad

- NVIDIA Parakeet v3 kaart (25 keelt, et FLEURS 17,73, CoVoST 22,04): https://build.nvidia.com/nvidia/parakeet-tdt-0_6b-v2/modelcard
- Sõltumatu 25 keele katse (et: Parakeet 14,2, Whisper turbo 19,9, Apple ei toeta): https://dev.to/yapapp/parakeet-tdt-v3-vs-whisper-large-v3-turbo-vs-apple-speech-25-language-on-device-benchmark-on-apple-3d5n
- TalTechNLP xls-r-300m-et kaart (jutusaated 6,1, CV 12,5, treening 761 h): https://huggingface.co/TalTechNLP/xls-r-300m-et
- TalTech verbatim GGML kaart (287 üksust, hallutsinatsioon 80 vs 0,0 vale sõna/min): https://huggingface.co/Aivo/whisper-large-v3-turbo-et-verbatim-2604-ggml
- BuzzASR estonian kaart (FLEURS 13,87, CV25 0,52): https://huggingface.co/BuzzASR/estonian
- BuzzASR paber (102 mudelit): https://arxiv.org/abs/2609.09554
- tinyasr failid ja tabel (hu-fi-et 42,2 MB, et FLEURS 10,42): https://huggingface.co/LifeAi-dev/tinyasr
- Cohere Transcribe 2 keeled (14, et puudub): https://tpsreport.news/news/cohere-transcribe-2-open-weight-asr-14-languages
- Common Voice eesti maht (62 valideeritud tundi, 1127 kõnelejat, 09.12.2026): https://www.norynta.com/data/languages/et/
- FLEURS ülesehitus (102 keelt, test 350 lauset): https://arxiv.org/abs/2205.12446
- Whisper hallutsinatsioon mittekõnel (40,3%, VAD 21,3 pealt 0,2 peale): https://www.sonexlabs.com/blog/whisper-hallucination-silence-phone
- ERR raadiokorpus (53 000 saadet, 16 000 tundi, TalTech transkriptsioon): https://datadoi.ee:443/dataset.xhtml?persistentId=doi:10.23673/RE-441
- Spontaanse kõne foneetiline korpus (127 h, 195 kõnelejat): https://metashare.ut.ee/repository/browse/phonetic-corpus-of-estonian-spontaneous-speech-v106/37b7c5d7a0d411eebb4773db10791bcfe9c9667ee43148dda352113b81ed01ab/
- Genmo Mochi 2 ülevaade (45B, MolmoSpaces 59,6, Amazon): https://i10x.ai/news/genmo-mochi-2-world-model-robots-zero-shot-benchmarks-amazon-far
- Detsembri tracker uudiste kontrolliks: https://www.nocode.mba/ai-release-tracker/2026/12
