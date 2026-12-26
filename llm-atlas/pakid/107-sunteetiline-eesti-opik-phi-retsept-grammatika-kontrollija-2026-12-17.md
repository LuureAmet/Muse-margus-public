# Pakk 107 — Sünteetiline eesti õpik: Phi retsept väikese eesti seemnega, grammatika kontrollija, õpetaja vea kinnistumine

Kuupäev: 2026-12-17 04:12 EET. Järjekorra teema 87 (pakist 29).
Sildid: **Fakt** / **Tõenäoline** / **Teooria** täpselt. Arvutused on märgitud arvutuseks.

## Lühidalt

**Fakt:** Phi retsept ei ole "mudel kirjutab suvalist teksti". See on kaks
poolt: (1) päris andmed filtreeritakse õpiku kvaliteedi järgi, (2) suur
õpetajamudel kirjutab uut õpiku stiilis teksti ja harjutusi etteantud
teemade peale. Phi-1 (Microsoft, juuni 2023, 1,3B) treenis umbes 6B tokenil
filtreeritud veebikoodil ja alla 1B tokenil GPT-3.5 kirjutatud sünteetilisel
õpikul, pluss umbes 180M tokenit sünteetilisi harjutusi; tulemus HumanEval
pass@1 50,6% tootja mõõtmisel, treening umbes 4 päeva 8 A100 peal.
Phi-1.5 laiendas sama üldteadmistele: 20 000 valitud teemat, umbes 20B
sünteetilist tokenit. Cosmopedia (Hugging Face, 2024) kopeeris retsepti
avatult: Mixtral-8x7B-Instruct kirjutas 25B tokenit, üle 30M faili,
Apache 2.0; v2 kasutas 34 000 BISAC teemat ja andis 28B tokenit.
EstLLM CPT kasutas Cosmopedia v2 ingliskeelset osa 6,9B tokenit juba
eesti segus — sünteetiline õpik on eesti mudeli treeningus sees, ainult
inglise keeles.

**Teooria:** Eesti keele puhul ei ole pudelikael seemne suurus, vaid
kontrollija. Inglise õpiku puhul kontrollib õpetaja ise ennast; eesti
keeles teeb õpetaja käändevormi vigu, mida teine samasugune mudel ei näe,
aga reeglipõhine morfoloogia (Vabamorf/EstNLTK) näeb. Eesti sünteetilise
õpiku õige kuju on seega: õpetaja kirjutab, grammatika kontrollija
filtreerib vormi, päris korpus jääb segusse alati alles, ja õpetaja vea
kinnistumist mõõdetakse istutatud vigadega, mitte ei loodeta, et seda ei ole.

## 1. Mida Phi retsept täpselt teeb

| Mudel | Firma | Riik | Aasta | Parameetrid | Sünteetiline osa | Juurdepääs |
|---|---|---|---|---|---|---|
| phi-1 | Microsoft Research | USA | 2023 | 1,3B | alla 1B tok õpikut + 180M harjutusi, GPT-3.5 | paber, kaalud piiratud |
| phi-1.5 | Microsoft | USA | 2023 | 1,3B | umbes 20B tok, 20k teemat | avatud kaalud |
| phi-2 | Microsoft | USA | 2023 | 2,7B | õpiku retsept üldtekstis | avatud kaalud |
| phi-3-mini | Microsoft | USA | 2024 | 3,8B | 3,3T tok kokku, tugev sünteetiline osa | avatud kaalud |
| phi-4 | Microsoft | USA | 2024 | 14B | sünteetiline kogu eeltreeningus, 50 andmestiku tüüpi (pakk 29) | avatud kaalud |
| Cosmopedia v1/v2 | Hugging Face | USA/Prantsusmaa | 2024 | andmestik, õpetaja Mixtral-8x7B | 25B / 28B tok, 30M+ / 39M dokumenti | Apache 2.0, kood ja andmed avatud |
| EstLLM-8B CPT segu | TartuNLP/TalTech | Eesti | 2025–2026 | 8B baas | Cosmopedia v2 6,9B tok inglise keeles, ENC 8,6B tok eesti keeles | kaalud HF-il |

**Fakt:** Phi-1 filtreerimine käis nii: GPT-4 hindas umbes 100k faili
"hariduslikku väärtust", selle peal treeniti klassifikaator, klassifikaator
valis The Stackist ja StackOverflowst umbes 6B tokenit. Kontroll 350M
mudelil: filtreerimata andmed küllastusid HumanEval 12,19% peal umbes 200B
tokeni järel, filtreeritud andmed andsid 17,68% juba 36k sammu järel,
sünteetiline õpik lisas 20,12% peale. See on retsepti tuum arvudes:
filtreerimine annab rohkem kui sünteetika, sünteetika lisab filtreerimise
peale.

**Fakt:** Cosmopedia raskus ei olnud arvutus, vaid promptid. Teema
korrutati 4 sihtrühma (lapsed, keskkool, ülikool, teadlased) ja 3 stiiliga
(õpik, blogi, WikiHow) kuni 12 promptiks ühe seemne kohta; üle 80%
promptidest tuli veebiklastritest (145 klastrit, 112 teemat jäi alles),
duplikaate alla 1%. Generatsioon võttis üle 10 000 GPU-tunni Mixtrali peal
25B tokeni kohta.

Arvutus: 10 000 GPU-tundi / 25B tokenit = 400 GPU-tundi 1B tokeni kohta
Mixtral-8x7B klassi õpetajaga 2024. aasta taristul. Tänane odav API õpetaja
(0,50–0,60 USD/M väljundtoken, Hydra 1 Flash ja DeepSeek V4.1-Flash
hinnad detsember 2026) teeb 1B tokenit 500–600 USD eest; piiripealne
õpetaja 14–40 USD/M teeb sama 14 000–40 000 USD eest, batch-tase pool
sellest (pakk 100). Hind ei ole takistus; õpetaja eesti keele kvaliteet on.

## 2. Eesti seeme: kui palju päris teksti on

**Fakt:** Eesti keele ühendkorpus ENC 2023 andis EstLLM CPT-sse pärast
puhastamist 8,6B tokenit Llama 3.1 tokenizeriga ja oli segu suurim osa
(35,7B tokenit kokku, üks epohh, ilma korduseta). ENC 2021 avalik versioon:
2,4B sõna, 2,95B tokenit Sketch Engine loenduses — erinev versioon ja
loendusmeetod, mitte vastuolu. EKI kogumiseesmärk 15B sõna, 2025-11 seis
8,03B sõna kogutud (54%).

**Fakt:** Kordamise piir on mõõdetud: Muennighoff jt (2023/2025, üle 400
jooksu, 10M–9B mudelid) — kuni 4 epohhi korratud andmeid on peaaegu sama
hea kui uus andmestik, pärast seda väärtus langeb kiiresti ja umbes
40 epohhi juures on kordamine väärtusetu. Arvutus: ENC 8,6B tokenit
4 epohhi = 34,4B tokenit eesti treeningut ilma sünteetikata, enne kui
kordamine hakkab kahju tegema. Sünteetiline õpik ei asenda seda varu;
ta täidab seda, mida korpuses ei ole: õpiku stiilis seletus, harjutus
vastusega, sama teema mitmel raskusastmel, käändevormide tihe esinemine
kontrollitud kontekstis.

**Teooria:** Eesti korpuse nõrk koht ei ole maht, vaid jaotus. Veebitekst
annab uudise ja foorumi keele; õpik annab seletuse, definitsiooni ja
harjutuse. Phi retsepti väärtus eesti keeles on jaotuse parandamine,
mitte tokenite juurde tekitamine. Seeme ei pea olema suur: Cosmopedia
näitas, et teemade nimekiri (20k–34k) ja sihtrühma/stiili korrutis
teevad töö. Eesti seeme: riiklik õppekava teemad, EKI sõnaraamatute
märksõnad, Vikipeedia pealkirjad, ENC klastrid — igaüks annab teemade
nimekirja ilma ühtegi päris lauset kopeerimata.

## 3. Grammatika kontrollija: eesti eelis, mida inglise keelel ei ole

**Fakt:** EstNLTK (avatud, GPLv2/Apache 2.0 kaksiklitsents, PyPI 1.7.5)
annab morfoloogilise analüüsi ja sünteesi, õigekirja paranduse,
süntaktilised parserid (VislCG3, MaltParser), WordNeti. Vabamorf
genereerib täisparadigma: nimisõnal 14 käänet x 2 arvu pluss lühike
sisseütlev, tegusõnal umbes 39 vormi. Üks sõltumatu mõõtmine
(inflection_et kuldandmestik) annab morfoloogiamootorile 99,1%
esimese kandidaadi täpsuse — see on tööriista enda väide, mitte
sõltumatu kordus, silt jääb peale.

Kontrollija kihid eesti õpiku torule, nõrgemast tugevamani:

| Kiht | Tööriist | Mida näeb | Mida ei näe |
|---|---|---|---|
| Õigekiri | Vabamorf/EstNLTK spell-check | olematut sõnavormi | olemasolevat, aga vales kohas vormi |
| Morfoloogia | EstNLTK analüsaator + disambiguaator | vormi, mis lauses ei sobi kokku | tähendusviga õige vormiga |
| Paradigma | Vabamorf süntees | harjutuse vastuse õigsust vormi tasemel | kas harjutus ise on mõistlik |
| Süntaks | EstCG/VislCG3, Stanza | sõnajärje ja ühildumise viga | fakti viga |
| Õigekeelsus | EKI Reeglid põhinevad kontrollid | kokku-lahkukirjutust, algustähte | stiili maitset |
| Fakt/tähendus | teine mudel või allikas | ilmselget valeväidet | peent valeväidet, oma perekonna viga (pakk 106: +26 punkti) |

**Teooria:** Vormikontroll on eesti keeles peaaegu Lean-tasemel
kontrollija (pakk 106): jah/ei signaal ilma mudel-kohtunikuta, odav,
kiire, korratav. Inglise keeles sellist kihti ei ole, sest vorme on
vähe. Eesti sünteetiline õpik saab seega ühe kontrollikihi, mida
Phi originaalil ei olnud. Aga kiht kontrollib vormi, mitte tõde:
õpetaja võib kirjutada grammatiliselt laitmatu vale fakti. Fakti kiht
jääb nõrgaks ja see tuleb protokollis ausalt kirja panna.

## 4. Õpetaja vea kinnistumine: mida on mõõdetud, mida mitte

**Fakt:** Mudeli kokkuvarisemine (model collapse) on mõõdetud kitsas
seades: iga põlvkond treenib ainult eelmise väljundil, päris andmed
visatakse ära. Nature 2024 (Shumailov jt): haruldased jadad kaovad
esimesena (varajane kokkuvarisemine), hiljem jaotus kitseneb tugevalt.
10% päris andmete alles jätmine parandas seade suures osas.
Gerstgrasser jt 2024: asendamine (replace) variseb, kuhjamine
(accumulate — päris andmed jäävad alati segusse) ei varise samades
katsetes, ka lineaarsete mudelite teoorias on vea ülempiir
iteratsioonide arvust sõltumatu.

**Tõenäoline:** Eesti keeles tabab varajane kokkuvarisemine esimesena
haruldasi käändevorme, murdesõnu ja lühikest sisseütlevat — täpselt
seda saba, mis teeb eesti keele eesti keeleks. Keskmine skoor võib
samal ajal paraneda. Seega ei piisa EstLLM 8 testi keskmisest;
mõõta tuleb vormide jaotust ja lemma katvust eraldi.

**Fakt:** Õpetaja konkreetse vea kinnistumist — kas õpilane õpib
õpetaja vale käändevormi või vale fakti ja kui tugevalt — ei ole
eesti keeles mõõdetud. See on teema 87 tuum ja mõõdetav istutatud
vigadega (canary): õpikusse pannakse teadaolevad valed vormid ja
valed faktid teadaoleva sagedusega, siis mõõdetakse, kui tihti
õpilane neid ise toodab.

## 5. Mõõtmisprotokoll: viis haru, üks baas

Baas: EstLLM-8B või EuroLLM-9B klassi avatud mudel, sama CPT eelarve
igas harus. Õpik: 0,5B tokenit sünteetilist eesti teksti ühe õpetaja
käest, teemad õppekava + EKI märksõnad + Vikipeedia pealkirjad,
sihtrühm x stiil korrutis Cosmopedia eeskujul.

| Haru | Segu | Küsimus |
|---|---|---|
| A | ainult päris ENC valim, sama tokenite arv | kas sünteetika üldse aitab |
| B | päris + õpik filtreerimata | õpetaja vea toores hind |
| C | päris + õpik grammatika kontrollijaga filtreeritud | vormikihi kasu |
| D | päris + õpik grammatika + fakti kontrolliga | fakti kihi lisakasu |
| E | ainult õpik, päris andmed ära | asendamise kokkuvarisemise kontroll |

Istutatud vead igas õpiku harus: 200 vale käändevormi tüüpi ja 200
vale fakti, igaüks 5, 20 ja 100 esinemisega (arvutus: 400 tüüpi x
kolm sagedust, kokku umbes 50 000 istutatud lauset 0,5B tokeni sees,
umbes 0,1% tekstist). Mõõdetakse:

1. EstLLM 8 testi, Declension ja inflection eraldi (pakkide 37/59 protokoll).
2. Istutatud vea taastootmine: mitu protsenti õpilase vastustest
   kasutab valet vormi/fakti, sageduse kaupa. See on kinnistumise kõver.
3. Vormide jaotus: käänete ja verbivormide osakaal õpilase väljundis
   versus päris korpuses; saba kadu arvuna.
4. Lemma katvus: mitu EKI märksõna õpilane õigesti käänab.
5. Perplexity päris held-out eesti tekstil, mida ükski haru ei näinud.
6. Hind: õpetaja tokenihind + filtreerimise GPU-tunnid + treening,
   õige vastuse kohta, mitte tokeni kohta.

Arvutus hinna kohta: 0,5B tokenit odava õpetajaga 0,50–0,60 USD/M =
250–300 USD generatsiooni; piiripealse õpetajaga 14 USD/M batchis
7 USD/M = 3 500 USD. Filtreerimine EstNLTK-ga on CPU töö, suurusjärk
odavam kui generatsioon. Treening 8B mudelil 0,5B tokeniga on väike
osa EstLLM CPT 35,7B tokeni jooksust (umbes 1,4% tokenitest).
Kogu katse on ühe GPU-nädala suurusjärk, mitte riiklik programm.

## 6. Riskid ja piirid ausalt

- **Fakt:** Sünteetiline tekst pärib õpetaja jaotuse. Kui õpetaja
  eesti keel on tõlkekeel (inglise lauseehitus eesti sõnadega),
  õpib õpilane tõlkekeelt laitmatu grammatikaga. Vormikontroll
  seda ei näe; stiili ja tõlkekeelsuse kontrollid on heuristikad.
- **Tõenäoline:** Õpetaja valik otsustab rohkem kui õpiku suurus.
  Kaks õpetajat samal teemal ja lahknevuse mõõtmine annab vea
  signaali, mida üks õpetaja ei anna.
- **Teooria:** Eesti õpiku õige koht ei ole eeltreeningu asendus,
  vaid CPT segu üks kiht päris korpuse kõrval — täpselt nagu
  Cosmopedia inglise kiht juba EstLLM segus on, ainult eesti keeles
  ja vormikontrolliga. Kuhjamine, mitte asendamine.
- Litsents: õpetaja väljundi kasutamise tingimused tuleb õpetaja
  kaardilt kontrollida enne generatsiooni (litsentsi pesemine,
  pakk 73). Avatud õpetaja (Mixtral Cosmopedia eeskujul) hoiab
  ahela puhta; kinnise õpetaja puhul jääb tingimus registrisse.

## 7. Uudiste kontroll 2026-12-17

**Fakt:** Perplexity Hydra 1 Flash ilmus 16.12.2026: 321B MoE
(288 eksperti, 8 aktiivset), GLM-5.3-Flash baas, puhas RL
järelkoolitus ilma SFT-ta, kaalud MIT litsentsiga HF-il, FP8-GPTQ
328 GB, kontekst 1 048 576. Legal Research Bench v2: 55,77%
0,09 USD testi kohta Vals AI mõõtmisel, avatud kaalude seas esimene.
Google Gemini Titanium (küberkaitse, ainult kontrollitud partneritele
Fairwind Beacon kaudu) ja Gemini Live Duplex 1 / Live 1 (full-duplex
hääl, Live 1 üle 70 keele) ilmusid 17.12.2026 uudiste järgi. Need
lähevad järjekorda eraldi kaartidena, siin pakis neid ei avata.

## Allikad

- Phi-1: https://www.edgepedia.org/textbooks-are-all-you-need-phi-data-recipe ja https://summary-of-some-paper-in-cuda.readthedocs.io/en/latest/pretraining/TextbooksAreAllYouNeed/
- Cosmopedia: https://aiwiki.ai/wiki/cosmopedia ja https://inferix.co/datasets/HuggingFaceTB/cosmopedia
- EstLLM ja ENC: https://arxiv.org/pdf/2603.02041v2 ja https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-8B-0525 ja https://www.sketchengine.eu/estonian-national-corpus/
- EKI kogumine: https://sisu.ut.ee/wp-content/uploads/sites/903/Uiboaed-Aedmaa.-Advancing-Language-Resources.pdf
- EstNLTK: https://pypi.org/project/estnltk/ ja https://glama.ai/mcp/servers/silly-geese/estonian-mcp
- Kokkuvarisemine: https://ai.noblerworks.com/explainers/open-questions/synthetic-data-and-model-collapse/ ja https://www.utilix.tech/blog/model-collapse-synthetic-data-replace-vs-accumulate
- Kordamise piir: https://www.jmlr.org/papers/volume26/24-1000/24-1000.pdf
- Hydra 1 Flash: https://huggingface.co/perplexity-ai/hydra-1-flash
- Uudised 17.12: https://aitopnews.wiki/daily/2026-12-17 ja https://xnews.0xenzyme.dev/en/English-Topics/2026-12-17-en-topic-brief/
