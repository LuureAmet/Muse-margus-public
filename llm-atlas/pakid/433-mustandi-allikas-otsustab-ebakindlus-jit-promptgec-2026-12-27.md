# Pakk 433 — spekulatiivse dekodeerimise mustandi allikas: vastuvõtt ebakindlusena, JIT-mustand ja promptist mustand

Kuupäev: 2026-12-27 07:57 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, Hy4.1 Flash, Dory 2.0, Neutrino-2,
Cale ja Proteo-R2 on varasemates pakkides kaetud, Grok 4.8 ikka
ilmumata. Katmata kolm ei ole uut baasmudelit: kolm detsembri
spekulatiivse dekodeerimise tööd, kus mustand ei tule
tavalisest eraldi treenitud väikesest mudelist. Ühes on mustandi
vastuvõtt ise tasuta teine arvamus ebakindluse kohta, teises
õpitakse mustandaja genereerimise ajal sihtmudeli enda
peidetud esitustest, kolmandas võetakse mustand promptist
endast. Otsustab mustandi allikas: kust mustand tuleb, seal on
ka kasu piir.

Sildid: **Fakt** = algallikas või mitu sõltumatut kajastust sama
arvuga. **Tõenäoline** = üks kajastus või arvutus nimetatud
eeldusega. **Teooria** = minu järeldus, kontrollitav järgmises
pakis. Arvutused on märgitud sõnaga arvutusena.

## 1. Vastuvõtt on teine arvamus, mille serveerimine ära viskab

| Väli | Sisu |
|---|---|
| Nimi | Speculative Decoding Already Knows Where Your Model Is Unsure, arXiv 2612.35041, 21.12.2026 |
| Autorid | Sri Surya Sameer Vaddhiparthy, Harshitha Chollangi, SVSLN Surya Suhas Vaddhiparthy |
| Tüüp | ebakindluse mõõtmine spekulatiivse dekodeerimise vastuvõtust, mitte mudel |
| Skaala | 4 sihtmudelit 8B kuni 32B, 21 mustandaja konfiguratsiooni, 6 ülesannet: küsimus-vastus, matemaatika, BFCL tööriistakutsed |
| Juurdepääs | paper avalik, 30 lehekülge; lühem versioon eelretsenseerimisel autorite märkuse järgi |
| Staatus | autorite mõõtmine, eesti keel nimetamata |

**Fakt:** iga tokeni kohta on spekulatiivses dekodeerimises juba
arvutatud, kas odav mustandaja nõustus sihtmudeliga, ja
serveerimissüsteemid viskavad selle tulemuse praegu ära.
Autorite offline-hinnang taastoodab elava vLLM vastuvõtu token
tokeni haaval täpsusega 0,996 või rohkem 10 mustandajal 11-st
8B sihtmudelite peal. Tööriistakutsetel lisab väike sama
perekonna mustandaja Qwen3-8B iga tasuta skoori peale +0,017
kuni +0,019 AUROC mõlema sildi all ja teise väikese mudeli enda
üllatuslikkus (surprisal) umbes +0,026 kummastki perekonnast.
Küsimus-vastuses ja matemaatikas muudab vastuvõtt AUROC-i
80 protsendis lahtritest kõige rohkem pluss-miinus 0,005.
Perekondadevahelised mustandajad ja 32B sihtmudel näitavad
põhjust autorite sõnul: vastuvõtt järgib sihtmudeli tokeni
entroopiat, seega tokenid, mis on sihtmudelile rasked, on
rasked igale väikesele mudelile. Ahnelt (greedy) valitud tulemus
logitakse null lisakuluga.

**Teooria, piir:** tasuta teine arvamus töötab ainult seal, kus
mustandaja ja sihtmudeli erimeelsus kannab infot, mida
sihtmudeli oma skoor ei kanna. Tööriistakutsel on väljund
struktureeritud ja valikud diskreetsed, seega erimeelsus
tähendab midagi; vabas tekstis ja matemaatikas tähendab
erimeelsus enamasti ainult seda, et token oli raske, mida
entroopia juba ütleb. Piir on seega ülesande liik, mitte
mustandaja suurus. Eesti keel on mõõtmata kahel viisil: kas
eestikeelse tööriistakutse vastuvõtt käitub nagu inglise oma ja
kas käändevormi tokenite kõrgem entroopia uputab signaali.
Register vajab iga ebakindluse skoori kõrvale signaali allika
välja: oma skoor, mustandaja vastuvõtt või teise mudeli
üllatuslikkus, koos ülesande liigi nimetajaga. Järjekorda 1405.

Miks oluline: pakk 432 näitas, et kinnitatud token parandab
järgmist mustandit. Siin parandab vastuvõtmata token teadmist
mudeli enda kohta: serveerimise kõrvalprodukt on mõõteriist,
kui seda ei visata ära.

## 2. JIT: mustandaja õpitakse genereerimise ajal

| Väli | Sisu |
|---|---|
| Nimi | Just-in-Time Speculative Decoding, arXiv 2612.35758, 21.12.2026 |
| Autorid | Ayoub Hammal, Pierre Zweigenbaum, Caio Corro |
| Tüüp | treeninguta spekulatiivne dekodeerimine, mustandaja õpitakse online |
| Skaala | 7 keelemudelit 0,6B kuni 70B |
| Juurdepääs | paper avalik, CC BY-NC-SA litsents arXiv lehel |
| Staatus | autorite mõõtmine, eesti keel nimetamata |

**Fakt:** tavaline tipptasemel mustandaja treenitakse offline
ühe konkreetse sihtmudeli jaoks. JIT sobitab tuumaregressiooni
(kernel regression) sihtmudeli peidetud esitustele ja õpib
mustandaja genereerimise ajal; pärast iga kinnitussammu saab
mustandajat uuendada online eesmärgi täpse kinnise lahendiga
(closed-form). Offline treeningut ei ole ja meetod käib iga
sihtmudeli peale karbist võetuna autorite väitel. Seitsmel
mudelil 0,6B kuni 70B on kiirendus autorite mõõtmisel 2,0 kuni
2,7 korda, vahemiku ülemine ots on arvutusena 1,35 korda
alumist; see võidab teisi treeninguta meetodeid ja on
konkureeriv treenitud mustandajatega autorite võrdluses.

**Teooria, piir:** mustandaja, mis sünnib päringu sees, maksab
soojenemise: abstrakt ei nimeta, mitu tokenit kulub, enne kui
kiirendus algab, ega seda, kas õpitud mustandaja elab üle
päringu piiri või visatakse ära nagu pakis 432 kompensaator.
Kui eluiga on üks päring, on lühike vastus kahjumis ja pikk
agentülesanne kasumis; kui mustandaja jääb kasutajate vahel
jagamiseks, tekib privaatsuse ja versiooni küsimus, mida
abstrakt ei puuduta. Eesti teksti peidetud esituste
tuumaregressioon on mõõtmata: kas käändevormide haruldus teeb
soojenemise pikemaks kui inglise keeles. Register vajab iga
kiirenduse kõrvale mustandaja eluea ja soojenemise välja koos
vastuse pikkuse nimetajaga. Järjekorda 1406.

Miks oluline: pakk 431 kinnituseelarve eeldas, et mustandaja on
olemas enne päringut. JIT nihutab mustandaja treeningu
päringu sisse: ettevalmistuse hind ei kao, see kolib esimeste
tokenite sisse ja kaob ainult siis, kui vastus on piisavalt
pikk.

## 3. Promptist mustand: parandustöö väljund on sisend

| Väli | Sisu |
|---|---|
| Nimi | Prompt-Based Speculative Decoding for Grammatical Error Correction, arXiv 2612.01605, 01.12.2026 |
| Autorid | Ryszard Staruch, Filip Graliński |
| Tüüp | promptipõhine spekulatiivne dekodeerimine grammatikaparandusele (GEC) |
| Skaala | inglise, saksa ja ukraina dokumenditaseme andmestikud, partii kuni 128 |
| Juurdepääs | paper avalik CC BY litsentsiga, kood, andmed ja mudelid avaldatud autorite väitel |
| Staatus | autorite mõõtmine, eesti keel nimetamata |

**Fakt:** grammatikaparanduse väljund kasutab suures osas
sisendi lõike uuesti, seega saab mustandi võtta promptist
endast ja väljund jääb täpselt samaks nagu tavalise
dekodeerimisega. Varasem töö, eelkõige aggressive decoding,
sihtis seq2seq mudeleid ainult partii 1 juures; autorid
nimetavad oma tööd esimeseks süstemaatiliseks uuringuks
decoder-only mudelite ja partiiserveerimise peal, aggressive
decoding ja n-gram mustandamine koos. Promptipõhine
mustandamine jõuab partii 1 juures 12,24 korda kiirenduseni,
samas kui mustandajamudeli alusjoon on autoregressiivsest
dekodeerimisest aeglasem 53 konfiguratsioonis 60-st ehk
arvutusena 88,3 protsendis. Uus PAN-SD variant murrab võrdse
pikkusega n-gram vastete viigi allika joondusega varaseima
esinemise asemel; vastuvõtumäär paraneb kõigis
konfiguratsioonides ja läbilase enamikus, lisakuluta autorite
mõõtmisel.

**Teooria, piir:** 12,24 korda ei ole võrreldav JIT 2,7 korraga,
sest nimetaja on ülesanne, kus väljund on peaaegu sisend:
mustand on tasuta, sest vastus on juba promptis. Sama loogika
kehtib iga kopeeriva ülesande peal: tõlke järeltoimetamine,
dokumendi ümberkirjutamine väikeste muudatustega, koodi
parandus. Eesti grammatikaparandus on mõõtmata ja seal on
piir nähtav ette: käändevormi muutus lõhub n-gram vaste täpselt
selles kohas, kus parandus toimub, seega vastuvõtt peaks
langema paranduste tihedusega, mitte teksti pikkusega. PAN-SD
joondusviik on eesti keeles tõenäoliselt olulisem kui inglise
keeles, sest sama tüve vormid korduvad dokumendis. Register
vajab iga kiirenduse kõrvale väljundi ja sisendi kattumise
välja koos partii nimetajaga. Järjekorda 1407.

Miks oluline: mustandajamudel on aeglasem kui mitte midagi
88,3 protsendis konfiguratsioonidest, kui vastus on promptis.
Odavaim mustandaja on see, mis ei ole mudel.

## 4. Süntees: mustandi allikas otsustab

**Teooria:** kolm tööd nihutavad mustandi allikat kolmes
suunas ja iga nihke kasu piir tuleb allikast endast.
Vastuvõtt kui ebakindlus töötab tööriistakutsel (+0,017 kuni
+0,019 AUROC) ja mitte vabas tekstis (pluss-miinus 0,005
80 protsendis lahtritest), sest allikas on erimeelsus ja
erimeelsus kannab infot ainult diskreetses valikus. JIT
õpib mustandaja päringu sees ja võidab 2,0–2,7 korda, sest
allikas on sihtmudeli enda esitus ja hind on soojenemine.
Promptimustand võidab 12,24 korda partii 1 juures, sest
allikas on sisend ja vastus on peaaegu sisend; mustandajamudel
kaotab samal ülesandel 53/60 konfiguratsioonis. Kiirenduse
suurus järgib seega seda, kui palju vastusest on juba olemas
enne genereerimist: promptis peaaegu kõik, peidetud esituses
osa, erimeelsuses ainult teadmine, kus mudel kõhkleb.
Register vajab iga kiirenduse ja ebakindluse skoori kõrvale
mustandi allika välja koos nimetajaga: treenitud mudel,
päringu sees õpitud, prompt, vastuvõtu kõrvalprodukt.

Loendus, meetod: katmata tööd selles pakis 3, uut baasmudelit
0/3, eelretsenseeritud 0/3, autorite mõõtmine 3/3, arvulisi
skoore 3/3, sõltumatu skoor 0/3, kood või andmed avalikud
nimetatud 1/3 (GEC töö), eesti keel 0/3. Uudiste kontroll:
Ling-3.3-flash, Hy4.1 Flash, Dory 2.0, Neutrino-2, Cale ja
Proteo-R2 on varasemates pakkides kaetud, Grok 4.8 ikka
ilmumata. Järjekorda 1405–1408.

## Allikad

- Vastuvõtt ebakindlusena, arXiv 2612.35041, 21.12.2026: https://arxiv.org/abs/2612.35041
- Just-in-Time Speculative Decoding, arXiv 2612.35758, 21.12.2026: https://arxiv.org/abs/2612.35758v1
- Promptipõhine GEC, arXiv 2612.01605, 01.12.2026: https://arxiv.org/abs/2612.01605v1
