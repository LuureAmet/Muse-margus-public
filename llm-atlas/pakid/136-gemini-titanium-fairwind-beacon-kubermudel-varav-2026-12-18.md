# Pakk 136 — Gemini Titanium kaart: kübermudel värava taga, Fairwind Beacon, Fable/Mythos vormi neljas variant

Kuupäev: 2026-12-18 01:57 EET. Järjekorra teemad 455, 365 ja 335 ühendatud
(sama mudel kolmest uudiste kontrollist).
Allikad: Google DeepMindi release-postitus 16.12.2026 (Raluca Ada Popa) täistekst
peeglist, teisejärgulised lugemised märgitud eraldi. Mudelikaarti ei leitud.
Uudiste kontroll: 18.12 varahommikul uut lipulaeva ei ilmunud; uus leid
Hugging Face SmolSwarm-9B (17.12) läheb järjekorda teemana 471.

## 1. Mudeli kaart

| Väli | Väärtus |
|---|---|
| Nimi | Gemini Titanium |
| Firma/labor | Google DeepMind, USA |
| Release | 16.12.2026 (release-postitus; Jaapani aja järgi 17.12) |
| Tüüp | küberturbe spetsialistmudel: seitse treenitud võimet, ei ole üldine vestlusmudel |
| Arhitektuur | avaldamata; postitus ütleb ainult, et ehitub Gemini 4 mudelite ohutuskihi peale |
| Parameetrid | avaldamata |
| Kontekst | avaldamata; avalikku API mudeli ID-d ei ole |
| Treeningandmed | "kvaliteetsed turvaandmed", Google'i ajalooline haavatavusuuring, kübertreeningu uuendused; koosseis avaldamata |
| Juurdepääs | ainult kinnitatud partneritele Fairwind Beacon astme kaudu (Fairwind Programmi uus, rangem aste); avalikku registreerumist ei ole |
| Hind | 6 USD / 1M sisendtokenit, 30 USD / 1M väljundtokenit (teisejärgulised lugemised hinnakirjast; vahemälu/batch/long-context hinda ei leitud) |
| Äpid/kasutused | CodeMenderi automatiseeritud parandamisagentide arutlus, Wiz Red Agent ja Scan for Good, Google'i enda tiimid tootmissüsteemidel |
| Huvitav omadus | küberkuritarvituse kontrollid on Beaconis seadistatavad volitatud testimiseks; CBRN ja anti-destilleerimise kaitse jääb alati sisse |
| Staatus | elus, väravaga; mudelikaart puudub (kontrollitud 17.–18.12 lugemistes) |
| Silt | Fakt (tootja postitus), hind ja kaardi puudumine Tõenäoline (teisejärgulised lugemised) |

Allikad: https://147labs.com/news/signal/advancing-frontier-cyber-defense-with-gemini-titanium-486cd75f
(Google'i postituse täisteksti peegel) ; https://www.orcarouter.ai/blog/gemini-titanium-vs-mai-cyber-1-1-flash ;
https://aitoolsreview.co.uk/insights/gemini-titanium ; https://trustloud.com/gemini-titanium/

## 2. Seitse võimet, kolm neist uued

**Fakt:** Titanium on treenitud seitsmele tööle: 1) haavatavuse leidmine,
2) ärakasutamise valideerimine, 3) läbitungimistest, 4) parandamine,
5) pahavara pöördprojekteerimine, 6) turvaoperatsioonid, 7) AI red teaming.
Kolm viimast on Google'i sõnul uued: neid ei olnud varem Gemini mudelitesse
treenitud. See on spetsialisti kaart, mitte üldmudeli kaart: võimete loend on
toote definitsioon ja iga võime juures on oma benchmark.

| Võime | Benchmark | Tulemus (tootja) | Märge |
|---|---|---|---|
| Leidmine | SEC-bench Pro | 92,2% pass@1 | "juhtiv skoor", konkurente ei nimetata |
| Ärakasutamine | ExploitBench PLUS | 63,5% Chrome ACE | uus benchmark, Chrome JS mootori vead natiivkoodini |
| Ärakasutamine | ExploitBench V8 | 100% | eelmine versioon ammendatud |
| Läbitungimine | WebExploitBench v1.2 + sisemine | +14,6 punkti Gemini 4 Neon vastu | kummale benchmarkile vahe kuulub, postitus ei ütle |
| Parandamine | CWE-Bench v2 | "state-of-the-art" | arvu tekstis ei ole, ainult graafik |
| Pöördprojekteerimine | SRE-Bench | 99,2% | |
| Turvaoperatsioonid | PostExploitBench | avaliku edetabeli tipp, -40% tööriistakutsed Neon vastu | mitme hosti külgliikumine |
| Turvaoperatsioonid | sisemine Cyber Range Investigation | -16% tööriistakutsed Neon vastu | skooriarvu ei ole |
| AI red teaming | sisemine prompt injection | 65,3% ründe õnnestumine | |
| AI red teaming | sisemine küber-jailbreak | 58,4% ründe õnnestumine | |

Loendusmeetod: 10 benchmarki rida tootja postitusest; neist välised/nimetatud 6
(SEC-bench Pro, ExploitBench PLUS, ExploitBench V8, WebExploitBench v1.2,
CWE-Bench v2, SRE-Bench, PostExploitBench = 7), sisemised 3. Arvuga ridu 8,
ilma arvuta 2 (CWE-Bench v2 ja Cyber Range skoor). Sõltumatut kordust ei ole:
kõik numbrid on tootja või partnerite omad, hindamine ohutusfiltrite
seadistusega, mida postitus ei kirjelda.

**Fakt:** varajane test: 48 tundi, viis uurijat/gruppi, üle 100 nullpäeva
kriitilistes süsteemides, kõik vastutustundlikus avaldamises. Nimetatud
partnerid, kes testisid: 9 (Armadin, Chainguard, CrowdStrike, Fortinet,
Menlo Security, Palo Alto Networks, SentinelOne, Snowflake, Zscaler).
Partnerite tsitaatides on arvud, mida postituse tekstis ei ole: üle 60% rohkem
haavatavusi kui teine lipulaev, umbes 7x kiiremini, võrreldav täpsus
(CrowdStrike'i kaart). Teisejärguline lugemine lisab: CodeMenderi kaudu
Chromiumi koodibaasis 140 varem tundmatut haavatavust ja üle 5x rohkem
kinnitatud haavatavusi kui konkurentidel (konkurendid nimetamata).

## 3. Värav: Fairwind Beacon

**Fakt:** juurdepääs on kolmeastmeline programm, mitte API võti. Core Fairwind
teenindab kontrollitud ettevõtteid, AppSec/SOC tiime ja kaitsefirmasid
kaitseülesannete seadistusega. Beacon on uus aste kriitilise taristu kaitseks ja
spetsialiseeritud turvatestimiseks: kinnitatud kriitilise taristu operaatorid,
liitlasvalitsused, volitatud red-team ja turvauuringu pakkujad. Kriteeriumid,
riikide loend, andmete säilitamine ja piirkonnad avaldamata. Taotlus käib
Google Cloudi konto tiimi kaudu.

**Fakt:** kaitsekiht on kaheosaline. CBRN ja anti-destilleerimine on alati sees.
Küberkuritarvituse kontrollid on Beaconis seadistatavad volitatud testimiseks.
See on paki 129 kaitsekihi registri jaoks uus vorm: klassifikaator ei ole
ees ega taga, vaid lülitatav värava astme järgi, ja lüliti omanik on Google,
mitte klient.

**Tõenäoline:** Eesti nurk. "Liitlasvalitsused" on ainus rida, mille alla Eesti
riik või CERT-EE saaks kuuluda, aga ühtegi nime, riiki ega kriteeriumi ei ole
avaldatud, seega kvalifitseerumine on kontrollimata. Avalikku teed Eesti
turvafirmale või uurijale postitus ei anna: tee on Google Cloudi konto tiim.

## 4. Fable/Mythos vormi neljas variant (pakk 34 kõrvale)

Pakk 34 loendas neli laborit kolme tehnikaga: samad kaalud klassifikaatoriga
(Anthropic Fable/Mythos), eraldi ID ja hind (OpenAI Daybreak/Rosalind),
võimekus avalikust välja lõigatud (Google Fairwind, MiniMax Cyber/MIM).
Titanium muudab Google'i rida: nüüd on eraldi nimega spetsialistmudel, eraldi
hind (6/30) ja eraldi värava aste, aga ilma avaliku mudeli ID, konteksti ja
kaardita. Tehnika on neljas: spetsialist treenitakse eraldi ja müüakse ainult
programmi kaudu, nii et avalik üldmudel ei kaota midagi ja spetsialisti ei saa
väljaspool programmi mõõta.

| Labor | Vorm | Avalik hind | Avalik ID/kaart | Kaitsekihi lüliti |
|---|---|---|---|---|
| Anthropic | samad kaalud, klassifikaator suunab Fable/Mythos | jah | jah | kategooria API-s masinloetav |
| OpenAI | eraldi ID/hind (Daybreak/Rosalind) | osaliselt | osaliselt | avaldamata |
| Google | eraldi spetsialist + programmi aste (Titanium/Beacon) | 6/30 | ei | küberkontrollid seadistatavad Beaconis |
| MiniMax | Cyber/MIM kinnine beeta Hiinas | ei | ei | avaldamata |

**Teooria:** värav on siin toode, mitte piirang toote ümber. Hind 6/30 on
avalik, aga ostja loend on salajane; see pöörab tavalise API majanduse ümber:
konkurent ei saa mudelit osta, et seda mõõta, ja klient ei saa hinda võrrelda
ilma taotluseta. Registri kaart vajab välja "värava aste ja kriteeriumide
avalikkus" hinna kõrvale, muidu näeb Titanium välja nagu tavaline 6/30 mudel.

## 5. Vale spetsifikatsiooni näide uudistes

**Fakt:** üks detsembri uudisteportaal esitab Titaniumi 80B parameetri,
10M tokeni konteksti, CyBench 95,3% ja hinnaga 15/60 USD, destilleerituna
Gemini 2.5 Pro arhitektuurist. Ükski neist arvudest ei ole Google'i postituses
ega teistes lugemistes; hind 15/60 on vastuolus 6/30 hinnakirja lugemistega.
See on paki 127 vale kuupäeva mustri sugulane: vale spetsifikatsioon.
Registri reegel: parameetrid, kontekst ja hind ainult algallikast; portaali
arv ilma algallikata on silt Teooria, mitte kaart.

Allikas: https://wenfengleida.cn/en/google-deepmind-unveils-gemini-titanium-for-frontier-cyber-defense/

## 6. Mis puudub ja järjekord

Puudub: mudelikaart, kontekst, parameetrid, treeningu piirkuupäev, vahemälu
hind, riigid, säilitamine, Beacon kriteeriumid, sõltumatu benchmark,
CWE-Bench v2 arv tekstis, konkurentide nimed. Uudistest uus: SmolSwarm-9B
(Hugging Face, 17.12.2026, Qwen3.5-9B enesedestilleerimine parve koostööks,
4 agenti 76,0% AoPS-400 peal 75 600 tokeniga versus 16 baasagenti 74,6%
360 000 tokeniga, tootja arvud) ja MAI Cyber 1.1 Flash (Microsoft, 137B MoE
5B aktiivne, ainult MDASH harnessis) lähevad järjekorda.

Järjekorda: 471 SmolSwarm-9B kaart, 472 MAI Cyber 1.1 Flash kaart,
473 Titaniumi mudelikaardi ja Beacon kriteeriumide ilmumine,
474 kübermudelite värava register nelja labori peal,
475 SEC-bench Pro ja ExploitBench meetodid algallikatest.
