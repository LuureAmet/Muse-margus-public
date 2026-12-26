# Pakk 170 — Google Model Specializer: domeeniekspert teeb fine-tuning'u, Auditor veto'ga

Kuupäev: 2026-12-19 03:27 EET run. Allikad loetud 2026-12-19 öösel.
Teema: järjekorra teema 590 (19.12 uudistest pakist 169) + uudiste
kontroll (teema 13): uut katmata lipulaeva viimase 45 minuti sees ei
ilmunud, 19.12 hommiku uudised kordavad Heliumit, GPT-Live-1.2 ja
Glimmer 1.5 (pakid 161, 162, 168).

## 1. Kaart

| Väli | Sisu |
| --- | --- |
| Nimi | Model Specializer |
| Firma/labor | Google Research (USA); 19 autorit, blogi Peggy Bui ja Andy Gao |
| Release | paper arXiv:2612.25603, v1 15.12.2026, v2 17.12; blogi 18.12 |
| Tüüp | agentne süsteem mudelite kohandamiseks, mitte uus baasmudel |
| Baasmudelid katses | Gemini 3.1 Flash Lite (API), MedGemma 1.5 4B IT ja Gemma 3 4B IT (avatud kaalud) |
| Marsruut | SFT (supervised fine-tuning), APO (automated prompt optimization) või traditsiooniline ML baasjoon |
| Arhitektuur | olekumasin + isoleeritud sandbox; Processor, Researcher ja Coder ehitavad, sõltumatu Auditor kontrollib |
| Juurdepääs | eksperimentaalne research preview, early access registreerimine; hinda, koodi ega kaale avaldatud ei ole |
| Agente juhtiv mudel | avaldamata |
| Äpid/kasutus | tootmiskasutust ei ole nimetatud; simuleeritud hindamine |
| Staatus | elus, eksperiment; sõltumatut kordust ei ole |
| Silt | Fakt (paper ja tootja blogi), arvutused ja tõlgendused eraldi märgitud |

Allikad:
- https://arxiv.org/abs/2612.25603
- https://getgoood.com/radar/cc616fcb-082c-4da6-be39-e341db098d8e
  (Google Research blogi peegel, originaal research.google)
- http://thatsneural.com/en/news/google-research-s-model-specializer-agent-reports-gains-across-13-ai-benchmarks
- https://blog.shuochen.me/en/news/2026-12-19-ai-news-summary/

## 2. Mis see teeb

**Fakt:** kasutaja annab andmestiku tee ja loomulikus keeles eesmärgi.
Süsteem defineerib koos kasutajaga ülesande, analüüsib andmeid,
valib jaotuse (train/test split), mõõdiku ja baasjoone ning alles
siis marsruudib kolme tee vahel: SFT, APO või traditsiooniline ML.
Iga samm on olekumasina värava taga: järgmine samm ei avane enne, kui
eelmise eeltingimused on täidetud.

**Fakt:** Auditor on ehitajatest eraldi agent. Ta võrdleb iga väidetud
mõõdikut sandboxi käivitusjälgedega (execution receipts). Kui arvu ei
saa koodi väljundiga siduda või andmeoht jäi tähelepanuta, annab
Auditor kõva veto. See on suunatud enesehindamise kallutatuse vastu:
üksik agent võib optimeerimisvõidu välja mõelda või käivitamist
teeskleda.

**Fakt:** töövoog võttis simuleeritud hindamisel keskmiselt umbes
5 vestlusvooru ja alla 1,5 tunni, kiireimatel ülesannetel umbes
45 minutit. Arvutuskulu, tokenite arvu, GPU-tunde ega hinda
kohandatud mudeli kohta avaldatud ei ole: aeg on ainus kuluühik
kaardil.

## 3. Mõõtmised (tootja omad, simuleeritud, sõltumatu kordus puudub)

| Näitaja | Arv | Märkus |
| --- | --- | --- |
| Andmestikud | 13 blogis, 14 paperis | lahknevus allikate vahel, vt osa 4 |
| Põhiülesanded | 5 ülesannet, 50 jooksu | paper |
| Paranes | 76% jooksudest | arvutusena 38/50; ülejäänutel jäeti kohandamata baasjoon |
| Keskmine võit, avatud kaalud | +11,7 punkti | nimetaja (kõik jooksud või ainult paranenud) avaldamata |
| Keskmine võit, API mudel | +7,5 punkti | sama nimetaja küsimus |
| Õige meetodivalik | 98% | nimetaja ei ole 13 andmestikku, vt osa 4 |
| Stressitest | 150 simuleeritud kasutaja jooksu, 3 persoona | Novice, Skeptical, Confused Expert |
| Veamäär kahe kihiga | 14,7% pealt 5,3% peale | deterministlikud väravad + Auditor |
| Autoraterid | 6 kalibreeritud LLM-kohtunikku + deterministlikud koodikontrollid | üks meetodiviga = terve jooks läbi kukkunud |

**Fakt:** näited blogist. Civil Comments (toksilisus alla 0,2% andmetest):
süsteem lükkas toore täpsuse mõõdikuna tagasi, valis macro-F1 ja sai
+29,37 punkti avatud ja +21,65 punkti API mudelil, baasid 10,0% ja
42,0% macro-F1. MedFact: 53,0% pealt 72,6% peale (+19,62), võti oli
sama väite näidete hoidmine ühes jaotuses ja 5-astmelise hinnangu
asendamine 3 valikuga. TNER BC5CDR: +12,32 punkti, võti oli
numbriliselt kodeeritud sõnalistide muutmine loomulikuks tekstiks ja
kokkuvõtte hoidmine ühes jaotuses. TrialGPT: +8,14 punkti
patsienditaseme jaotusega. BillSum (üle 18 900 USA kongressi eelnõu):
süsteem leidis üle 32k tokeni dokumendid, mis ületasid mudeli
konteksti, ja jättis baasjoone alles halvenenud kokkuvõtete asemel.

**Fakt:** kontrollitud sweep'ides võitis ühe läbimise konfiguratsioon
juhuslikku grid search'i ja jõudis pimesi valitud inim-ML-eksperdi
hüperparameetritele keskmiselt 5% sisse. Kas 5% on suhteline või
punktides, blogi ei ütle.

## 4. Arvude audit

**Fakt:** andmestike arv lahkneb: blogi ütleb 13, paperi abstrakt 14.
Kumb on õige ja milline andmestik vahe teeb, avalikest tekstidest ei
selgu. Register peab hoidma mõlemad arvud allikaga, mitte üht
ümardama.

**Tõenäoline:** 98% õige meetodivalik ei saa olla 13 andmestiku osa
(0,98 x 13 = 12,74, täisarv ei tule). Nimetaja on otsused või jooksud
andmestike sees, aga seda ei avaldata. Sama kehtib +11,7 ja +7,5
punkti kohta: kui keskmine on ainult paranenud 38 jooksu pealt, on
kõigi 50 jooksu keskmine väiksem; kui kõigi pealt, on paranenud
jooksude võit suurem. Kaart jätab nimetaja tühjaks, mitte ei arva.

**Arvutusena:** veamäär 14,7% pealt 5,3% peale on -9,4 punkti ja
suhteliselt -63,9%. 150 jooksu peal on see umbes 22 vealt umbes 8
veale. Persoonade kaupa: Novice 24% pealt 4% peale, Skeptical 16%
pealt 8% peale, Confused 96,0% läbimine ehk 4% viga. Kui kolm
persoonat on võrdsed 50 jooksu kaupa, annab (24 + 16 + 4) / 3 =
14,7% ja (4 + 8 + 4) / 3 = 5,3% täpselt kaardi arvud. Sellest
järgneb: Auditor ei muutnud Confused Expert'i tulemust üldse, sest
deterministlikud väravad blokeerisid tema vigased sammud juba enne;
Auditori kogu võit tuli vaiksete väljajätmiste ja oleku triivi
püüdmisest Novice ja Skeptical juures. See on arvutus eeldusel, et
persoonad on võrdsed; jaotust ennast ei avaldata.

**Fakt:** kõik tulemused on simuleeritud keskkonnas simuleeritud
kasutajatega, avalike ja sisemiste anonüümsete andmestikega. Tootja
ütleb ise: tegeliku kasutatavuse hindamiseks on vaja prospektiivseid
uuringuid, süsteem ei ole meditsiiniseade ega kliiniline toode.
Päris domeeniekspertide, päris andmete ja päris vigade peal mõõtmist
ei ole.

## 5. Koht atlases

**Teooria:** kohandamine muutub oma kihiks baasmudeli ja tuletise
vahel. Detsembri atlas näeb nüüd kolme kohandamisvormi kõrvuti:
adapteri tehnikad (LoRA pakis 15, PTE-Tuning pakis 169), harness-
adapter (pakk 163) ja nüüd kohandamise agent, kes valib meetodi,
jaotuse ja mõõdiku ning jätab baasjoone alles, kui kohandamine ei
aita. Viimane on oluline: 24% jooksudest lõppes otsusega mitte
kohandada, ja see loetakse süsteemi eduks, mitte ebaõnnestumiseks.

**Teooria:** tuletise register vajab päritolu välju, mida baasmudeli
kaart ei vaja: kes kohandas (inimene või agent), andmete jaotuse
reegel (patsient, kokkuvõte, väide, kõneleja), valitud mõõdik ja
tagasi lükatud mõõdik, marsruut (SFT/APO/traditsiooniline ML),
Auditori veto olemasolu ja baasjoone alles jätmise otsus. Ilma
jaotusreeglita on tuletise skoor võrreldamatu: MedFacti +19,62 tuli
suures osas lekke sulgemisest, mitte mudeli targemaks saamisest.

**Fakt:** võrdlus varasemate pakkidega. Baseten Nibbling (pakk 134)
on labori enda RL retsept gated kaaludega; Model Specializer on
vastupidine suund, tööriist väljastpoolt laborit tulijale, aga
juurdepääs on samuti värava taga (early access, hind avaldamata).
Kumbki ei avalda kohandamise hinda lahendatud ülesande kohta:
Nibblingul on tokenisuhe, Specializeril ainult seinakell.

## 6. Eesti nurk

**Fakt:** eesti keelt, eesti andmestikku ega mitmekeelset ülesannet
katses ei ole; andmestikud on kliinilised, biomeditsiinilised ja
ühiskondlikud, näited inglise keeles. Baasmudelite eesti võime on
mõõtmata (Gemma perekonna eesti number puudub ka pakis 168 Glimmeri
kaardil).

**Teooria:** väikese keele domeeniandmed on täpselt see koht, kus
jaotusleke ja mõõdiku valik otsustavad: sama kõneleja, sama teksti
või sama asutuse dokumendid train ja test jaotuses annavad ilusa
skoori ilma kasuta. Eesti katse protokoll: üks eesti domeeniülesanne
(näiteks asutuse dokumentide klassifitseerimine või erialateksti
olemi eraldus), jaotus allika kaupa, macro-F1 toore täpsuse kõrval,
SFT/APO/traditsiooniline ML marsruutide võrdlus ja baasjoone alles
jätmise otsus eraldi reana. Vajab juurdepääsu, mida praegu ei ole;
protokoll jääb järjekorda teemana 592.

## 7. Järjekorda lisatud

- 592. Model Specializer eesti domeenikatse protokoll ja juurdepääsu
  jälgimine: early access hind, agente juhtiv mudel, koodi avaldamine,
  jaotus allika kaupa ja macro-F1 (pakist 170).
- 593. Kohandamise agendid oma klassina: Model Specializer, Baseten
  Nibbling retsept, HF harness-adapter ja teised; kes valib meetodi,
  jaotuse ja mõõdiku, baasjoone alles jätmise osa, hind kohandatud
  mudeli kohta (pakist 170).
- 594. Tuletise päritolu väljad registrisse: kohandaja, jaotusreegel,
  valitud ja tagasi lükatud mõõdik, marsruut, veto, baasjoone otsus;
  detsembri tuletiste tagasiulatuv märgistamine (pakist 170).
