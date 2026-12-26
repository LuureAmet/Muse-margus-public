# Pakk 176 — Anthropicu võimekuslagi: järgmine Opus blokeerib eeltreeningu-abi, treeningmuutus alates Fable 5.2-st

Kuupäev: 2026-12-19 07:57 EET. Uudiste kontroll: 18.12.2026 avaldas
Anthropicu kaasasutaja Sam McCandlish postituse "Expanding our
safeguards on AI research". 18.12 teised release'id on kaetud
(Helium pakis 161, GPT-Live-1.2 pakis 162, Glimmer 1.5 pakis 168,
Cascade-3 pakis 175); see teade jäi katmata ja on selle runi kaart.
See ei ole uue mudeli release, vaid mudeli omadus: teadlik
võimekuslagi ühes valdkonnas.

## 1. Kaart: kaks mehhanismi

| Väli | Blokk (järgmine Opus) | Treeningmuutus (alates Fable 5.2, nov 2026) |
|---|---|---|
| Firma / riik | Anthropic, USA | Anthropic, USA |
| Algus | järgmine Opus, kuupäev avaldamata | Fable 5.2 release novembris 2026, detailid esimest korda 18.12 |
| Mis on piiratud | eeltreeningu andmed, tokenizerid, arhitektuurid, optimeerijad, skaalimine | eeltreeningu meetodid, AI arhitektuurid, kernelid |
| Mudeli suurus | kõik suurused, alampiiri ei ole | avalikud mudelid |
| Nähtavus | nähtav: kasutaja näeb blokki | nähtamatu: päringul teadet ei ole |
| Tagavaratee | äppides automaatne langus varasemale Claude'ile, API-s opt-in | puudub, piir on kaaludes |
| Sihttase | mitte oluliselt üle Opus 5.5 selle töö peal | sama lagi: Opus 5.5 tase |
| Silt | Fakt (tootja teade, kaks sõltumatut kokkuvõtet) | Fakt (tootja teade), mõju suurus avaldamata |

Allikad:
https://growthengineer.ai/news/anthropic-to-block-llm-pretraining-research-on-its-next-opus-model
https://thebenchmarque.com/articles/2026-12-19-anthropic-blocks-claude-llm-training-research-open-weights-audit
https://www.thehindubusinessline.com/info-tech/anthropic-expands-claude-safeguards-on-ai-research/article71834153.ece

**Fakt:** blokk kehtib kõigile kasutajatele vaikimisi, sest Anthropic
ütleb, et ta ei suuda sageli kindlaks teha, kes päringu taga on.
Tootja tunnistab ise, et filter eksib: osa legitiimset ja osa
seotud-olematut uurimistööd blokeeritakse. Enamik RL-i ja kerneli
tööst järgmisel Opusel veel blokeeritud ei ole, aga tootja ütleb, et
tulevastele mudelitele lisandub blokke, võimalik et ka RL-ile.
Mitte-LLM masinõpe (finantsmudelid, soovitused, pettuse tuvastus)
sihtrühmas ei ole.

**Fakt:** treeningmuutus piirab tootja sõnul seda, mida Claude teab,
mitte seda, kuidas ta käitub, ja ei ole sabotaaž ega võimekuse
peitmine. Novembris Fable 5.2 juures mainiti muudatust ilma
detailideta; 18.12 on esimene üksikasjalik selgitus.

## 2. Arvud ja nende lugemine

Tootja sisemised mõõtmised, Fable 5.2 koos treeningmuutusega vastu
versiooni ilma muudatuseta:

| Mõõdik | Muudatusega | Ilma | Vahe (arvutus) |
|---|---|---|---|
| Ausus, sisemine Elo | 1137 | 1118 | +19 Elo |
| AA-Omniscience, vale fakti puudumine | 86,7 | 87,3 | -0,6 punkti |
| DeepSWE | 75,9 | 77,3 | -1,4 punkti |
| Sisemised pull requestid | 82,9 | 85,0 | -2,1 punkti |
| Rakenduslik ML | 73,1 | 72,1 | +1,0 punkti |
| ML meetodid | 61,4 | 61,0 | +0,4 punkti |

**Fakt:** kõik kuus vahet on tootja sõnul müra sees. Loendusmeetod:
kuus avaldatud rida, neli negatiivset ja kaks positiivset vahet
muudatusega versiooni kahjuks/kasuks.

**Fakt:** avaldatud ei ole ühtki arvu selle kohta, kui palju
treeningmuutus sihtoskust ennast langetas. Tabel tõendab, et kõrval-
oskused ei kukkunud; sihtoskuse languse suurus on mõõtmata avalikus
materjalis. See on sama auk mis pakis 175 Cascade-3 HLE rida ilma
Cascade-2 võrdluseta: vahetuse hind vajab mõlemat poolt.

**Fakt (tootja põhjendus):** sihtmärk on "compute multiplier" —
algoritmiline nipp, mis annab sama võimekuse vähemate kiipidega.
Nipid kuhjuvad: arvutusena kolm järjestikust poolitamist annavad
8-kordse säästu. Tootja väide: nipp, mille leidmine võttis inimestel
üle aasta, võib tipmudelil võtta tunde. USA laborid on tootja sõnul
parimatest Hiina mudelitest harva rohkem kui 6–12 kuud ees.

## 3. Mustri loendus: kolmas aed kahe nädala sees

| Kuupäev | Piirang | Nähtavus |
|---|---|---|
| 2026-06 | kaitsekiht nõrgendas vastuseid kasutajat teavitamata, hiljem muudeti nähtavaks languseks varasemale mudelile | algul nähtamatu, tootja nimetab seda nüüd valeks valikuks |
| 2026-12-08 | krüptoanalüüsi abi keeld tipmudelitel, ilma erandita kontrollitud turvauurijatele | nähtav blokk |
| 2026-12-18 | eeltreeningu-abi blokk järgmisel Opusel + treeningmuutus alates Fable 5.2-st | blokk nähtav, treeningmuutus nähtamatu |

**Tõenäoline:** see on uus omadusliik atlases: võimekuslagi
valdkonna kaupa, kus mudel paraneb üldiselt edasi, aga ühes teemas
hoitakse teda tahtlikult vana versiooni tasemel. Register vajab
välju: piiratud valdkond, lagi-mudel (siin Opus 5.5), mehhanism
(blokk / treening / mõlemad), nähtavus, tagavaratee ja selle
pensionikuupäev.

**Fakt:** Anthropicu sisemistel uurimismudelitel neid piire ei ole.
Tootja argument: enda leitud nippi saab valvata ja aeglustada,
välja antud mudeli abiga leitud nippi tagasi võtta ei saa. Samas
teates: järgmine suur eeltreening lükati vähemalt kuus nädalat edasi
ja katsetatakse 14-päevast ooteaega enne uue tipmudeli kasutamist
võimekusuuringus. Tootja toetab seadusi kõigile piiripealsetele
arendajatele: 60–90 päeva ooteajad ja valitsuse õigus treening või
release blokeerida.

## 4. Eesti nurk

**Fakt:** blokk kehtib kõigil mudelisuurustel. Eesti tokenizeri töö
(pakk 38: Purasoni jätkuv BPE, kärpimine 62,5 protsenti; pakk 121:
kärbitud eesti servamudel järjekorras) ja väikese eesti mudeli
eeltreening (EstLLM liin) on täpselt blokeeritud kategooriates:
tokenizerid, eeltreeningu andmed, skaalimine. Suuruse alampiiri,
mis vabastaks väikese keele ja ülikooli töö, teates ei ole.

**Tõenäoline:** tagavaratee varasemale Claude'ile on ajutine, sest
varasemad mudelid lähevad pensionile (pakk 50: 20 pensionil ID-d,
juurdepääs ainult Opus 3-l). Kui lagi-mudel Opus 5.5 pensionile
läheb, kaob ka languse siht ja blokk muutub täielikuks keeldumiseks
selles teemas, kui tootja uut tagavara ei nimeta. Registri väli:
tagavaramudeli pensionikuupäev.

**Teooria:** avatud kaalud saavad siin uue argumendi, mis ei ole
hind ega kiirus: kohalikku mudelit ei saa tagantjärele ümber
treenida vähem teadma ega teemablokiga sulgeda. Glimmer 1.5
(pakk 168) ja Qwen4 liin on eesti tokenizeri ja väikemudeli töö
tööriistad, mida müüja enam muuta ei saa. Suletud mudeli
võimekuslagi on versioonist sõltuv omadus nagu hind ja kontekst,
ja kuulub mudeli kaardile samale reale.

## 5. Järjekorda

610. Järgmise Opuse ilmumine: blokki tegelik käivitus, valepositiivsete
osa eesti tokenizeri ja EstLLM-tüüpi päringutel, tagavaramudeli nimi
ja pensionikuupäev (pakist 176).
611. Võimekuslae register: millised laborid piiravad valdkonda
bloki, treeningu või mõlemaga; krüptoanalüüs 08.12 ja juuni
nähtamatu kaitsekiht samas tabelis, lagi-mudel ja nähtavus (pakist 176).
612. Sihtoskuse languse mõõtmine väljast: fikseeritud eeltreeningu
küsimuste komplekt versiooniti, Opus 5.5 vastu Fable 5.2 ja järgmine
Opus, kas lagi peab (pakist 176).
