# Pakk 154 — Cohere North Code: platvorm ilma uue mudelita ja nimetu kübermudel selle sees

Kuupäev: 2026-12-18. Järjekorra teema 528 (17.12.2026 uudised, pakist 150).
Uudiste kontroll 18.12: uut katmata lipulaeva ei ilmunud — Mistral 5,
Inkling Interaction, Claude Conjectures, EmbeddingGemma for Biomedicine ja
FIDA-Bench on pakkides 139, 140, 145 ja 152 juba kaetud.

## 1. Mis ilmus

**Fakt:** Cohere teatas 17.12.2026 North Code'ist — ettevõtetele mõeldud
AI koodiplatvormist, mis ühendab koodiagendid, valikulise turvaülevaatuse
igal pull requestil ja tsentraliseeritud halduse (governance) üheks
tooteks. See ei ole uus keelemudel. Platvorm on mudeliagnostiline:
administraator ühendab ükskõik millise pakkuja mudelid ja vahetab tiimi
vaikimisi mudelit ühe seadega. Allikas: Cohere enda blogi
https://cohere.com/blog/introducing-north-code (avaldatud 2026-12-17).

**Fakt:** Paigaldus täna ainult Cohere enda eraldatud taristul
(organisatsioonile reserveeritud). Kliendi oma pilvekonto ja on-premises
on plaanis 2027. Mudeli inferentsi jaoks pakutakse Model Vaulti
(eraldatud privaatne inferents) või ühendust olemasolevate endpointidega:
Amazon Bedrock, Microsoft Azure, Google Vertex AI, avatud kaalud oma
GPU-del, isemajutatud endpointid. Model Vaulti avatud mudelite seas
nimetab Cohere enda mudeleid ja NVIDIA Nemotron agentic coding mudeleid.

**Fakt:** Halduskiht on toote tuum: iga mudelikutse läheb läbi keskse
halduskihi, kirjutatakse eksporditavasse auditilogisse. Reeglid on
hierarhilised — tiimid ja repod saavad reegleid ainult rangemaks teha,
mitte lõdvemaks. Piirata saab mudeleid, tööriistu, shell-käske ja MCP
servereid; määrata saab, millised tegevused vajavad inimese kinnitust ja
millised on täielikult blokeeritud. Eelarvepiirid inimese ja tiimi kaupa.
Kohalikud agendi transkriptid jäävad arendaja sülearvutisse, promptid ja
kood jõuavad ainult organisatsiooni kinnitatud endpointidesse.

## 2. Nimetu kübermudel platvormi sees

**Fakt:** Turvaülevaatus pull requestidel töötab Cohere enda treenitud
proprietary "cyber-capable" mudelil. Mudelil ei ole avalikku nime,
versiooni, parameetrite arvu, benchmarke ega litsentsi. Teisene allikas
(FlowSynt, Cohere FAQ põhjal) ütleb, et kübermudelite kohta tuleb
lisainfot jaanuaris 2027 ja mudel on ametlikult välja laskmata
(unreleased). Allikas:
https://news.flowsynt.com/cohere-north-code-sovereign-coding-platform-2026-12-17/

**Fakt:** Koodiülevaatuse osa ehitub cubicule — AI koodiülevaatuse firmale,
mille Cohere ostis novembris 2026 (teade 13.11.2026). Samal päeval
teatas Cohere ka Tšehhi haavatavuste otsimise firma AISLE omandamise
lõpetamisest (suletud 10.11.2026); AISLE tegutseb edasi nime Cohere Cyber
all ja oli tehingu eel raporteerinud üle 650 CVE leidmisest 14 kuuga.
Need olid Cohere kolmas ja neljas strateegiline omandamine 2026. aastal
pärast Reliant AI-d (mai) ja Aleph Alpha-t (september, vt pakk 49).
Allikad: https://app.dealroom.co/news/note/cohere-buys-aisle-and-cubic-to-add-cyber-defense-to-sovereign-ai
ja https://www.osler.com/en/about-us/representative-work/cohere-10/

**Tõenäoline:** Nimetu kübermudel on AISLE/Cohere Cyber liini mudel või
selle peal treenitud — ajastus (ost november, toode detsember, "cyber"
silt) ja cubicu ülevaatuskihi eristamine mudelist toetavad seda, aga
Cohere ei ole päritolu avalikult kinnitanud. Registrisse läheb päritolu
väljana "kinnitamata, tõenäoliselt AISLE liin".

**Fakt:** cubicu enda varasemad numbrid on kolmandalt osapoolelt:
Martiani sõltumatul edetabelil oli cubic märtsis 2026 F1 65,7%
(täpsus 73,2, saagis 59,6), eespool GitHub Copilotit (62,6), CodeRabbitit
(60,2), Qodot (59,0) ja Cursor Bugbotit (57,0) — aga need numbrid ei
nimeta mudelit, mis ülevaatuse taga oli, ja on ostueelsed. Allikas:
https://tomrochette.com/agents/code-review/cubic/

## 3. Avatud lähtekoodi kiht ja hind

**Fakt:** North Code ehitub avatud lähtekoodiga projektidele OpenCode ja
T3 Code, teistele avatud teekidele ja Cohere enda avatud kaaludega
mudelitele. Cohere sõnul on see "karastatud" ettevõtte privaatsus- ja
turvanõuete jaoks. Avatud tuum + kinnine halduskiht + kinnine kübermudel
on kolme kihiga jaotus ühes tootes.

**Fakt:** Avalikku hinnakirja ei ole. Hind on paigalduse kaupa, müügi
kaudu, tiimi suuruse ja mudelite järgi. Tasuta taset ega ise-registreerumist
ei ole. North Code on eraldi tellimus Cohere North tööplatvormist.
Allikas: https://aiincontext.com/articles/cohere-puts-governance-first-with-north-code-for-enterprise-agents

**Fakt:** Kasutusnumbrid on tootja enda logidest: nädalate jooksul pärast
sisemist kasutuselevõttu kasutasid Cohere insenerid North Code'i üle
kolme korra rohkem kui varasemat enimkasutatud kooditööriista; nädala
kasutajate arv peaaegu kolmekordistus ja ligi 9 kümnest kasutas seda
veel nelja nädala pärast. Sõltumatut auditi ei ole; loendusmeetod
(mudelikutsete logid, kolmanda osapoole tööriistade kasutus ilma
automaatse ülevaatuseta) on osaliselt kirjeldatud teisestes allikates.

## 4. Kaart registri skeemi järgi

| Väli | North Code (platvorm) | Nimetu kübermudel |
|---|---|---|
| Firma / riik | Cohere, Kanada (Toronto) | Cohere (tõenäoline päritolu AISLE, Tšehhi) |
| Release | 17.12.2026, ettevõtete paigaldus | välja laskmata, jaanuar 2027 lisainfo lubadus |
| Tüüp | koodiagentide platvorm + halduskiht | küber/turvaülevaatuse spetsialist |
| Parameetrid | ei ole mudel | avaldamata |
| Juurdepääs | müügi kaudu, hind paigalduse kaupa | ainult North Code sees, valikuline PR-ülevaatus |
| Paigaldus | Cohere taristu täna; oma pilv ja on-prem 2027 | koos platvormiga |
| Päritolu | OpenCode + T3 Code (avatud) + cubic (ost 11.2026) | kinnitamata |
| Staatus | elus, beeta ei ole nimetatud | elus, nimetu |
| Silt | Fakt | Fakt (olemasolu), Tõenäoline (päritolu) |

## 5. Miks see atlase jaoks oluline on

**Teooria:** See on Fable/Mythos vormi (pakk 34) ja kaitsekihi registri
(pakk 129) peegelpilt. Seal oli kaitsekiht mudeli ümber ja sai lõpuks
versiooni; siin on spetsialistmudel platvormi sees ja ei saa isegi nime.
Mudel kui müüdav üksus kaob halduskihi taha: ostja ostab reeglid,
auditilogi ja paigalduskoha, mudel vahetub ühe seadega. Registri jaoks
tähendab see, et "release" tuleb loendada kahes kihis — platvormi
release ja mudeli release eraldi — muidu loeme detsembri mudelite hulka
toote, milles uut avalikku mudelit ei ole, ja jätame loendamata mudeli,
mis on olemas aga nimetu.

**Teooria:** Suveräänsusväide ja paigaldus ei kattu veel: toode on
mõeldud organisatsioonidele, kelle kood ei tohi lahkuda perimeetrist,
aga täna jookseb see Cohere taristul ja on-prem on 2027 plaan. Sama
mustrit nägime UK MoD hankes (pakk 113, lahtiühendamise test) ja
Bürokrati kihis (pakk 112): operatiivne suveräänsus on test, mitte silt.
North Code puhul on test lihtne — kas 2027 on-prem tegelikult ilmub ja
kas see töötab võrguühenduseta koos kohaliku mudeliga.

**Fakt:** Eesti nurk puudub: keelte nimekirja, eesti keele tuge ega
Eesti klienti ei ole avaldatud. Koodiplatvormi puhul on keeleküsimus
väiksem kui vestlusmudelil, aga kommentaaride ja dokumentatsiooni
keel on mõõtmata.

## 6. Järjekorda lisatud

- Kübermudeli jaanuari 2027 avaldus: nimi, versioon, benchmarkid,
  kas AISLE päritolu kinnitatakse (pakist 154).
- North Code on-prem 2027 tegelik ilmumine ja võrguühenduseta test;
  oma pilvekonto paigalduse kuupäev (pakist 154).
- Platvormi ja mudeli release'i kahekihiline loendus detsembri
  release'idel: mitu "uue mudeli" uudist oli tegelikult platvorm
  nimetu mudeliga sees (pakist 154, ühendab teemaga 516).
