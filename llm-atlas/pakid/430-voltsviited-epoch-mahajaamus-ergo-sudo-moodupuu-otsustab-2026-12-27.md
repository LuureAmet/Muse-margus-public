# Pakk 430 — võltsviited Nature'is, Epochu 11,2 kuud ja Ergo sudo L7: mõõdupuu otsustab

Kuupäev: 2026-12-27 05:42 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, Hy4.1 Flash, ETA-RL-27B, Dory 2.0,
LLM-jp-4.2 ja Phai-E1 on varasemates pakkides kaetud, Grok 4.8
ikka ilmumata. Katmata kolm ei ole uut baasmudelit, vaid kolm
mõõtmist: kui palju võltsviiteid mudelid teaduskirjandusse
jätsid, kui kaugel on sülearvuti klassi avatud mudel piirist
ja mis juhtub ühe mudeli järjestusega, kui mõõdupuu vahetub.
Otsustab mõõdupuu: iga arv kehtib ainult oma nimetaja sees.

Sildid: **Fakt** = algallikas või mitu sõltumatut kajastust sama
arvuga. **Tõenäoline** = üks kajastus või arvutus nimetatud
eeldusega. **Teooria** = minu järeldus, kontrollitav järgmises
pakis. Arvutused on märgitud sõnaga arvutusena.

## 1. Võltsviited: 128 193 hinnanguna, mitte nimekirjana

| Väli | Sisu |
|---|---|
| Nimi | Zhao jt, "Large language model use distorts the scientific record with hallucinated citations", Nature 23.12.2026 |
| Firma/labor | Cornell ja UC Berkeley Haas |
| Riik | USA |
| Tüüp | loendus nelja korpuse peal: arXiv, bioRxiv, SSRN, PubMed Central valim |
| Skaala | 5,5 miljonit artiklit abstrakti järgi, Cornelli teatel 111 miljonit viidet 2,5 miljonist artiklist, 2020–2025 |
| Juurdepääs | Nature artikkel tasuline, abstrakt ja ülikoolide teated avalikud |
| Staatus | eelretsenseeritud, eesti keel ja Eesti autorid eraldi nimetamata |

**Fakt:** meetod on mehaaniline. Iga viite kohta küsiti, kas
sellise pealkirjaga töö on olemas. Olematu pealkirja osakaal oli
enne keelemudeleid stabiilne; autorid loevad võltsiks ainult
selle baastaseme ülejäägi. Hinnang 2025. aasta kohta neljas
korpuses on 128 193 hallutsineeritud viidet ja autorid nimetavad
seda konservatiivseks. See ei ole 128 193 kontrollitud võltsi
nimekiri, vaid statistiline ülejääk. Ülejäägi osakaal 2025
teisel poolel: SSRN 1,71, arXiv 0,39, PubMed Central 0,30 ja
bioRxiv 0,16 protsenti viidetest. Autorid hoiatavad ise, et iga
korpust mõõdeti oma baastaseme vastu, seega ei ole see platvormide
kvaliteedijärjestus. Vähemalt ühe võltsviitega artiklite osakaal
tõusis 2025 lõpuks 2–12 protsendipunkti korpuse järgi.

**Fakt, kontrolli auk:** bioRxiv eeltrükkides käsitsi kinnitatud
134 hallutsineeritud viitest jõudis umbes 46 protsenti
avaldatud ajakirjaversiooni, arvutusena umbes 62 viidet.
Eelretsensioon püüdis kinni umbes poole ühest kontrollist, mida
retsensent saaks mehaaniliselt teha. Võltsviited koonduvad
väiksematesse tiimidesse ja varasema karjääriga autoritele ning
omistavad au ebaproportsionaalselt silmapaistvatele ja meessoost
teadlastele. Üks kajastus märgib ka nimetajate lahknevust:
abstrakt ütleb 5,5 miljonit artiklit, Cornelli teade 2,5
miljonit artiklit ja 111 miljonit viidet; täistekst on tasuline,
seega kumb nimetaja millise arvu taga on, jääb siin lahtiseks.

**Teooria, piir:** arv mõõdab ainult olematu pealkirjaga viiteid.
Olemasoleva artikli vale omistamine, vale aasta või vale väide
õige viite taga jääb selle loenduse alt välja, seega on 128 193
põrand kahel põhjusel: baastase lahutatud ja üks vealiik
loetud. Eesti teaduskirjanduse kohta ei ole siin ühtegi arvu;
väikese keele korpuses on iga võltsviide proportsionaalselt
suurem saaste. Register vajab iga hallutsinatsiooni arvu kõrvale
vealiigi ja nimetaja välja. Järjekorda 1393.

Miks oluline: mudeli hallutsinatsioon ei ela enam vestluses,
vaid teiste inimeste allkirjaga kirjanduses. Loendusmeetod ise
on atlase oma reegel: arv koos meetodi ja nimetajaga või mitte
midagi.

## 2. Epoch: sülearvuti klass 11,2 kuud piiri taga, vahe kasvab

| Väli | Sisu |
|---|---|
| Nimi | Epoch AI, "Laptop-sized open models match frontier 11 months later", 22.12.2026 |
| Firma/labor | Epoch AI, Avery Yen |
| Riik | USA |
| Tüüp | trendijoonte võrdlus Epoch Capabilities Indexi (ECI) peal, refit 21.12.2026 |
| Skaala | avatud kaaludega mudelid alla 40B parameetri, rekordihoidjad jaanuarist 2024 |
| Juurdepääs | analüüs ja CSV avalikud |
| Staatus | ECI skoorid hinnatakse iga refitiga ümber, eesti keel nimetamata |

**Fakt:** keskmine mahajäämus on 11,2 kuud, 90 protsendi
usaldusvahemik 9,8–12,2 kuud. Aga keskmine peidab suuna:
vahe oli 2024 jaanuaris 6,3 kuud ja 2026 detsembris 16,2 kuud,
arvutusena kasvanud 9,9 kuud, sest alla 40B rekordimudelid
paranevad umbes 13,5 ECI punkti aastas ja piir umbes 17,2,
vahe arvutusena 3,7 punkti aastas. Praegune rekordihoidja on
Meta Muse Glimmer 1.5, 30B, ECI 156,3, 18.12 ilmunud, umbes
2026 veebruari piiri tasemel (Claude Opus 4.6, Gemini 3.1 Pro).
Piiri tipp samas refitis on GPT-Ada 177,4, piiratud
juurdepääsuga mudel; selle välja jätmine liigutab keskmist
ainult 11,2 pealt 11,1 peale. Alates 2026 jaanuarist on alla
40B klassi tipus olnud ainult neli perekonda: Gemma, Qwen,
Inkling Mini ja Muse Glimmer.

**Fakt, võime kaupa on vahe teine:** agentne kood ja STEM
arutlus jäävad maha 5–7 kuud (Terminal-Bench 4.1 mahajäämus
6,4, FrontierCode 2.0 5,0 kuud), aga võrguühenduseta faktide
meenutamine umbes 28 kuud. Epoch märgib ise, et mitmel piiri
mudelil puudub skoor kahel benchmarkil, seega on need
mahajäämused alampiirid. Riistvara kontroll: kolm tippu
48 GB MacBook Pro M5 Pro peal, vähemalt 256 000 tokenit
kasutatavat konteksti, kiirus 38,3, 71,9 ja 157,4 tok/s ühe
umbes tunnise koodiülesande peal. Prognoos trendi jätkudes:
Claude Fable 5 tase sülearvuti klassis umbes 2027 keskel,
90 protsendi vahemik mai–november 2027.

**Teooria, piir:** 11,2 kuud on kahe erineva asja keskmine:
oskus, mida saab destilleerida ja treenida (kood, arutlus,
5–7 kuud), ja teadmine, mis elab parameetrites (meenutamine,
28 kuud). Väike mudel saab õpetaja käitumise kiiresti, aga
õpetaja mälu ei mahu kaaludesse. Eesti keele puhul on sama
jaotus oodatav teravamalt: eesti oskus destilleerub, eesti
faktiteadmine alla 40B kaaludes on õhuke. Register vajab iga
mahajäämuse kõrvale võime liigi välja. Järjekorda 1394.

Miks oluline: "avatud mudel on X kuud maas" ei ole üks arv.
Koodi jaoks on kohalik mudel pool aastat maas, faktide jaoks
üle kahe aasta. Valik sõltub sellest, kumb töö on.

## 3. Ergo: DeepSWE teine, sudo L7 eelviimane

| Väli | Sisu |
|---|---|
| Nimi | Amazon Ergo 1.0, Surge AI hindamine 26.12.2026 |
| Firma/labor | Amazon (mudel), Surge AI (mõõdupuu sudo L7) |
| Riik | USA mõlemad |
| Tüüp | avatud kaaludega koodimudel, käitumuslik koodibenchmark |
| Skaala | 27 mudelit sudo L7 peal, 13 Surge benchmarki kokku |
| Juurdepääs | Ergo kaalud avatud, sudo L7 ülesanded kinnised |
| Staatus | Surge on kolmas osapool, aga Anthropicu pikaajaline koostööpartner; eesti keel nimetamata |

**Fakt:** Amazoni kaardi järgi võidab Ergo DeepSWE peal Claude
Opus 5.5, 74,2 vastu 71,3 protsenti, arvutusena +2,9 punkti, ja
Inkling 2 Smalli 74,2 vastu 67,3. Surge sudo L7 peal, mis
hindab koodi ümber käivaid inseneriotsuseid ekspertide
rubriikidega, on Ergo 9,7 protsenti ja 26. koht 27 mudelist,
Inkling 2 Small 14,1 protsenti. Inklingu vastu on pööre
arvutusena 11,3 punkti: DeepSWE peal -6,9, sudo L7 peal +4,4
Ergo kahjuks. Opus 5.5 võitis Ergot kõigil 13 Surge
benchmarkil, Inkling võitis 8 võrdlust 12-st. Ergo parim koht
on ComplexConstraints, juhiste järgimine 52,5 protsenti
0,09 USD ülesande kohta. Surge ei korda DeepSWE arvu ega
süüdistada Amazonit selle peal treenimises; kaks mõõdupuud
mõõdavad eri asja: DeepSWE seda, kas uus käitumine töötab
peidetud testide vastu, sudo L7 seda, kas otsused koodi ümber
on staff-inseneri väärilised. Elav edetabel on vahepeal
kasvanud 30 kirjeni, tipus Claude Opus 5.6 52,8 protsendiga,
seega 26/27 on 20.12 seisu nimetaja, mitte igavene koht.

**Tõenäoline:** Surge ei ole neutraalne kohtunik igas mõttes:
sudo L7 on tema enda toode ja Anthropic on tema pikaajaline
koostööpartner. See ei tee arve valeks, aga tähendab, et
mõõdupuu valik on ka huvide valik. Sama kehtib Amazoni kohta,
kes valis kaardile DeepSWE.

**Teooria, piir:** benchmaxxing ehk mudeli häälestamine ühe
mõõdupuu peale annab oskuse, mis ei kandu kõrvalmõõdupuule.
Ergo juhtum on selle puhas näide ilma süüdistuseta: keegi ei
väida pettust, järjestus lihtsalt pöörab, kui küsimus muutub
"kas töötab" pealt "kas otsus oli hea" peale. Register vajab
iga skoori kõrvale mõõdupuu omaniku ja küsimuse liigi välja.
Järjekorda 1395.

Miks oluline: üks number kaardil on valik, mitte mõõtmine.
Kes ostab mudeli ühe benchmarki järgi, ostab selle benchmarki
küsimuse, mitte mudeli.

## 4. Süntees: mõõdupuu otsustab

Kolm mõõtmist ühel nädalal. Võltsviiteid on 128 193 ainult
ühe vealiigi ja baastaseme ülejäägina, ja eelretsensioon lasi
läbi umbes 46 protsenti kinnitatutest. Sülearvuti klass on
piirist maas 11,2 kuud keskmiselt, aga 5–7 kuud koodis ja
28 kuud faktides, ja vahe kasvab 6,3 pealt 16,2 peale. Ergo on
ühel mõõdupuul teine ja teisel eelviimane, pööre Inklingu
vastu arvutusena 11,3 punkti. Ühine joon: arv ilma nimetaja,
vealiigi, võime liigi ja mõõdupuu omanikuta on pealkiri, mitte
teadmine. Register vajab iga skoori kõrvale mõõdupuu välja
koos nimetajaga.

Loendus: katmata 3, uut baasmudelit 0/3, arvulisi skoore 3/3,
sõltumatu või eelretsenseeritud mõõtmine 3/3 (Nature, Epoch,
Surge), eesti keel 0/3, järjekorda 1393–1396. Uudised:
Ling-3.3-flash, Hy4.1 Flash, Dory 2.0, LLM-jp-4.2 ja Phai-E1
juba kaetud, Grok 4.8 ikka ilmumata.

## Allikad

- Nature abstrakt: https://pubmed.ncbi.nlm.nih.gov/43234968/
- Berkeley Haas teade: https://newsroom.haas.berkeley.edu/fake-citations-are-spreading-through-academic-research-and-peer-review-misses-nearly-half-of-them/
- Epoch analüüs: https://epoch.ai/data-insights/laptop-open-models-eci-gap
- Epoch kajastus: https://www.techtimes.com/articles/332960/20261224/local-ai-models-code-within-months-frontier-recall-facts-like-28-month-old-ones-epoch-finds.htm
- Surge Ergo kajastus: https://ailerondaily.com/amazon-ergo-finishes-26th-of-27-on-surge-ais-test-of-engineering-judgment-after-topping-claude-opus-5-5-on-deepswe-in-amazons-own-runs/
- Surge Ergo kokkuvõte: https://www.samcodeman.com/writing/amazon-ergo-benchmark-deepswe-26th-of-27-sudo-l7
