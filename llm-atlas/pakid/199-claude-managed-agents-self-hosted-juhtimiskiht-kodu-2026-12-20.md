# Pakk 199 — Claude Managed Agents self-hosted: juhtimiskiht tuleb koju, mudel jääb välja

Kuupäev: 2026-12-20 00:27 EET. Uudiste kontroll: uut katmata
lipulaeva viimastel tundidel ei ilmunud (19.12 Helium, GPT-Live-1.2
ja Glimmer 1.5 on pakkides 161, 162, 168). Katmata leid on
18.12 privaatbeetana avatud self-hosted Claude Managed Agents —
mitte mudel, vaid agendi juhtimiskiht (harness) kliendi enda
taristul. Järjekorra ülemine teema 13 on uudiste kontroll.

## Kaart

| Väli | Self-hosted Claude Managed Agents |
|---|---|
| Firma / riik | Anthropic, USA |
| Release | privaatbeeta teade 18.12.2026; kaks teisejärgulist allikat dateerivad käivituse 12.11.2026 |
| Tüüp | agendi juhtimiskiht (API, agent loop, sessioonide salvestus), mitte mudel |
| Parameetrid / kontekst | ei kohaldu; mudel on valitav Claude või oma värava taga olev mudel |
| Juurdepääs | ainult konto meeskonna kaudu, avalikku allalaadimist ei ole; serveri tarkvara oma litsentsilepinguga (Software License Agreement: Claude Managed Agents Server), mitte avatud lähtekood |
| Äpid / kasutused | pikad autonoomsed agentide sessioonid, dünaamilised töövood kuni 1000 agenti jooksu kohta |
| Huvitav omadus | kolm astet ühe API taga: pilve liivakast, oma liivakast, oma server; nimi ütleb, mida ise majutad |
| Eesti keel | ei kohaldu; keele määrab valitud mudel, dokumentatsioon keeli ei loenda |
| Staatus | elus, privaatbeeta; majutatud teenus ise on beeta alates 08.04.2026 |

Allikad: https://platform.claude.com/docs/en/managed-agents/self-hosted ,
https://platform.claude.com/docs/en/managed-agents/self-hosted/differences ,
https://platform.claude.com/docs/en/managed-agents/self-hosted/quickstart ,
https://www.ai-primer.com/engineer/stories/claude-managed-agents-self-hosted-beta ,
https://dev.to/paullovelace/claude-managed-agents-can-now-run-self-hosted-cma-server-postgres-16-and-the-session-hour-math-4nk9 ,
https://sysart.consulting/insights/claude-agents-enterprise/ ,
https://ecorpit.com/managed-agents-api-comparison-openai-claude-cursor-grok-2027/

## 1. Mis liikus ja mis ei liikunud

**Fakt (algallikas, Anthropicu dokumentatsioon):** Managed Agents
jaguneb kaheks majutatavaks osaks — liivakastid, kus tööriistad
käivad, ja teenus: API, agendi silmus ning agentide, sessioonide ja
sessiooniajaloo salvestus. Oma liivakastid (alates 19.05.2026)
tõid esimese osa kliendi juurde. Uus aste toob ka teenuse:
`cma-server` teenindab API-t, jooksutab silmust ja salvestab ajaloo
kliendi PostgreSQL 16+ baasi. Server ise kunagi shelli ega
failitööriistu ei käivita; seda teevad workerid liivakastides, iga
sessioon oma konteineris või podis (Docker Compose või Helm).

**Fakt:** mudel ei liigu. Iga mudelikutse saadab serverilt välja
kogu senise vestluse koos tööriistade sisendite ja tulemustega
valitud pakkujale: vaikimisi Claude API, alternatiivina Amazon
Bedrock, Claude Models on Google Cloud, Microsoft Foundry või
kliendi oma mudelivärav. Claude API kutse kannab ka sessiooni,
agendi ja keskkonna ID-sid. Anthropicu sõnul puudub tal
ligipääs kliendi serverile ja selle logidele.

**Tõenäoline:** kuupäevade lahknevus (12.11 käivitus kahes
ülevaates, 18.12 privaatbeeta avamine uudistes) tähendab, et
dokumentatsioon ja piiratud juurdepääs olid olemas novembris ning
detsembris laiendati või kuulutati beeta avalikult. Algallikas
kuupäeva ei nimeta, seega registrisse lähevad mõlemad kuupäevad
eraldi väljadena: esimene jälg ja avalik teade.

## 2. Hind: sessioonitund kaob, arve ei kao

**Fakt:** majutatud teenus maksab tokenid pluss 0,08 USD iga
jooksva sessioonitunni kohta, ooteaeg tasuta. Anthropicu näites
maksab üks tund Opus 5.5 peal (50 000 sisend- ja 15 000
väljundtokenit) kokku 0,58 USD, millest juhtimiskiht on
arvutusena 13,8 protsenti. Teisejärgulises võrdluses maksavad
5000 kümneminutilist jooksu kuus Claude Managed Agentsil umbes
1389 USD; sessioonitundide osa on arvutusena 833 tundi korda
0,08 ehk 66,7 USD, umbes 4,8 protsenti koguarvest.

**Fakt:** self-hosted hind ei ole avalik — dokumentatsioon ja
ülevaated ütlevad ühtemoodi: küsi konto meeskonnalt. Seega väide
"oma server säästab 0,08 tunnist" on poolik: sääst on teada,
asendushind mitte. Register vajab hinna välja koos allikaga,
mitte nulli.

**Teooria:** juhtimiskihi hind on tahtlikult väike osa arvest,
sest müüdav asi on token. Oma serveri tegelik väärtus ei ole
66 dollarit kuus, vaid ajaloo ja mandaatide hoidmine oma baasis
ning mudelipakkuja vahetatavus värava kaudu. Kes ostab ainult
säästu, ostab vale asja.

## 3. Erinevused on toote osa, mitte joonealune märkus

**Fakt (algallikas, erinevuste leht):** oma server algab tühjalt —
majutatud teenusest ei saa importida agente, oskusi, võlvi
mandaate, mälu ega vanu sessioone; ID-d tuleb kliendis ümber
kirjutada. Puuduvad: pilvekeskkonnad (400), Messages API ja muud
API-d väljaspool Managed Agentsit (404), webhookid, sessiooni
tulemuse määratlus, eelvalmistatud docx/pdf/pptx/xlsx oskused,
Dreams (404). Väljas on vaikimisi MCP serverid, Git hoidlad,
veebitööriistad ja failide üleslaadimine, kuni need eraldi
seadistada; veebitööriistade puudumine ei anna viga, agent lihtsalt
jookseb ilma nendeta.

**Fakt:** dünaamilised töövood on vaikimisi sees ja agendi
kirjutatud skriptid jooksevad serveri enda protsessi sees, väljas
igasugusest liivakastist, piiratud interpretaatoris. Üks jooks
võib käivitada kuni 1000 agenti, umbes 64 korraga (API seda ei
garanteeri), eluiga umbes ööpäev, sessioonis vaikimisi 10 avatud
jooksu. Heakskiidu sammu enne jooksu algust ei ole; pidur on
sessiooni eelarve. Oma serveril tähendab see: mudeli kirjutatud
kood elab samas protsessis, mis hoiab ajalugu ja mandaate.

**Fakt:** ainult oma serveril on neli asja: mudelipakkuja valik,
ühekordne sisselogimine oma identiteedipakkuja kaudu rühma
rollidega, oma saladuste haldur võlvi mandaatidele ja agendi
allkirjastatud lühiajaline token MCP kutsetele. Kolm mandaati
jagunevad: serveri API võti rakendustele, inferentsi mandaat
ainult serverile, keskkonna võti workeritele.

## 4. Lahtiühendamise test (pakk 113 kolm lõiget)

**Fakt / arvutusena:** interneti lõige — silmus, ajalugu ja
liivakastid elavad edasi, aga iga mudelikutse sureb, kui värava
taga ei ole kohalikku mudelit. Tarnija liidese lõige — API on
kliendi serveril ja SDK töötab edasi, aga uued versioonid,
litsents ja allalaadimine tulevad konto meeskonna kaudu; iga
release tuleb ise paigaldada. Välismaise logini lõige — sisenemine
käib oma identiteedipakkuja või kohaliku serveri võtmega, see
lõige on läbitud.

**Teooria:** see on hooldus (custody), mitte suveräänsus.
Juhtimiskiht kodus muudab, kelle baasis ajalugu elab ja kelle
võtmed tööriistu liigutavad, aga mõtlemine jääb välja, kuni
värava taha pannakse oma kaaludega mudel. Atlase register vajab
harness'i kaardile kolme välja: kus elab ajalugu, kus jookseb
silmus, kus jookseb mudel — kolm erinevat riiki võivad olla
ühes tootes korraga. Sama kolmik kehtib Bürokrati (pakk 112) ja
UK MoD hanke (pakk 113) hindamisel.

## 5. Mida järgmisena kontrollida

Järjekorda: self-hosted hinna ja litsentsi tingimuste ilmumine
avalikku dokumentatsiooni; kas oma värava taga kohaliku avatud
mudeliga (näiteks Beam 1.0 või Mistral 5 Nano) töövood töötavad
ja mis maksab 1000 agendi jooks tokenites; töövoo skriptide
piiratud interpretaatori sõltumatu turvakontroll; kas OpenAI ja
Google toovad oma juhtimiskihi samamoodi kliendi juurde või jääb
see Anthropicu eristuseks.
