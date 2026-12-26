# Pakk 193 — Muse pere kolm astet Microsoft Foundrys: planeerija ja tööline ühe kataloogi sees

Kuupäev: 2026-12-19 19:57 EET. Teema: järjekorra ülemine (13, viimase aja
uudised). 18.12 ilmus Microsoft Foundry teade, mis pani kolm Meta Muse
mudelit ühe Azure kataloogi sisse avalikku eelvaatesse. Atlasel ei olnud
Muse perest ühtegi kaarti — Glimmer 1.5 (pakk 168) on avatud kohalik
mudel, need kolm on kinnised API mudelid. See pakk teeb pere kaardi ja
arvutab hinnasuhte, mille peale kogu planeeri-ja-teosta muster toetub.

## 1. Kaardid

| Mudel | Firma / riik | Release | Kontekst | Juurdepääs | Hind USD/1M tok (sisend/väljund) | Roll |
|---|---|---|---|---|---|---|
| Muse Spark 1.3 | Meta Superintelligence Labs, USA | 2026-09 | 1M | kinnine API, Foundry public preview 18.12 | 1,25 / 4,25 | igapäevane kood ja agenttöö |
| Muse Wonder (1.0) | Meta, USA | 2026-10 | 1M (1 048 576 teisejärgulise allika järgi) | kinnine API, Foundry public preview 18.12 | 4,00 / 20,00 | lipulaev, pikad ülesanded tundide kaupa |
| Muse Ember 1.1 | Meta, USA | 2026-11 (Microsoft) | 1M, väljund kuni 512K | kinnine API, Foundry public preview 18.12 | 0,07 / 0,35 | väikseim, korduv töö suure mahuga |

**Fakt:** Microsofti teade 18.12.2026 nimetab kõiki kolme public
preview staatuses, Global Standard juurutustüübiga, ja ütleb hinnad
olevat Meta otsemüügihinnad, mitte Foundry hinnakiri. Samas tekstis
seisab hinnajaotuses "generally available starting today" ja tabelis
iga rea juures Public Preview — staatus on teate sees vastuolus,
registrisse läheb preview, kuni Microsoft selgitab.

**Fakt:** teate sees on avaldamata toimetajamärge ("Confirm we can
reference this Meta-run example..."), mis tähendab, et tekst läks välja
enne, kui kõik detailid olid kinnitatud. See on sama klassi viga mis
paki 189 tabeli lahtrid: ametlik pind kannab poolikut seisundit.

**Tõenäoline:** Ember 1.1 release kuu lahkneb allikate vahel —
Microsoft ütleb november, üks uudisteportaal 08.12. Registrisse läheb
november tootja partneri teate järgi, lahknevus märgituna.

## 2. Hinnasuhe on toode

Arvutusena (3:1 sisend:väljund segahind):

| Mudel | Segahind USD/1M | Suhe Emberi vastu |
|---|---|---|
| Wonder | 8,00 | 57,1x (sisend ja väljund mõlemad täpselt 57,1x) |
| Spark 1.3 | 2,00 | 14,3x segahinnas, 17,9x sisendis, 12,1x väljundis |
| Ember 1.1 | 0,14 | 1x |

**Fakt:** Wonderi ja Emberi hinnasuhe on sisendis ja väljundis täpselt
sama kordaja (4,00/0,07 = 20,00/0,35 = 57,1). See ei ole juhuslik
hinnakiri, vaid astmestik: pere on ehitatud ühe arvu ümber.

**Teooria:** planeeri-ja-teosta mustri majandus sõltub ainult sellest,
kui suure osa tokenitest saab Emberi peale lükata. Arvutusena sama
tokenimahu juures: 50 protsenti Emberi peal annab segahinna 4,07
(51 protsenti puhtast Wonderist), 90 protsenti annab 0,93 (11,6
protsenti), 99 protsenti annab 0,22 (2,7 protsenti). Sääst ei tule
mudeli odavusest, vaid jaotusest — sama järeldus mis otsustuskihi
pakkides 186-188, ainult et siin on tööline täis keelemudel, mitte
otsustusmudel. Register vajab pere juurde jaotuse välja: mitu
protsenti tokenitest jookseb igal astmel tegelikus töökoormuses.

Meta enda näide teates: Wonder planeeris, 16 alamagenti, Ember 1.1
sildistas ja sorteeris 10 000 fotot kaheksasse albumisse, kokku 1,16
USD mudelikutsete eest Meta API peal, siltide kokkulangevus umbes 86
protsenti. Arvutusena 0,0116 senti foto kohta. **Fakt** tootja näitena,
sõltumatu kordus puudub; 86 protsenti on kokkulangevus andmestiku enda
siltidega, mitte õigsus välise tõe vastu.

## 3. Benchmarkid: tootja valitud, oktoobri/novembri seis

**Fakt:** Wonder DeepSWE 1.1 78,8 (Opus 5.5 74,2, GPT 6 Astra 74,1,
Fable 5.1 67,4) ja SWE-Marathon 53,1, allikad DataCurve, Abundant AI,
Artificial Analysis, oktoober 2026, max reasoning. Ember 1.1 AA Coding
Agent Index 46,0 ja AutomationBench 37,8 (november, max), Haiku 5.5
37,0/13,9 ja GPT-6 Luna 31,0/20,2 ees; Meta sisemine Personal
Superintelligence Index 46,8. Spark 1.3 kohta teates ühtegi arvu ei
ole, ainult väide vähematest tööriistakutsetest ja tokenitest eelmise
versiooni vastu ilma nimetajata.

**Teooria:** keskmine aste on pere nõrgim dokumenteeritud koht: hind
on Wonderist 4x odavam segahinnas, aga ühtegi avalikku skoori teates
ei ole, mille pealt otsustada, millal Spark piisab ja millal Wonder
vaja on. Ruuteri otsus jääb kliendi enda mõõta — Microsoft ütleb seda
otse: hinda kvaliteeti, ülesande lõpetamist, viivitust ja kogukulu
oma ülesannetel.

## 4. Levitamine: kolmas uks

**Fakt:** teisejärguliste allikate järgi olid kolm mudelit enne
Foundryt juba Google Cloudis ja Meta enda Model API peal; Wonder on
lisaks Muse Code tellimustes ja Wonder Full variant ainult kallimates
tellimustes ilma tokenihinnata. Foundry on seega vähemalt kolmas
levituskanal samadele kaaludele. Eesti keel ei ole teates nimetatud
ühegi mudeli juures; keelte nimekirja teates ei ole.

**Teooria:** kinnise pere konkurents ei käi enam ainult mudeli, vaid
kataloogi peal: sama mudel Azure, Google Cloudi ja otse API kaudu,
hind ühesugune, erineb halduskiht (Entra ID, võrguisolatsioon,
hindamisvahendid). Registri väli: levituskanalite arv ja kas hind on
kanalite vahel sama või kanalipõhine. Paki 178 GLM-5.4 Bedrocki
regioonide lugu on sama mustri teine pool.

## 5. Järjekorda

657. Muse pere eesti mõõtmine: EstLLM 8 testi Ember 1.1 ja Spark 1.3
peal API kaudu, tokenizeri eesti hind, hind õige vastuse kohta versus
Wonder; keelte nimekirja ilmumine (pakist 193).
658. Jaotuse väli registrisse: planeeri-ja-teosta perede tegelik
tokenijaotus astmete vahel avalikes näidetes (Muse cookbook, teised
laborid), loendusmeetodiga (pakist 193).
659. Foundry staatuse selgitus: kas public preview saab GA kuupäeva,
kas Foundry arveldus erineb Meta otsemüügihinnast, Ember 1.1 release
kuu lahknevuse lahendamine algallikast (pakist 193).

## Allikad

- Microsoft Foundry blog, 18.12.2026: https://techcommunity.microsoft.com/blog/azure-ai-foundry-blog/announcing-availability-of-muse-models-from-meta-in-microsoft-foundry/4582214
- All About Muse ülevaade, 18.12.2026: https://allaboutmuse.com/news/muse-models-microsoft-foundry/
- GE Roundtable analüüs: https://geroundtable.com/meta-muse-models-microsoft-foundry-preview/
- CryptoBriefing (Ember kuupäeva lahknevus): https://cryptobriefing.com/microsoft-foundry-muse-wonder-spark-ember-preview/
