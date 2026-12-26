# Pakk 325 — ChatGPT finantsteenustele, Hebbia sammud ja Muse WhatsAppi värav: andmed, samm ja jaotus otsustavad

Kuupäev: 2026-12-23 22:57 EET run. Järjekorra ülemine teema 13 (uued
huvitava omadusega mudelid uudistest). Uudiste kontroll: GLM-5.4 kaalud
(pakk 317), Claude 5.6 JSON (pakk 319), Kimi K3.2 Flash (pakk 271) ja
OpenAI safety case (pakk 324) on juba sees. Grok 4.8 ei ole 23.12
seisuga ikka ilmunud; 3,6T treening on lubatud 24.12. Kolm katmata
rida 21.–23.12 uudistest: sama lipulaev müüakse andmekihtidega
paketina, kliendi kasu mõõdetakse sammudes mitte tokenites ja
agendi jaotuskanal suletakse rivaalidele kaks päeva enne oma agendi
turuletoomist.

## 1. ChatGPT for Financial Services: mudel on vahetatav osa, andmed on toode

**Fakt:** OpenAI uuendas 22.12.2026 ChatGPT for Financial Services
toodet: GPT-6 Astra asemel jookseb nüüd GPT-6.3 Astra (ilmunud
11.12), lisaks uus finantsotsingu indeks sama taristu peal mis
ChatGPT veebiotsing, Company Screeners tööriist, Email with ChatGPT,
Earnings Calls ja Live Events ning sünkroonitud Exceli, Wordi ja
PowerPointi lisandmoodulid ühise ajaloo, skillide ja mäluga. Toode
tuli välja 10.09.2026 GPT-6 Astraga, disainipartnerid Morgan Stanley
ja Evercore; detsembri uuenduse juures nimetatakse BBVA, Evercore,
Millennium, Cantor Fitzgerald ja a16z. See on eraldi plaan ChatGPT
Enterprise peal, müük käib müügitiimi kaudu, avalikku hinnakirja ei
ole ja tavaline Enterprise ei sisalda finantsandmestikke.

| Väli | Väärtus |
|---|---|
| Nimi | ChatGPT for Financial Services, 22.12 uuendus |
| Firma / riik | OpenAI, USA |
| Mudel | GPT-6.3 Astra, API hind 8/40 USD 1M tokeni kohta, vahemälu 0,40 |
| Tüüp | vertikaalne tööruum: mudel + otsinguindeks + andmevood + Office |
| Juurdepääs | müügitiimi kaudu, hind avaldamata, tööruumi kaupa |
| Eesti keel | nimetamata |

**Fakt:** sisseehitatud andmevooge on nüüd 11, uued on LSEG I/B/E/S
analüütikute konsensus 9 mõõdiku ja 5 aasta ajalooga ning Grata
Intelligence keskmise turu eraettevõtete profiilid ja käibehinnangud.
Vanad: SEC EDGAR, Quartr, Daloopa, Fiscal.ai, PitchBook Data
Essential Feed, Crunchbase, Nasdaq, FMP ja LSEG News. Voogudel on
oma piirid mudeli kõrval: Daloopa 24 tunni viivitus ja 3000
andmepunkti kasutaja kohta kuus, Nasdaq ja FMP hinnad vähemalt 15
minuti viivitusega ja ainult USA aktsiad, LSEG News ainult USA
finantsprofessionaalidele. Olemasolevate tellimuste jaoks on üle 50
finantskonnektori ja üle 10 000 plugina kataloog; Datasite MCP
ühendus laseb tehingutiimil andmeruumi dokumente ChatGPT sees
analüüsida nii, et failid jäävad Datasite'i ja õigused jõustab
Datasite. S&P Global, MSCI, Moody's, Dow Jones Factiva ja LSEG
ühise sisselogimise töö on käimas, kuupäeva ei ole.

**Fakt:** OpenAI mõõtis GPT-6.3 Astrat 56 oma investeerimispanga
ülesandel: keskmine 50,9 protsenti Claude Fable 5.2 46,8 protsendi
vastu, ehk arvutusena +4,1 punkti, ja kulu ülesande kohta 12,95
versus 43,26 USD, arvutusena -70,1 protsenti ehk 3,34x odavam.
Mõlemal mudelil on sama API nimekirjahind 8/40, seega vahe ei tule
tokenihinnast, vaid sellest, mitu tokenit ja tööriistakutset ülesanne
võtab. Test on tootja enda oma, oma ülesannetel, ühe nimetatud
rivaali vastu; sõltumatut kordust ei ole.

**Teooria:** vertikaaltoote kaart vajab andmekihi välju mudeli
väljade kõrvale: voogude arv, viivitus, kvoot kasutaja kohta kuus,
regioonipiir ja see, kas fail jääb omaniku süsteemi. Mudelivahetus
22.12 ei muutnud ühtegi neist piiridest; Daloopa 3000 punkti lagi
otsustab kasutaja kuu töö rohkem kui konteksti pikkus. Sama muster
nagu pakis 322 OnStari värav ja pakis 154 North Code platvorm:
toode on kihtide pakett, mudel on selle vahetatav osa. Järjekorda
1063.

## 2. Hebbia: kasu mõõdetakse sammudes, nimetaja jääb avaldamata

**Fakt:** OpenAI avaldas 21.12.2026 kliendiloo Hebbiast, M&A
agentide firmast (asutatud 2020, kogutud 161 mln USD, sellest 130
mln Series B juulis 2024). Hebbia testides vajasid varasemad OpenAI
mudelid teatud finantsanalüüsideks tavaliselt üheksa sammu,
GPT-6.3 Astra umbes viis. Pealkiri ütleb 40 protsenti vähem samme;
arvutusena on 9 pealt 5 peale -44,4 protsenti, seega pealkirja arv
on ümardatud allapoole. Näide: laenulepingu definitsioon rakendatakse
teise dokumendi arvudele, parandatud tingimustel arvutatakse
laenuvõtja suhtarvud uuesti ja näidatakse kvartal, kus
kovenandi puhver õhukeseks läheb.

| Väli | Väärtus |
|---|---|
| Nimi | Hebbia agendid GPT-6.3 Astra peal, kliendilugu 21.12 |
| Firma / riik | Hebbia, USA; mudel OpenAI |
| Arhitektuur | oma ML mudelid leiavad kohad ja arvud, lipulaev rakendab definitsiooni |
| Mõõdik | sammud õige vastuseni: 9 pealt umbes 5 peale |
| Juurdepääs | kinnine platvorm, hind avaldamata |
| Eesti keel | nimetamata |

**Fakt:** lugu ei avalda valimi suurust, baasmudeli nime, veamäära,
tokenite arvu, viivitust ega kulu. Hebbia enda varasem uurimus
fine-tune'is 14B–32B avatud mudeleid dokumentidest kohtade
väljavõtmiseks ja sai 8–9 punkti paranemist; tema tokeniökonoomika
kirjutus ütleb, et vahemälu tabamused vähendavad töötlemiskulu kuni
90 protsenti. API hinnakiri paneb piiri: sisend kuni 272 000 tokenit
8/40 USD 1M kohta, sellest üle terve päring 16/60, ehk sisend
kahekordistub ja väljund kasvab 1,5x. Toores dokumentide valamine
konteksti sööb sammude säästu ära; Hebbia ahel hoiab päringu piiri
all oma väljavõttemudelitega.

**Teooria:** samm on uus mõõtühik ülesande hinna kõrval pakist 13 ja
pakist 106 kontrollijate registrist: samm loendab mudeli otsuseid,
mitte tokeneid, ja iga samm on koht, kus viga sisse tuleb. Aga samm
ilma nimetajata on pealkirjaühik: registrisse kuulub sammude kõrvale
valim, baasmudel, veamäär ja tokenid sammu kohta, muidu ei saa 40
protsenti võrrelda ühegi teise kliendilooga. Kaks finantsrida samas
pakis näitavad sama asja kahest otsast: OpenAI müüb andmekihti,
Hebbia müüb ahelat, mis hoiab lipulaeva sisendi väikesena.
Järjekorda 1064.

## 3. Muse WhatsAppis Indias: jaotuskanal suletakse enne oma agendi tulekut

**Fakt:** Meta piiras WhatsApp Business API tingimusi oktoobris 2025
nii, et AI-teenus, kus AI on põhitöö, ei tohi platvormi kasutada;
tingimus jõustus 15.01.2026 ja tabas ChatGPT-d, Perplexityt,
Microsofti ja India teenuseid Haptik AI ning PuchAI. Rivaalide
ligipääs lõppes Indias ja mitmel muul turul 14.12.2026; Meta enda
agent Muse tuli Indias välja 16.12, arvutusena kaks päeva hiljem.
WhatsAppil on Indias üle 500 miljoni kasutaja, suurim turg. Muse
teeb toiminguid: ostud, piletid ja reisi broneeringud, kirjad,
toidutellimused ja tagasimaksete järelkontroll WhatsAppi või oma
äpi kaudu; ühe allika järgi on partnerbrände ligi 20, sealhulgas
Zomato, Swiggy ja MakeMyTrip, UPI maksetega. Samal nädalal tuli ka
Muse Network: kasutaja Muse saab suhelda usaldatud inimeste
Muse'dega, võrrelda kalendreid ja teha plaane, kinnitused jäävad
inimesele.

| Väli | Väärtus |
|---|---|
| Nimi | Muse Indias WhatsAppis + Muse Network |
| Firma / riik | Meta, USA; turg India |
| Release | rivaalid välja 14.12, Muse sees 16.12.2026 |
| Tüüp | toiminguid tegev agent jaotuskanali sees |
| Juurdepääs | oma agent sees, rivaalid väljas Business API tingimusega |
| Eesti keel | nimetamata |

**Fakt:** Jaipurist pärit mittetulundusühing Together We Fight
Society esitas 19.12 India konkurentsiametile CCI-le 505-leheküljelise
kaebuse: kui amet ei käse rivaalide ligipääsu taastada, tuleb Muse
WhatsAppis Indias keelata seni, kuni kolmandad assistendid on
väljas. CCI kinnitas 22.12, et vaatab asja läbi; vaheotsust ei ole.
India IT-minister ütles 18.12, et ministeerium kutsub Meta välja
selgitama; formaalset sammu ei ole teatatud. Sama küsimus on 2026
jooksul olnud EL-i Komisjoni, Ühendkuningriigi CMA, Brasiilia CADE
ja Türgi konkurentsiameti laual; üks allikas nimetab Indiat
neljandaks suureks jurisdiktsiooniks, teine loendab samad neli enne
Indiat, seega jurisdiktsioonide arv sõltub loendusmeetodist ja jääb
siin lahtiseks.

**Teooria:** see on juurdepääsu vorm, mida pakk 05 ja pakk 21 ei
katnud: mudel ei ole keelatud ega lekkinud, keelatud on rivaali
koht kanalis. Register vajab jaotuskanali välja: millises äpis agent
elab, kas kanal lubab rivaale ja millise tingimuse sõnastusega
(otsustab Meta oma äranägemise järgi). Kaks kuupäeva kõrvuti, 14.12
välja ja 16.12 sisse, on kogu loo tõend; järjekord on argumendi osa,
mitte juhus, aga kavatsuse tõendit dokumentides ei ole ja see jääb
teooriaks. Järjekorda 1065.

## Loendus ja uudised

Loendusmeetod: kolm katmata rida 21.–23.12 uudistest, iga rida üks
kord. Uut avalikku keelemudelit 0/3, vertikaaltoode andmekihiga 1/3,
kliendiloo sammumõõdik 1/3, jaotuskanali värav 1/3, kaalud väljas
0/3, sõltumatu mõõtmine 0/3, eesti keel nimetatud 0/3. Iga rea
peamine arv vajab tingimust kõrvale: 50,9 protsenti tootja 56
ülesande, 40 protsenti nimetaja ja 500 miljonit kasutajat kanali
reegli kõrvale.

Uudised: Grok 4.8 ikka ilmumata, 3,6T treening lubatud 24.12.

## Allikad

- ChatGPT finantsteenused, andmed ja piirid: https://aigcdev.com/en/articles/chatgpt-for-financial-services-gpt-6-3-astra-guide-2026
- ChatGPT finantsteenused, 56 ülesannet ja kulu: https://itdigest.com/fintech/openai-updates-chatgpt-for-financial-services-with-gpt-6-3-astra/
- ChatGPT finantsteenused, piirid ja hind: https://www.thedevdrift.com/blog/chatgpt-for-financial-services-gpt-6-3-astra-data-sources-access
- Hebbia sammud ja 272K piir: https://innovative-production.jp/en/news/hebbia-gpt-6-3-astra-40pct-fewer-steps-pricing-guide
- Hebbia nimetaja puudumine: https://welcome.ai/content/hebbia-reports-gpt-63-astra-cuts-financial-analysis-steps-by-44
- Hebbia taust ja vahemälu: https://www.ainvest.com/news/hebbias-40-percent-fewer-steps-claim-collides-with-the-fine-print-2612/
- Muse India kaebus: https://techcrunch.com/2026/12/22/indian-nonprofit-asks-competition-regulator-to-block-muse-on-whatsapp-unless-rival-ai-assistants-are-allowed/
- CCI ja kuupäevad: https://www.medianama.com/2026/12/223-cci-investigates-meta-whatsapp-ai-ban/
- Muse Network ja India: https://theaiinsider.tech/2026/12/23/meta-expands-muse-with-an-ai-agent-network-while-facing-an-antitrust-complaint-in-india/
