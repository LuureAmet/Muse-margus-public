# Pakk 357 — SMASH, Glass-Box Compaction ja Judge Before You Reuse

Kuupäev: 2026-12-24 22:57 EET. Järjekorra teema 13 (uudiste kontroll).
Kõik arvud autorite mõõtmisel, kui ei ole märgitud teisiti.
Eesti keel: 0/3 nimetamata.

## 1. SMASH: Structured Memory from Agent Session Hypergraphs (arXiv 2612.38062, 22.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | SMASH (Structured Memory from Agent Session Hypergraphs) |
| Autorid | Yi Lin, Guanye Li, Hanyuan Zhu, Kuai Fang; asutus abstraktis nimetamata |
| Release | arXiv v1 22.12.2026 23:44 UTC, kajastus 24.12 |
| Tüüp | agentmälu struktuurikiht muutmata sessioonilogide peal, mitte uus baasmudel |
| Arhitektuur | sessioonisisesed täitmise hüperservad + sessioonidevahelised sõltuvuslingid, väliseid embeddinguid ei kasuta |
| Juurdepääs/litsents | paper avalik; koodi ja kaalude litsents otsingus kinnitamata |
| Äpid | koodi lokaliseerimise ja pika sessiooniga agendid, tihendatud kontekst |
| Huvitav omadus | lugemisaja avalikustamine ja ülesandepõhine kirjutamisluba on eraldi; kehtetuks muutunud protseduuriga seotud kirjutamine blokeeritakse tööriistakõnede järjekorrast sõltumata |
| Staatus | eeltrükk, sõltumatu kordus puudub |
| Silt | Fakt (autorite arvud), Teooria (üldistus päris sessioonidele) |

**Fakt:** SMASH ei ehita eraldi embedding-ladu. See paneb olemasoleva
sessioonilogi peale hüpergraafi: sessiooni sees jälgitakse
väljakutse hüperservi tihendamise kontrollpunktidest tagasi, et
taastada otsuse jaoks olulised vaatlused ja eristada varasemaid
vaatlusi samal ajal antud tööriistakõnedest. Sessioonide vahel
hoitakse toe kaotanud järeldused tagasi ja blokeeritakse
kehtetuks muutunud protseduuridega seotud kirjutamised. Garantii on
Lean 4-s mehhaniseeritud fikseeritud sõltuvuste ja kõnede
omistamise eeldusel; Go ja Pythoni tuumad on Leani vastu
diferentsiaalselt testitud, kolmepoolne hulgatäpne pariteet
520/520 testil autorite mõõtmisel.

**Fakt:** simuleeritud Repo-Compacted-SWE komplektil tõstab
hüperserva läbimine lokaliseerimise F1 34,83 protsendilt 47,39
protsendile ehk +12,56 punkti kontrollpunktidega andmevoograafi
vastu. MEME v1.1 peal tõstab sõltuvuse sulundi tagasihoidmine
täpsuse 50,73 protsendilt reataseme salvestusega 88,45
protsendile ehk arvutusena +37,72 punkti. Ülesandepõhine valve
lõikab ohtlikud kirjutamised kontrollitud ümberplaneerimises
kuldsete sõltuvustega 25/48 pealt 0/48 peale; külmutatud
automaatse eraldamisega jääb 11–14/48 ehk arvutusena
22,9–29,2 protsenti. Ühendatud süsteem jõuab simuleeritud
Diary-Compacted-Guard komplektil 91,7 protsendi vastavuseni
(88/96) nulli ohtliku kirjutamisega.

**Teooria:** peamine lõhe ei ole graaf, vaid sõltuvuste päritolu.
Kuldsete sõltuvustega on ohtlik kirjutamine 0/48, automaatse
eraldamisega 11–14/48, seega garantii kehtib struktuuri, mitte
selle automaatse täitmise kohta. Register vajab mälu kõrvale
sõltuvuse allika välja: inimese antud, logist eraldatud või
mudeli tuletatud, koos eraldaja veamääraga. See jätkab pakki 351:
mälukaardi kehtivuspiir saab siin täitmismehhanismi, aga ainult
nii hea sõltuvuste kvaliteediga, kui sisend lubab. Eesti keel
nimetamata.

Allikad:
- https://arxiv.org/abs/2612.38062v1
- https://paperswithlean.com/paper/2612.38062.html
- https://hangingcontext.com/stories/2026-12-24/agent-memory-is-becoming-a-program-not-a-notebook/

## 2. Glass-Box Your Compaction (arXiv 2612.37982, 22.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | Glass-Box Your Compaction: Explaining and Controlling Agent Working Memory with Graph Edits |
| Autorid | Bofeng Cao, Ruqi Yang, Jiatong Yan, Li Lucy, Shixiao Liang, Haotian Ma |
| Release | arXiv v1 22.12.2026 22:03 UTC, kajastus 24.12 |
| Tüüp | konteksti tihendamise juhtimine ja jälgimine graafiredaktsioonidega |
| Arhitektuur | ajalugu graafina; õpetaja valitud redaktsioonidel treenitud riskimudel valib kustutatavad ja ühendatavad sõlmed |
| Juurdepääs/litsents | paper avalik; koodi ja kaalude seis otsingus kinnitamata |
| Äpid | pika tööajalooga agendid, tööriistakõnede komplekt BFCL |
| Huvitav omadus | iga tihendamine jätab jälje: mis säilitati, eemaldati, ühendati või ümber kirjutati; peatamispunkt annab mälu säilitamise suhte |
| Staatus | piloot, sõltumatu kordus puudub |
| Silt | Fakt (autorite piloot), Teooria (üldistus) |

**Fakt:** autorite lähtekoht on mõõtmise auk: tihendamist
hinnatakse tavaliselt konteksti pikkuse ja ülesande õnnestumise
järgi, ilma et öeldaks, milline teave säilis, eemaldati või
ühendati. Graafiesitus teeb need valikud nähtavaks ja
juhitavaks. Riskimudel on treenitud õpetaja valitud
redaktsioonidel ja valib igal sammul kustutatava või ühendatava
sõlme; peatamispunkti muutmine annab kulu ja õnnestumise kõvera
mälu säilitamise suhte kaupa. Piloodis andis kokkuvõtmine
lühema töömälu kui vaatluste maskeerimine.

**Fakt:** 38 sobitatud BFCL testküsimusel kasutasid õpitud
graafiredaktsiooni poliitikad 33–39 protsenti vähem kumulatiivseid
täitja tokeneid kui täisajaloo baasjoon Identity. Objektikeskne
poliitika sobitas Identity 25 õnnestumist, olekukeskne jõudis
27 õnnestumiseni; arvutusena 25/38 ehk 65,8 protsenti ja
27/38 ehk 71,1 protsenti, vahe 5,3 punkti kahe ülesande peal.
Valim on väike ja õpetaja valikute kvaliteet on poliitika lagi,
seega arv on piloodi signaal, mitte tootmisgarantii.

**Teooria:** tihendamine muutub mustast kastist auditeeritavaks
redaktsioonide jadaks. Registrisse kuulub harness'i kõrvale
tihendamise jälje väli: kas säilitatud, eemaldatud ja ühendatud
osad on eraldi loetletud ning kas peatamispunkti saab valida
säilitamise suhte järgi. See on paki 356 Ling-Harness tihenduse
mõõdetav paariline: seal on reeglid koodis, siin on redaktsioonide
jälg ja selle hind tokenites. Eesti keel nimetamata.

Allikad:
- https://arxiv.org/abs/2612.37982v1
- https://ai.axisterian.com/news/glass-box-your-compaction-explaining-and-controlling-agentwork-56e310d5ea

## 3. Judge Before You Reuse / EMA (arXiv 2612.38590, 23.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | Judge Before You Reuse: Experience Management with Decision Models for LLM Agents; süsteem EMA (Experience Management Agent) |
| Autorid | Haoting Zhang, Te Xu, Heng-Yu Lee, Jun Xiao, Niranjan Uma Naresh, Yunduan Lin; kajastuse järgi Amazon, UIUC ja CUHK |
| Release | arXiv v1 23.12.2026 08:40 UTC |
| Tüüp | kogemuse taaskasutuse värav agendi ajaloo ja uue ülesande vahel |
| Arhitektuur | genereeriv LLM kirjutab viidetega nõuandepaketi, otsustusmudel vastab eeldefineeritud asjakohasuse ja toe küsimustele tõenäosustega; täitev agent muutmata |
| Juurdepääs/litsents | paper avalik; koodi ja kaalude seis otsingus kinnitamata |
| Äpid | korduvate ülesannetega agendid, kontrollijaga mõõdetud varasemad katsed |
| Huvitav omadus | kaks otsust eraldi: millised varasemad sammud kehtivad uuele ülesandele ja kas kirjed toetavad neid |
| Staatus | eeltrükk, sõltumatu kordus puudub |
| Silt | Fakt (autorite arvud), Teooria (üldistus) |

**Fakt:** EMA ei anna agendile toorest ajalugu. See teeb igale
ülesandele lühikese viidetega nõuandepaketi kontrollitud
varasematest katsetest. Sees kirjutab genereeriv LLM nõuande ja
otsustusmudel hindab eeldefineeritud küsimustega asjakohasust ja
tuge, vastuse tõenäosustega. Autorite sõnul aitas EMA kõige
rohkem siis, kui varasemad katsed olid praeguse ülesandega
lähedalt seotud.

**Fakt:** kajastuse arvude järgi oli uutel ülesannetel, mille
ajaloos olid seotud ülesanded, aga mitte katseid sama ülesande
kohta, õnnestumine EMA nõuandega 52 protsenti, toore ajaloo
lugemisega 26 protsenti ja ilma ajaloata 17 protsenti ehk
arvutusena 2,0 korda toore ajaloo ja 3,1 korda ajaloota taseme
vastu. Nõuande kirjutas Claude Sonnet 5, hindas Strands Decider
12B v2 ja ülesandeid tegi Claude Code Claude Sonnet 4.6-ga.
Ülesannete arv ja hind nõuandepaketi kohta otsingus ei selgunud,
seega kulu õige ülesande kohta jääb lahtiseks.

**Teooria:** otsustusmudel saab uue töökoha: mitte lõppotsus,
vaid mälu taaskasutuse luba. See ühendab paki 36 otsustusmudelid
paki 351 mälukaardi kehtivuspiiriga: valija ja järjekord valivad
näited, EMA hindab, kas näide üldse kehtib ja kas kirje toetab
nõuannet. Register vajab mälu kõrvale taaskasutuse värava välja:
kes hindas asjakohasust, millise lävega ja kas nõuanne kannab
viiteid algkirjetele. Eesti keel nimetamata.

Allikad:
- https://arxiv.org/abs/2612.38590v1
- https://synapt.dev/axon/2026-12-24/
- https://justinperea.com/research/2026-12-24

## Loendus ja uudiste kontroll

Katmata 3, uut baasmudelit 0/3, kaalud kinnitatud 0/3, litsents
kinnitatud 0/3, sõltumatu skoor 0/3, eesti keel 0/3. Kõik kolm
on agentmälu kihid olemasolevate mudelite ümber: struktuur ja
kirjutamisluba (SMASH), tihendamise jälg (Glass-Box), taaskasutuse
värav (EMA). Uudised: Grok 4.8 ikka ilmumata 24.12 kontrolli
järgi, xAI lehed näitavad ikka Grok 4.7-t, 3,6T treeningu algus
kinnituseta (Musk'i postitus, kaarti ega API-d ei ole).
Järjekorda 1160–1162.
