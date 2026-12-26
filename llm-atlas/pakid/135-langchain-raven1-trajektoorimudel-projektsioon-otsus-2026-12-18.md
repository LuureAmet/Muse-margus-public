# Pakk 135 — LangChain raven-1: trajektoorimudel, projektsioon + otsus, 450x väite audit

Kuupäev: 2026-12-18 01:12 EET. Järjekorra teema 454 (17.12.2026 uudised, pakist 132).
Allikad algallikatest: LangChaini release-postitus ja tehniline postitus, mõlemad
16.12.2026. Dokumentatsiooni piirid teisejärgulistest lugemistest, märgitud eraldi.
Uudiste kontroll: 17.12 release'id (Mistral 5 NemoChonk pakis 128, Hydra 1 Flash
pakis 122, Nibbling pakis 134, Sabi-Noema-1.5 pakis 109) juba kaardistatud;
18.12 varahommikul uut kaardiväärilist mudelit ei ilmunud.

## 1. Mudeli kaart

| Väli | Väärtus |
|---|---|
| Nimi | raven-1 |
| Firma/labor | LangChain, USA |
| Release | 16.12.2026 (release-postitus 16:49 UTC, tehniline postitus 16:50 UTC) |
| Tüüp | trajektoorimudel (uus klassi nimi tootjalt): agentide sessioonilogide hindaja, ei genereeri teksti |
| Arhitektuur | kaks astet: 70M projektsioonimudel + otsustusmudel Qwen3.6-35B-A3B baasil, 8/40 kihti eemaldatud |
| Parameetrid | projektsioon 70M; otsus baas 35B kokku / umbes 3B aktiivne, kihtide eemalduse järel täpne arv avaldamata |
| Kontekst | trajektoor kuni 5M tokenit (süsteemi piir, mitte ühe mudeli kontekst) |
| Sisend/väljund | trajektoor (LangSmith, OpenAI Chat/Responses, Anthropic, ATIF) + küsimused; välja struktureeritud vastused + tõendilõigud (evidence spans) JSONPath viidetega |
| Juurdepääs | kinnine API: LangSmith Online Evaluators (tasuta kuni 31.12.2026) ja OpenRouter `langchain/raven-1` System One API kaudu; kaalude release'i ei ole |
| Litsents | kaaludel puudub (ei avaldata); baas Qwen3.6-35B-A3B on avatud kaaludega |
| Hind | 0,00075 USD päringu kohta + 0,0025 USD 1M sisendtokeni kohta, üle 200k tokeni osa 20% määraga (0,0005 USD/1M) |
| Äpid/kasutused | LangSmith online hindamine tootmisliikluse peal; iga trajektoor, mitu küsimust ühe läbimisega |
| Huvitav omadus | odav filter loeb kogu logi, kallis otsus loeb ainult valitud tükke; tõend viitab alglogi kohale |
| Staatus | elus, beeta (dokumentatsiooni lugemiste järgi) |
| Silt | Fakt (tootja postitused), piirid Tõenäoline (dokumentatsiooni teisejärgulised lugemised) |

Allikad: https://www.langchain.com/blog/raven-1-evaluating-agent-trajectories ;
https://www.langchain.com/blog/how-we-built-raven-1-million-token-trajectories

## 2. Uus klass: otsustusmudel, mille sisend on logi

**Fakt:** LangChain nimetab raven-1 uueks klassiks "Trajectory Models". See on
otsustusmudelite klassi (pakk 36) spetsialiseerumine: sisend ei ole dokument ega
küsimus, vaid agendi sessiooni kronoloogiline logi — inimese, mudeli ja
tööriistade sõnumid koos alamagentidega. Väljund ei ole tekst, vaid vastused
tüübitud küsimustele ("kas kasutaja oli frustreeritud", "kas agent jäi tsüklisse",
"kas agent taastus tööriista veast") koos tõendilõikudega.

**Fakt:** Probleemi skaala tootja enda valimilt: 700 trajektoori seitsmelt sisemiselt
agendilt, 22/700 ehk 3,1% üle 1M tokeni, pikim 6,6M tokenit. Süsteemi piir on
5M tokenit — tootja enda valimi pikim trajektoor ületab piiri. Mis üle piiri
juhtub (kärpimine, viga, osaline lugemine), postitused ei ütle.

**Teooria:** Klass on reaalne, nimi on turundus. Tehniliselt on raven-1
otsustusmudel + eelnev asjakohasuse filter, sama muster nagu otsingu
reranker (pakk 87) ja kaitsekihi klassifikaator (pakk 129): odav mudel
sorteerib, kallis otsustab. Uus on sisendi liik ja tõendi viide alglogisse,
mitte arhitektuuri liik.

## 3. Kaks astet: projektsioon ja otsus

**Fakt:** Projektsioonimudel on 70M parameetriga, loeb kogu trajektoori
128-tokeniste tükkidena ja hindab iga tüki asjakohasust küsimuste vastu.
Valitud tükid pannakse algjärjekorras kokku otsustusmudeli konteksti
täitmiseni. Näide postitusest: 23 300 tokenit kahaneb 1400 peale, atlase
arvutusena 16,6x ehk 94% vähem; failisisud ja muutmise argumendid visatakse
enamasti välja, kasutaja sõnumid ja tööriistakutsed jäävad.

**Fakt:** Kaks alternatiivi mõõdeti ja jäeti kõrvale: deterministlik
eelprotsess (alguse/lõpu väljavõtted, iteratiivne laiendamine) ja
programmikirjutamine (0,8B Qwen fine-tune kirjutab JSON-eraldusprogrammi).
Teine võitis esimest, aga mõlemad otsustasid asjakohasuse ilma trajektoori
ennast vaatamata. Projektsioonimudel vaatab.

**Fakt:** Otsustusmudel on Qwen3.6-35B-A3B MoE, 8 kihti 40-st eemaldatud
(atlase arvutus: 20% kihtidest). Trajektoori tokenitel aktiveeritakse
4 marsruuditud eksperti, küsimuste tokenitel 8 — sama mudel kulutab
logi lugemisele poole vähem kui küsimusele vastamisele. Trajektoori
KV-vahemälu jagatakse kõigi küsimuste vahel, logi loetakse üks kord.
Mõlemad mudelid optimeeritud ühele GPU-le; serveerimine Modalil,
CPU/GPU mälu snapshot'idega käivituse kiirendamiseks.

**Fakt:** Treeningandmed otsustusmudelile: 385 200 küsimuse/vastuse paari.
83% NVIDIA avalikest Open-SWE-Traces ja Nemotron-SFT-Agentic-v4
trajektooridest (atlase arvutus: umbes 319 700 paari), 13% sünteetilisi
küsimusi dokumentide kohta (umbes 50 100), 4% avalikke klassifitseerimise
andmestikke (umbes 15 400). Kliendilogisid treeningus ei kasutatud,
tootja väitel. Õpetaja nimi, kes vastused genereeris, on avaldamata —
postitus ütleb ainult "destilleerisime suurema avatud reasoning-mudeli".

**Teooria:** Andmesegu on ausam kui enamikul: allikad nimetatud, osakaalud
antud. Auk on õpetaja ja projektsioonimudeli treening: kuidas 70M filter
õppis asjakohasust, milliste siltidega, postitus ei kirjelda. Filtri viga
on süsteemi vaikne viga — kui tükk välja jäetakse, otsustusmudel seda ei
näe ja tõend seda ei näita.

## 4. 450x väite audit

| Mudel | Skoor | Kulu 1000 trajektoori kohta |
|---|---:|---:|
| raven-1 | 77,3 | 1,14 USD (modelleeritud, launch-hinnaga) |
| Claude Opus 5.5 kohtunikuna | 85,3 | 497 USD (nimekirjahind, teatatud tokenid) |
| Jev 1.14 standard | 72,4 (4,9 punkti madalam) | peaaegu sama kui raven-1 |
| Jev 1.14 pikk kontekst | kõrgem kui raven-1 | kõrgem |
| Liquid d1.3-ultra | 78,3 (1,0 punkti kõrgem) | kõrgem; üle 1M tokeni raven-1 võidab mõlemas |

**Fakt:** Benchmark on tootja sisemine: 23 767 küsimuse/vastuse paari,
kuue sisemise agendi trajektoorid, 27 küsimusetüüpi, mediaanpikkus
72k tokenit, 5. protsentiil 16k, 95. protsentiil 1,6M. Skoor on
küsimuste makro-keskmine (jah/ei balanced accuracy, valikvastus macro-F1).
Teistele mudelitele anti deterministlik projektsioon, et nad kontekstist
üle ei jookseks — realistlik, aga raven-1 enda filter on tugevam kui
konkurentidele antud filter. Võrdlus mõõdab süsteemi, mitte mudelit.

**Fakt (atlase arvutus):** 497 / 1,14 = 436, mitte 450. Pealkirja "450x"
on ümardus ülespoole umbes 3%. 77,3 / 85,3 = 90,6%, "90% täpsusest"
peab paika. Vahe on 8,0 punkti — kohtunikuna on Opus endiselt selgelt
parem, raven-1 on filter, mitte asendus.

**Fakt (atlase arvutus hinnavalemist):** mediaantrajektoor 72k tokenit
maksab 0,00075 + 0,072 x 0,0025 = 0,00093 USD. 1M tokenit maksab
0,00165 USD, 5M tokenit 0,00365 USD. Modelleeritud keskmine
1,14 USD/1000 on mediaanist kõrgem, sest pikk saba (95. protsentiil
1,6M) tõstab keskmist. Küsimuste arv päringu kohta hinda ei muuda —
trajektoor loetakse üks kord, seega küsimuste kokkupanek on tasuta
ja hinna mudel surub kasutaja ühe päringu peale mitut küsimust panema.

**Fakt:** Tõendite kvaliteet mõõdeti: 74,8% tagastatud tõendilõikudest
kattus viitetõendiga. Atlase arvutus: iga neljas tõend on vale või
mittekattuv. Tõend on seega vihje inimesele, mitte tõestus.

**Teooria:** Kulu valem on ehitatud serveerimismajandusest tagurpidi:
GPU 4 USD/tund, 400 TFLOP/s, siht 0,04 USD 1M sisendtokeni kohta,
50% hõivatusel umbes 72 TFLOP 10 000-tokenise sisendi kohta ja
aktiivsete parameetrite lagi 3,6B. Qwen3.6-35B-A3B kihtide eemalduse
järel umbes 46 TFLOP mahub eelarvesse. See on pakis 134 nähtud
tokenisäästu teine pool: hind ei tule mudeli väiksusest üksi, vaid
sellest, et kallis osa loeb 16,6x vähem tokeneid.

## 5. Juurdepääs, piirid, avatus

**Fakt:** Kaalude release'i ei ole; HF otsing 18.12.2026 LangChaini
raven-1 kaalude kohta tulemust ei andnud (samanimelised võõrad repod
on teised mudelid). Avatud on baas (Qwen3.6-35B-A3B) ja meetodi
kirjeldus, kinni on mõlemad treenitud mudelid ja treeningpaarid.
Avatuse nelja välja registris (teema 466): retsept osaliselt,
andmed allikate tasemel, kaalud kinni, litsents puudub.

**Tõenäoline (dokumentatsiooni teisejärgulised lugemised 17.12.2026):**
LangSmithi sisseehitatud hindaja vajab Plus või Enterprise plaani,
org admin peab raven-1 sisse lülitama, funktsioon on beeta, töötab
ainult LangSmith Cloudis (mitte self-hosted), töötlemine ainult
USA-s, ZDR. Kuni 10 küsimust hindaja kohta, valikvastus kuni
16 varianti, skoor kuni 10 astet. Online hindaja hindab ainult
viimase 7 päeva vaikseid threade, kuni 500 threadi käivituse kohta,
ajalugu tagantjärele ei hinnata. Tasuta periood lõpeb 31.12.2026,
LangSmithi hind pärast seda dokumentides avaldamata.

**Fakt:** Tootja ütleb: treenitud ilma kliendilogideta, ZDR,
serveerimine ainult USA-s. Eesti ja EL kasutaja jaoks on see
andmete asukoha küsimus enne täpsuse küsimust: tootmislogid
sisaldavad kasutajate sõnumeid ja tööriistade tulemusi.

## 6. Eesti nurk

**Fakt:** Keelte nimekirja ei ole avaldatud. Treeningtrajektoorid on
NVIDIA avalikud agendiandmed, küsimused inglise keeles; eesti keele
katset ei ole. Eesti trajektoor (eesti kasutaja sõnumid, eesti
tööriistade väljund) on mõõtmata nii projektsiooni kui otsuse astmes.

**Teooria:** Projektsioon on eesti keelele riskantsem aste kui otsus.
70M filter otsustab 128-tokeniste tükkide kaupa, kas tükk on küsimusele
asjakohane; eesti käändevormid ja liitsõnad teevad sõna kattuvuse
nõrgemaks signaaliks kui inglise keeles (sama mehhanism pakis 86
otsingu lemma-kasuga +10%). Kui filter eesti tüki välja jätab, otsus
seda ei paranda. Mõõtmine järjekorda teemana 467: sama trajektoor
eesti ja inglise keeles, projektsiooni kattuvus ja lõppskoor eraldi.

## 7. Miks oluline

**Teooria:** Trajektoor on uus andmeliik, millel on oma mudelklass,
nagu otsustusmudelid septembris (pakk 36) ja kaitsekiht (pakk 129).
Mustri tuum kordub: iga uus sisendiliik saab odava spetsialisti,
mis loeb kogu sisendi ja annab struktureeritud vastuse koos tõendiga,
ning kallis üldmudel jääb erandite kohtunikuks. Hind langeb mitte
sellepärast, et mudel oleks targem, vaid sellepärast, et kallis osa
ei loe enam kõike. Sama loogika töötab pikkade dokumentide,
koodibaaside ja kõnelogide peal; järgmine samm on klassi teised
müüjad ja sõltumatu benchmark, mida praegu ei ole — ainus mõõdupuu
on müüja enda 23 767 paari.

## Järjekorda lisatud

467. raven-1 eesti trajektoori katse protokoll: sama logi et/en, projektsiooni
kattuvus ja otsuse skoor eraldi, tõendite kattuvus eesti keeles (pakist 135).
468. Trajektoorimudelite klassi register: raven-1, Jev pikk kontekst, d1.3-ultra
ja agent-as-judge ühes tabelis hinna ja sisendipiiriga; sõltumatu benchmarki
ilmumine (pakist 135).
469. Projektsioonifiltri vaikne viga: asjakohasuse filtri recall mõõtmine
trajektoori- ja otsingusüsteemides, väljajäetud tõendi hind (pakist 135).
470. raven-1 hind pärast 31.12.2026: LangSmithi hind, OpenRouteri hinna
püsivus, kaalude või self-hosted variandi ilmumine (pakist 135).
