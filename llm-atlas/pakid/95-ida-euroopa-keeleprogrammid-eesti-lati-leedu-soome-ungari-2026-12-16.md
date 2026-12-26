# Pakk 95 — Ida-Euroopa keeleprogrammid: Eesti, Läti, Leedu, Soome, Ungari

Kuupäev: 2026-12-16 19:12 EET. Järjekorra teema 75 (pakist 26).
Sildid: Fakt / Tõenäoline / Teooria. Summad on koos meetodiga: programm,
projekt, arvutus või taristu ei ole sama asi ja neid ei liideta üheks arvuks.

## Lühivastus

Fakt: viis riiki, viis erinevat kuju. Eesti ostab väikese aastasummaga
pidevust (umbes 0,81 mln EUR aastas keeletehnoloogia programmis).
Leedu ostab korpuse ja mudelid ühe suure hankega (5,1 mln EUR üks leping,
42,35 mln EUR 23 keeleressursile 2021–2026) ja taristu peale (LitAI
130 mln EUR). Läti ehitab inimesi ja ökosüsteemi (Language Technology
Initiative 2023–2026, lisaks üle 9 mln EUR kaasatud raha) ja jätab
lipulaeva eraettevõttele Tildele (TildeOpen 30B, 250 000 EUR auhinda +
2 mln GPU-tundi LUMI-l). Soome ei oma riiklikku keeleprogrammi mudeli
nimega: mudelid teeb eraettevõte Silo AI koos TurkuNLP-ga Euroopa
arvutusel, ja ettevõtte ostis AMD 665 mln USD eest — äriline jätk on
seega Ameerika firma sees. Ungari teeb akadeemilist kohandust peaaegu
ilma rahata: Racka-4B autorid ütlevad otse, et eraldi rahastust ei olnud,
oli Komondori arvutus ja vabatahtlik tööaeg; suur riikliku toetusega
mudel (OTP Bank) on kinnine.

Teooria: väikese keele mudeli saatuse otsustab vähem treeningu suurus
ja rohkem see, kes maksab hoolduse pärast projekti lõppu. Eesti ja
Leedu mudelid on avatud ja riigi tellitud, seega hooldaja on olemas
vähemalt programmi lõpuni. Soome mudelid on avatud, aga hooldaja on
AMD ärihuvi. Ungari mudelid on avatud, aga hooldajat ei ole: järgmine
versioon sünnib siis, kui keegi jälle vabatahtlikult teeb.

## Võrdlustabel

| Riik | Programm / kuju | Aastad | Summa (meetod) | Laborid | Mudel(id) | Juurdepääs | Äriline jätk |
|---|---|---|---|---|---|---|---|
| Eesti | Eesti keeletehnoloogia 2018–2027, HTM | 2018–2027 | umbes 811 000 EUR aastas (ministeeriumi leht) | TartuNLP, TalTechNLP, EKI | EstLLM 8B/70B (Llama CPT), EstBERT | avatud kaalud | Bürokratt riigi teenusena, eelarve umbes 13 mln EUR 4 aastaga (2022 teade) |
| Läti | Language Technology Initiative, EL taastefond; Letonika 2025–2028 | 2023–2026; 2025–2028 | LTI summa avalikustamata leitud allikais, kaasatud üle 9 mln EUR lisaks; Letonika 6,2 mln EUR kokku; DigiLATE 1,32 mln EUR | Läti Ülikool, RTU, RSU, IMCS, Tilde | TildeOpen 30B (eraettevõte, EL auhind) | avatud kaalud | Tilde MT ja Hugo.lv riigi platvorm |
| Leedu | keeleressursid ettevõtlusele + LitAI AI Factory | 2021–2026; LitAI 2027 käivitus | 42,35 mln EUR 23 ressursile; üks korpuse+mudeli leping 5,1 mln EUR; LitAI 130 mln EUR (pool EuroHPC) | VDU SITTI, Neurotechnology, Tilde IT, Krilas; Vilniuse Ülikool | LT-MLKM-modernBERT, DLKVM (Llama3 baas), 3,5 mld sõna korpus | avatud, openRAIL litsents | Neurotechnology ja Tilde IT tooted, GovAI keskus |
| Soome | riiklikku keelemudeli programmi ei leitud; HPLT (EL Horizon) + CSC arvutus | 2023– | HPLT grant 101070350 (summa siin ei korrata); Silo müük AMD-le 665 mln USD 2024 | Silo AI (AMD), TurkuNLP, HPLT | Poro 34B, Viking 7/13/33B, Poro 2 8B/70B, Poro 3 tulemas | Apache 2.0 (Poro/Viking), Llama litsents (Poro 2) | AMD Silo AI ettevõtete teenus |
| Ungari | Tudomány a magyar nyelvért nemzeti program (korpus); eraldi mudeliraha ei leitud | 2020ndad | Racka-4B: eraldi rahastus 0, Komondor arvutus + stipendiumid | NYTK (ELTE), ELTE AI osakond, Szeged | PULI perekond, huBERT, Racka-4B, OTP mudelid kinnised | PULI uurimiseks, Racka CC BY-NC-SA, OTP kinnine | ärilist jätku avatud mudelitel ei leitud |

## Riik riigi haaval

### Eesti — väike raha, pikk järjepidevus

Fakt: programm „Eesti keeletehnoloogia 2018–2027" toetab
baastehnoloogiaid, ressursse ja rakendusi; HTM annab umbes 811 000 EUR
aastas ja toetused jagatakse avatud voorudega. Allikas:
https://veebiarhiiv.digar.ee/a/20241009160155mp_/https://www.hm.ee/en/activities/research-and-development/research-programmes

Fakt: selle programmi rahaga tehti projekt „Eesti keele tugi avatud
lähtekoodiga suurtes generatiivsetes keelemudelites" (Tartu Ülikool,
TalTech, EKI; treening LUMI-l; alguses kaheaastane, esimesed mudelid
oodati 2025 juuniks). Tulemus on EstLLM perekond Llama 3.1 baasil
jätkuva eeltreeninguga. Allikad:
https://kestlikuarengukeskus.ut.ee/en/content/researchers-teach-estonian-language-and-culture-language-models
ja https://arxiv.org/html/2603.02041v1

Fakt: teine Eesti kuju on teenus, mitte mudel: Bürokratt. 2022 teate
järgi oli kulutatud umbes 1,5 mln EUR ja nelja aasta eelarve lähenes
13 mln EUR-le; partnerid RIA, EKI, HTM ja eraettevõtted (Net Group,
Texta, Stacc, Microsoft, Solita). Allikas:
https://e-estonia.com/estonias-new-virtual-assistant-aims-to-rewrite-the-way-people-interact-with-public-services/

Tõenäoline: Eesti mudelite nõrk koht ei ole treening, vaid programmi
lõpp 2027. Vahehindamine 07.2025–02.2026 küsib otse, kas ja kuidas
pärast 2027 edasi rahastada. Allikas:
https://levellab.ee/en/portfolio/interim-evaluation-of-the-ministry-of-education-and-research-rd-programmes-estonian-language-technology-2018-2027-and-estonian-language-and-culture-in-the-digit/

### Läti — inimesed ja ökosüsteem, lipulaev ettevõttelt

Fakt: Language Technology Initiative (2023–2026, EL taastefond +
riigieelarve) lõppes 30.06.2026. Partnerid: Läti Ülikool, RTU, RSU,
IMCS, kirjanduse instituut ja Tilde. Väljundid: 19 rahvusvahelist
artiklit, keeleressursid, kõne- ja tekstilahendused, üks Läti
võimsamaid AI arvutustaristuid ja üle 9 mln EUR lisaraha kaasamist
(eesmärgist üle üheksa korra rohkem). Jätk on seitsmeaastane
strateegiaplaan ilma uue nimetatud eelarveta leitud allikas. Allikas:
https://www.vti.lu.lv/en/about-us/news/detail-view/t/110164/

Fakt: riiklik uurimisprogramm Letonika 2025–2028 saab riigieelarvest
6,2 mln EUR kokku (keel, kultuur, identiteet, sh keeletehnoloogia
arendus). DigiLATE projekt (22.12.2025–21.12.2028) saab 1 320 600 EUR
läti keele digitaalseks jätkusuutlikkuseks, sh LLM hindamine läti
keelele. Allikad:
https://www.researchlatvia.gov.lv/en/state-research-programme-letonika-development-latvian-and-european-society-approved
ja https://www.rtu.lv/en/rezekne/research-rezekne/projects-rezekne

Fakt: läti lipulaev ei tule programmist, vaid firmast. Tilde võitis
Large AI Grand Challenge'i: 250 000 EUR auhinda ja 2 mln GPU-tundi
LUMI-l. TildeOpen on 30B avatud mudel 34 Euroopa keelele, fookuskeelte
seas eesti, läti, leedu, soome; ungari on teises ringis. Tootja
mõõtmisel tokeni tõhusus võrreldes Llama-3-ga: läti +41%, leedu +37%,
soome +31%, eesti +28%. Allikad: https://tilde.ai/tildeopen-llm/ ja
https://aiboost-project.eu/tilde-has-successfully-trained-tildeopen/

Fakt: Tilde ise ütleb, et Lätil riiklikku keelemudeli programmi veel
ei ole ja seda on vaja: valitsuse algatus, eraldi eelarve, andmete
takistuste eemaldamine. See on ettevõtte seisukoht, mitte riigi
otsus. Allikas: https://tilde.ai/blog/how-to-preserve-latvian-in-ai-and-llm-era/

Fakt: AI Factory Antenna Latvia 2026–2028 eelarve on 8,4 mln EUR
(3,98 mln riiklik kaasrahastus), ühendus LUMI AI Factoryga Soomes,
kus on ka Eesti. Allikas:
https://www.izm.gov.lv/en/article/latvia-joins-european-artificial-intelligence-factories-network-strengthening-science-innovation-and-digital-literacy

### Leedu — kõige suurem raha, hange korpusele ja mudelile

Fakt: Majandus- ja Innovatsiooniministeerium eraldas 2021–2026
42,35 mln EUR 23 leedukeelse AI ressursi arendamiseks ettevõtlusele;
lisaks 10 mln EUR AI toodetele Kesk- ja Lääne-Leedus. Allikas:
https://investlithuania.com/blog/why-lithuania-and-the-baltics-are-the-future-of-ai/

Fakt: üks leping näitab kuju täpselt: „Üldise leedu keele korpuse ja
vektoriseeritud mudelite arendamine", detsember 2024 – aprill 2026,
lepingu väärtus 5 100 000 EUR, tellija Riiklik Digilahenduste
Agentuur, tegijad VDU, Neurotechnology, Tilde IT ja Krilas. Korpus
3,5 mld sõna; kaks mudelit: väike LT-MLKM-modernBERT (avalik
03.11.2025) ja suur DLKVM Llama3 baasil (avalik 15.04.2026), korpus
avalik CLARIN-LT ja Hugging Face'is, litsents NewGenLTU openRAIL.
Allikad: https://sitti.vdu.lt/en/development-of-the-general-lithuanian-language-corpus-and-vectorized-models/
ja https://www.neurotechnology.com/case-study-lithuanian-language-foundation-models.html

Fakt: LitAI AI Factory koguväärtus 130 mln EUR, pool EuroHPC
kaasrahastus, käivitus oodatakse 2027 esimeses kvartalis Vilniuses.
See on taristu, mitte keelemudel. Allikas:
https://www.globallegalinsights.com/practice-areas/ai-machine-learning-and-big-data-laws-and-regulations/lithuania/

Tõenäoline: Leedu ostab mudeli koos korpusega ja litsentsiga, seega
mudel ei jää ühe labori kätte. Hind on see, et hange lõpeb aprillis
2026 ja järgmise versiooni tellijat leitud allikais ei ole.

### Soome — mudelid ilma riikliku programmita, omanik AMD

Fakt: Poro 34B (soome, inglise, kood; Apache 2.0; 512 AMD MI250X
GPU-d LUMI-l) ja Viking 7B/13B/33B (Põhjamaade keeled, 2 T tokenit,
Apache 2.0) tegid Silo AI ja TurkuNLP HPLT projekti raames; TurkuNLP
rahastus EL Horizon Europe HPLT grant 101070350, arvutus CSC-lt.
Allikad:
https://www.amd.com/en/blogs/2024/europes-open-language-model-poro-a-milestone-for-european-ai-and-low-resource-languages.html
ja https://huggingface.co/LumiOpen/Viking-33B

Fakt: Poro 2 (8B ja 70B) on juba kohandus, mitte nullist treening:
Llama 3.1 baas, jätkuv eeltreening 165B tokeniga, litsents Llama 3.1
Community. Augustis 2026 lisandusid Poro 2 8B Long (kontekst 8192
pealt 131 072 peale) ja matemaatika reasoning eelvaade soome ja
inglise keeles; Poro 3 on lubatud. Allikad:
https://huggingface.co/LumiOpen/Llama-Poro-2-8B-base ja
https://www.amd.com/en/blogs/2026/extending-context-and-exploring-multilingual-reasoning-with-poro.html

Fakt: AMD ostis Silo AI juulis 2024 umbes 665 mln USD eest sularahas;
tiim jäi Helsingisse. Allikas: https://europeanpurpose.com/tool/silo-ai
(teisejärguline kokkuvõte, summa ja kuupäev on laialt teatatud).

Teooria: Soome kuju on kõige tugevam tehniliselt ja kõige nõrgem
suveräänselt. Mudelid on avatud ja jäävad alles ka siis, kui AMD
prioriteet muutub, aga uue põlvkonna otsus tehakse ettevõtte, mitte
keeleprogrammi sees. Eesti EstLLM ja Soome Poro 2 on sama retsept
(Llama CPT), erinevus on ainult maksjas.

### Ungari — akadeemia ilma rahata, suur mudel kinnine

Fakt: NYTK keeletehnoloogia rühm (ELTE) on teinud huBERT-i,
PULI-GPT-3SX (6,7B ükskeelne ungari GPT, üle 1 TB teksti), PULI
LlumiX-i Llama-2 ja Llama-3.1 baasil ning HuLU mõõdupuu. Riiklik
programm „Tudomány a magyar nyelvért" ehitab korpust MNSZ3 sihiga
10 mld sõna. Allikad:
https://nytud.hu/en/research-group/language-technology-research-group
ja https://www.researchgate.net/publication/373324650_Mono-_and_Multilingual_GPT-3_Models_for_Hungarian

Fakt: Racka-4B (ELTE, 2026) on Qwen3-4B reasoning baasi LoRA
jätkuv eeltreening 160B tokeniga (44% ungari, 24% saksa, 21%
inglise, 11% kood) Komondori HPC-l; litsents CC BY-NC-SA 4.0,
kasutus ainult uurimiseks. Autorid ütlevad kaardil otse: eraldi
rahastust ega granti mudeli ehitamiseks ei olnud, töö tehti
ülikooli tööaja, stipendiumide ja avaliku HPC juurdepääsuga.
Allikas: https://huggingface.co/elte-nlp/Racka-4B

Fakt: Racka artikkel nimetab OTP Banki juhitud riikliku toetusega
suuremahulist ungari mudelite algatust ja ütleb, et need mudelid ei
ole avalikud ega mõõdetavad. Allikas: https://arxiv.org/html/2601.01244v2

Fakt: OpenEuroLLM konsortsiumis (20 partnerit, 9 riiki, 20,65 mln
EUR EL raha) Ungari partnerit ei ole; ungari keel on kaetud, aga
ungari labor laua taga ei istu. Allikas:
https://www.mynds.ai/en/blog/articles/tenyleg-rosszabbul-erti-az-ai-a-magyart
(teisejärguline, kontrollida konsortsiumi nimekirjast enne registrisse
panekut).

## Arvud koos loendusmeetodiga

- Eesti keeleprogramm: umbes 0,81 mln EUR aastas (ministeeriumi
  aastane eraldis, 2018–2027 programm). Kümne aasta peale umbes
  8,1 mln EUR — see on arvutus samast aastasummast, mitte ametlik
  kogusumma.
- Leedu keeleressursid: 42,35 mln EUR 2021–2026, 23 ressurssi
  (ministeeriumi loendus Invest Lithuania kaudu). Üks korpuse ja
  mudelite leping sellest: 5,1 mln EUR.
- Läti: LTI kogusummat leitud allikad ei nimeta; nimetatud on üle
  9 mln EUR kaasatud lisaraha ja Letonika 6,2 mln EUR 2025–2028.
  Puuduv summa on auk, mitte null.
- Soome: riiklikku keelemudeli summat ei leitud, sest programmi
  mudeli nimega ei leitud. Nimetatud summad on EL HPLT grant ja
  ettevõtte müügihind 665 mln USD — kumbki ei ole keeleprogrammi
  eelarve.
- Ungari: Racka-4B eraldi rahastus 0 EUR autorite enda sõnul;
  korpuse programmi summat leitud allikad ei nimeta.

Teooria: kui summad ühte ritta panna ilma meetodita, näeb Leedu
viiskümmend korda Eestist suurem välja. Meetodiga on pilt teine:
Leedu ostab ressursse ettevõtlusele ja taristut, Eesti ostab
laborite aega. Mudeli kvaliteeti ei saa nendest summadest lugeda.

## Uudiste kontroll 2026-12-16

Fakt: 16.12 uudistest ei ole uut lipulaeva; uued kaardid järjekorda:
ByteDance Seedance 2.6 ja Doubao Seed 2.2 Turbo, Seed-World 1.0
eelvaade, Ora 9B robotmudel (Berkeley, CMU, Amazon FAR, Qwen3.5-9B
baas). Allikas: https://agipulse.org/digest/2026-12-16?lang=en
(teisejärguline digest, kaardid teha algallikatest).

## Järjekorda lisatud

- Eesti programmi järglane pärast 2027: vahehindamise soovitused ja
  kas EstLLM hooldus saab rahastuse.
- Läti LTI kogusumma ja seitsmeaastase plaani eelarve algallikast;
  Hugo.lv mudelikiht (milline mudel, kelle server).
- Leedu DLKVM kaart algallikast: parameetrid, openRAIL tingimused,
  leedu mõõdupuu number; järgmise versiooni tellija.
- Poro 3 ilmumine ja AMD Silo AI avatud mudelite jätk OpenEuroLLM
  sees; Viking 33B lõpetamine (1,3 T / 2 T tokenit kaardil).
- Ungari OTP mudelite register: mida on avaldatud, miks kinnine;
  OpenEuroLLM partnerite nimekiri kontroll.
- Seedance 2.6, Doubao Seed 2.2 Turbo, Seed-World 1.0 ja Ora 9B
  kaardid algallikatest (16.12.2026 uudised).
