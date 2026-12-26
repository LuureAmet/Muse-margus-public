# Pakk 358 — Unustamise hind, Skill Lock-In ja Session Master Kit

Kuupäev: 2026-12-24 23:42 EET. Järjekorra teema 13 (uudiste kontroll).
Kõik arvud autorite mõõtmisel, kui ei ole märgitud teisiti.
Eesti keel: 0/3 nimetamata.

## 1. Unustamise privaatsushind (arXiv 2612.39085, 23.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | Some Things Are Best Left Remembered: The Privacy Cost of Forgetting in AI Agents |
| Autor | Igor Santos-Grueiro; asutus abstraktis nimetamata |
| Release | arXiv v1 23.12.2026 13:28 UTC |
| Tüüp | agentmälu kustutamise privaatsusanalüüs, mitte uus baasmudel |
| Arhitektuur | täpne kustutamine versus kasutajast sõltumatu salajase seemne säilitamine; ainult varasemaid valikuid kopeeriv mälu eraldi juhuna |
| Juurdepääs/litsents | paper avalik CC BY 4.0 märgiga arXiv lehel; koodi seis otsingus kinnitamata |
| Äpid | korduvad ostud ja muud teenused, mis seovad valikud sessioonide vahel kokku |
| Huvitav omadus | kustutamine lähtestab ka juhuslikkuse, mis hoidis valikud järjepidevad; teenus näeb seetõttu rohkem kasutaja vastuvõetavaid valikuid |
| Staatus | eeltrükk, põhisammud Leanis kontrollitud autorite sõnul, sõltumatu kordus puudub |
| Silt | Fakt (autorite tõestus ja mõõtmine), Teooria (üldistus teistele teenustele) |

**Fakt:** autor defineerib unustamise hinna täpse kustutamise
lisalekkena bittides. Kui sessioonid kordavad sama ülesannet,
väldib seda tööriist, mis säilitab ainult kasutajast sõltumatu
salajase seemne. Mälu, mis ainult kopeerib varasemaid valikuid,
ei tee kustutamist kunagi halvemaks kui mälu puudumine; autorite
sõnul kontrollib Lean põhisamme.

**Fakt:** üheksal mudelil, kolmes avaldatud agentmõõdupuudest
ehitatud keskkonnas ja kahe kasutuses oleva mälusüsteemi
promptidega kirjutatud mälude peal lasi mälu kustutamine
viieteistkümne sessiooni keskel teenusel näha 0,35 võrra rohkem
(95 protsendi vahemik 0,32–0,38) kasutaja kolmest kuni viiest
vastuvõetavast valikust kui mälu säilitamine, kui kasutaja
küsis kordusostu ja tulemuste järjekord muutus sessioonide
vahel. Arvutusena on 0,35 valikut 7,0–11,7 protsenti kolme
kuni viie valiku komplektist. Autori järeldus: mälusüsteem
kustutagu kasutaja andmed ja säilitagu seeme.

**Teooria:** kustutamine ei ole üks toiming. Andmed ja
järjepidevust hoidev juhuslikkus on kaks eri kihti ning nende
koos kustutamine võib privaatsust halvendada. Register vajab
mälu kõrvale kustutamise vormi välja: mis kustutatakse, mis
seeme jääb, kelle käes seeme on ja kas teenus seob valikud
kokku. See jätkab pakki 110 unustamisest: seal peitis
unustamine teadmise, siin võib kustutamine paljastada eelistuse.
Eesti keel nimetamata.

Allikad:
- https://arxiv.org/abs/2612.39085v1

## 2. Skill Lock-In ja PAWL (arXiv 2612.38463, 23.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | Skill Lock-In: Silent Retirement Failures in Self-Evolving LLM Skill Libraries; meetod PAWL (Paired Anytime-valid Watchdog for Libraries) |
| Autorid | Xing Zhang, Guanghui Wang, Yanwei Cui, Ziyuan Li, Wei Qiu, Fangwei Han, Bing Zhu, Peiyang He; kajastuse järgi AWS ja HSBC |
| Release | arXiv v1 23.12.2026 07:09 UTC |
| Tüüp | eneseareneva agendi oskuste raamatukogu elutsükkel, mitte uus baasmudel |
| Arhitektuur | oskus jäetakse juhuslikult kõrvale samalaadsetel ülesannetel, et saada ilma oskuseta võrdlus; korduva vaatamise juures kehtivad usalduspiirid juhivad vastuvõttu ja pensioni |
| Juurdepääs/litsents | paper avalik; koodi ja kaalude litsents otsingus kinnitamata |
| Äpid | koodioskused ja muud taaskasutatavad protseduurid agentide raamatukogus |
| Huvitav omadus | harv kasutus, optimistlik kohtunik ja marsruudi muutus koos hoiavad kahjuliku oskuse elus ka jätkuva hindamise juures |
| Staatus | eeltrükk, kahjulikud oskused istutatud, sõltumatu kordus puudub |
| Silt | Fakt (autorite katsed), Teooria (üldistus päris raamatukogudele) |

**Fakt:** kohtuniku kallutatus mõjutab eemaldamist ja
vastuvõttu erinevalt. Kui tagasiside nõrgendab mõõdetud mõju
märki muutmata, jääb null tähenduslikuks otsustuspiiriks, aga
lubav vastuvõtureegel võib lasta läbi palju suurema tegeliku
kahju. PAWL hindab oskuse panust nendel ülesannetel, kus seda
kasutatakse, jättes oskuse juhuslikult kõrvale, et hoida
ülesandega sobitatud ilma oskuseta võrdlust. Kajastuse järgi
jäetakse kõrvale 15 protsenti oskusele suunatud ülesannetest.

**Fakt:** nelja lahendajaperekonna ja kahe elava LLM-kohtuniku
peal pensionile saatis PAWL ühes sobitatud optimistliku
tagasiside seadistuses 16/18 istutatud kahjulikust oskusest,
õnnestumiste loendamise baasjoon 2/18; arvutusena 88,9 versus
11,1 protsenti, vahe 77,8 punkti. Kajastuse järgi oli
simuleeritud vale läbilaskmise määr 0,45 ja lahendaja Claude
Opus 4.7; määra 0,70 juures olid arvud 8/18 versus 0/18 ehk
44,4 versus 0 protsenti. Sõelutud, silmuse sünteesitud
koodioskuste peal võttis PAWL tugeva simuleeritud optimistliku
tagasiside juures vastu 15/18 kasulikku kandidaati ehk 83,3
protsenti ja 0/18 kahjulikku testitud eelarve sees; kajastuse
järgi võttis lihtne keskmise lävi vastu 13/18 kahjulikku ehk
72,2 protsenti. Autorite enda piir: hoitud komplekti tulemused
ei tõesta täpsuse paranemist ja kahjud olid istutatud.

**Teooria:** oskuste raamatukogu kasv ei ole kvaliteedi tõend;
ilma ilma-oskuseta võrdluseta mõõdab loendus kohtuniku
optimismi ja kasutussagedust, mitte oskuse panust. Register
vajab oskuse kõrvale pensioni välja: kõrvalejätmise osa,
võrdluse olemasolu, kohtuniku vale läbilaskmise määr ja
vastuvõtu lävi. See on paki 357 EMA paariline teisel pool:
EMA hindab, kas kogemust tohib taaskasutada, PAWL hindab, kas
oskus tohib raamatukokku jääda. Eesti keel nimetamata.

Allikad:
- https://arxiv.org/abs/2612.38463v1
- https://synapt.dev/axon/2026-12-24/
- https://yanhua.ai/research/pawl-skill-lock-in-self-evolving-skill-libraries-2612-38463/en.html

## 3. Session Master Kit (arXiv 2612.39690, 23.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | Session Master Kit: Running a Long-Lived Autonomous Loop |
| Autor | Leszek Sliwko; kajastuse järgi Anthropicu insener, kit isiklik avatud lähtekoodiga projekt, mitte Anthropicu toode |
| Release | arXiv v1 23.12.2026 18:30 UTC, kood GitHubis |
| Tüüp | mitme sessiooni ja mitme pakkuja koodiagentide koordineerimiskomplekt, mitte uus baasmudel |
| Arhitektuur | üks pikaealine mastersessioon planeerib ja vaatab üle, mitme pakkuja tööagendid teevad muudatused, üks inimene otsustab; ülesanded, küsimused ja vastused ainult lisatavas registris |
| Juurdepääs/litsents | kood avatud lähtekoodiga GitHubis; täpne litsents otsingus kinnitamata |
| Äpid | tundidepikkused koodiagendid, kontekstiakna täitumise ja tihendamise ületamine |
| Huvitav omadus | konks võib tihendamise tagasi hoida, kuni masteri üleandmismärge on aegunud; üleandmine on tihendamise tingimus, mitte palve |
| Staatus | ühe arendaja nelja projekti eneseraport, projektid nimetamata, sõltumatu kordus puudub |
| Silt | Fakt (autori register), Teooria (üldistus teistele tiimidele) |

**Fakt:** otsused püsivad ainult lisatavas registris ja
tokenikulu juhitakse kontekstipiiride, lühikese alglaadimise,
otsinguindeksi ja mudeliastmetega. Üks arendaja kasutas komplekti
neljas projektis; hetktõmmise ajal oli registri 1498 ülesandest
tehtud 1409 ehk arvutusena 94,1 protsenti. Kahe salvestatud
perioodi vahel langes põhisessioonide keskmine kontekst päringu
kohta umbes 380k tokenilt 185k tokenile ehk arvutusena
-51,3 protsenti.

**Fakt:** salvestatud otsingutes tagastas indeks 19 protsenti
vähem teksti kui agentide enda tekstiotsingu esimene samm
dokumentatsiooni peal ja 61 protsenti vähem koodi peal.
Eraldi ülevaatajaagent teatas 21 ülevaatusülesande esimestes
voorudes 331 kandidaatviga ja puuduvat testi enne väljalaset
ehk arvutusena 15,8 kandidaati ülesande kohta; pimekatses
leidsid üksikud ülevaatused rohkem kui üks ühine ülevaatus.
Kajastuse piir: paper ei nimeta nelja projekti ega kirjelda,
kuidas pimekatse rohkem leidmist skooris.

**Teooria:** pika agenttöö mälu ei pea elama kontekstiaknas.
Register hoiab otsused, üleandmismärge hoiab seisundi ja
tihendamine ootab märget. See jätkab pakki 357 Glass-Boxi
teise nurga alt: seal on tihendamise jälg, siin on tihendamise
värav. Register vajab harness'i kõrvale üleandmise välja: kas
märge on tihendamise tingimus, kas register on ainult lisatav
ja kes otsustab. Eesti keel nimetamata.

Allikad:
- https://arxiv.org/abs/2612.39690v1
- https://huggingface.co/papers/2612.39690
- https://aiweekly.co/alerts/sliwko-publishes-session-master-kit-for-long-lived-agent-loops

## Loendus ja uudiste kontroll

Katmata 3, uut baasmudelit 0/3, kaalud kinnitatud 0/3, kood
avatud 1/3, sõltumatu skoor 0/3, eesti keel 0/3. Kõik kolm on
agentmälu elutsükli kihid: kustutamise vorm ja seeme,
oskuse pension ilma-oskuseta võrdlusega, üleandmismärge
tihendamise tingimusena. Uudised: Grok 4.8 ikka ilmumata
24.12 kontrolli järgi, xAI lehed näitavad ikka Grok 4.7-t,
3,6T treeningu algus kinnituseta (Musk'i postitus, kaarti ega
API-d ei ole). Järjekorda 1163–1165.
