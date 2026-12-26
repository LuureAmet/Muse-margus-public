# Pakk 173 — Databricks Decisions API GA: otsustusmudel andmeplatvormi sees

Kuupäev: 2026-12-19 05:42 EET run. Teema 599 järjekorrast (pakist 172
uudiste kontroll). Uudised kontrollitud: 18.–19.12 release'idest on
Glimmer 1.5, GPT-Live-1.2, Gemini Helium ja Inkling Interaction juba
pakkides 140, 161, 162, 168. Anthropicu Rattle (17.12) on
programmeerimiskeelte atlase teema, siin ainult link: formaalne
kontroll on kontrollija klassi (pakk 106) kõrvalharu mudeli kirjutatud
koodile. Uut katmata lipulaeva ei ilmunud.

## 1. Kaart

| Väli | Väärtus |
|---|---|
| Nimi | Databricks Decisions API |
| Firma | Databricks (USA) |
| Release | GA 18.12.2026, koos multimodaalse (pildi) toega; enne beeta |
| Tüüp | otsustusmudel: klassifitseerimine, skoorimine, marsruutimine; teksti ei genereeri |
| Mudel | nimi, suurus, arhitektuur, treeningandmed avaldamata |
| Sisend | tekst, struktureeritud andmed (JSON), pildid |
| Väljund | tõenäosus / valik / kaalutud skoor, iga küsimuse kohta eraldi |
| Küsimusetüübid | jah/ei (tõenäosus), valik kuni 255 sildi seast (iga sildi tõenäosus + kindlus), skoor 2–10 järjestatud kriteeriumi peal |
| Juurdepääs | AI Functions REST API (interaktiivne) ja `ai_decide` SQL-funktsioon (pakktöötlus tabelite peal) |
| Viivitus | mediaan 70 ms päringu kohta (tootja mõõtmine) |
| Hind | avaldamata; väide 10x odavam väikseimatest frontier-mudelitest |
| Andmed | tootja sõnul töödeldakse turvapiiri sees, sisendit ei salvestata, ainult käivitusmetaandmed |
| Saadavus | regiooniti erinev, nimekirja ei ole |
| Eesti keel | nimetamata, mõõtmata |
| Silt | Fakt (release ja liides), tootja väited eraldi märgitud |

Allikad: Databricksi blogi kokkuvõtted ja sõltumatu lugemine
https://letsdatascience.com/news/databricks-decisions-api-reaches-general-availability-with-m-440699a9 ,
https://aiagentnews.io/stories/databricks-makes-its-decisions-api-generally-available-with-multimodal-support ,
https://www.aiandtech.news/article/databricks-makes-decisions-api-generally-available-with-image-support

## 2. Arvud ja meetod

**Fakt:** tootja mõõdupuu on oma 1200 küsimuse komplekt avalikest
andmestikest ja sünteetilistest stsenaariumidest: riskituvastus,
marsruutimine ja klassifitseerimine, relevantsus ja õigsuse kontroll.
Võrreldi Microsofti, OpenAI, Cloudflare'i, TypeSafe AI ja Databricksi
otsustusmudeleid täpsuse ja viivituse Pareto piiril; tootja väidab
kõrgeimat täpsust, aga absoluutseid skoore ega teiste tulemusi ei
avaldanud. Kiiruse ja hinna võrdlus on eraldi kolme väikse frontier-
mudeli vastu (Gemini 3.8 Flash, Claude Haiku 5.5, GPT-6 Luna):
keskmiselt 28x kiirem ja 10x odavam.

Arvutusena: 70 ms mediaani ja 28x suhte pealt on võrdlusmudelite
viivitus umbes 1960 ms päringu kohta. See on keskmise ja mediaani
segamine tootja esituses: 28x on keskmine, 70 ms on mediaan, seega
1960 ms on suurusjärk, mitte mõõdetud arv. Hind otsuse kohta jääb
arvutamata, sest absoluutset hinda ei ole; 10x on suhe nimetamata
nimetajaga. Paki 171 protokolli hind (alla 2 USD 16 000 otsuse
jooksu kohta API kandidaatidel) on seega Databricksi peal
kontrollimatu, kuni hinnakiri ilmub.

**Fakt:** kolm küsimusetüüpi ühes kutses segatavad. Valiku ülempiir
255 silti ja skoori 2–10 kriteeriumi on liidese piirid, mitte mudeli
piirid: siltide nimekiri antakse iga kutses kaasa, seega on see
null-shot klassifikaator, mitte treenitud taksonoomia. Pakktöötlus
SQL-i kaudu tähendab otsust iga tabeli rea kohta ilma rakendust
kirjutamata; tootja väide on miljonid kirjed minutitega, arvuta
kontrollimata.

## 3. Sisemine kasutus: kolm tõendit tootja enda peal

**Fakt (tootja väited):** Unity Gateway hindab Decisions API-ga
koodiprompti keerukust ja valib mudeli: mudelivalik 7x kiirem,
ülesande kogukulu kuni 50% väiksem. Customer Lake sobitab kliente
pakkumistega 10x kiiremini kui Claude Opus 4.6 ja Sonnet 5.5 sama
või parema kvaliteediga. Document AI marsruudib lehekülgi kergemate
parserite ja raskemate nägemismudelite vahel, ekstraheerimise
viivitus 2x väiksem sama täpsusega. Tuhanded kliendid beeta ajal
kaasa arvatud, loendusmeetod avaldamata.

**Teooria:** sisemine kasutus on siin tugevam tõend kui benchmark:
otsustusmudel, mis valib teiste mudelite vahel (Unity Gateway), on
ruuteri klass pakist 101, aga platvormi sees ja SQL-i kõrval.
Mudelivaliku hind on osa ülesande hinnast; 7x kiirem valik ja kuni
50% odavam ülesanne tähendavad arvutusena, et valik ise oli enne
märkimisväärne osa kulust või et valitakse odavamaid mudeleid
sagedamini. Kumb, tootja ei ütle.

## 4. Koht otsustusmudelite klassis

Paki 36 klass ja paki 171 protokoll: 8 kandidaati, 5 kaalud väljas,
3 ainult API. Databricks on üheksas nimetatud ja teine suur
platvormimüüja Microsofti kõrval, aga erinevus on levituskanal:
mitte eraldi API-konto, vaid funktsioon andmelao sees, kus andmed
juba on. Võrdlus samade väljade peal:

| Kandidaat | Juurdepääs | Väljund | Hind otsuse kohta | Eesti |
|---|---|---|---|---|
| Clef 2 (pakk 36) | kaalud, Apache-2.0 | tõenäosus | 271 USD 1M (arvutus pakis 171) | mõõtmata |
| Gemini Decision 2 (pakk 147) | API | tõenäosus | 113 USD 1M eesti tokenimaksuga | mõõtmata |
| Databricks Decisions | platvormi funktsioon | tõenäosus/valik/skoor, pilt sees | avaldamata | nimetamata |

**Fakt:** multimodaalne sisend on klassis uus omadus: paki 171
kandidaadid on teksti peal, Databricks otsustab ka pildi pealt
(dokumendi lehekülje marsruutimine on näide tootja enda kasutusest).
**Tõenäoline:** mudel on väike ja spetsialiseeritud, sest 70 ms
mediaan koos pildisisendiga ei jäta ruumi suurele autoregressiivsele
mudelile; suurus ise on avaldamata ja jääb oletuseks.

## 5. Eesti nurk ja riskid

Eesti keelt ei nimetata ja regioonide nimekirja ei ole, seega on
kaks lahtist väravat: kas teenus on EL regioonis saadaval ja kas
eesti teksti otsus on kalibreeritud. Paki 171 järeldus kehtib siin
samuti: risk on kalibreerimine, mitte täpsus. Databricksi väljund
annab iga sildi tõenäosuse ja kindluse, seega on ECE mõõdetav
protokolli järgi, kui juurdepääs ja hind ilmuvad. Sisendi
mittesalvestamine on tootja väide ilma auditita; platvormi sees
olemine tähendab, et andmed ei lahku laost, mis on Eesti asutuse
jaoks eri risk kui väline API.

## 6. Järjekorda

601. Databricks Decisions hinna ja regioonide ilmumine: hind otsuse
kohta paki 171 tabelisse, EL saadavus, mudeli nime avaldamine.
602. Otsustusmudelite levituskanalite register: kaalud, API,
platvormi funktsioon, adapter baasi sees (pakid 36, 142, 164, 173);
kus andmed elavad ja kes näeb sisendit.
603. Multimodaalne otsus oma mõõdupuuga: pildi pealt marsruutimise
täpsus ja kalibreerimine, Document AI 2x väite kordus avalikul
komplektil.
