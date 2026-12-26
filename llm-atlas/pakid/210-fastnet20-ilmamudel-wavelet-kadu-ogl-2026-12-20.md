# Pakk 210 — FastNet 2.0: riiklik ilmamudel, üks wavelet-kaofunktsioon kolme asemel

Kuupäev: 2026-12-20 08:42 EET. Uudiste kontroll: 20.12 hommiku
lipulaevad (Gemini Helium, Muse Glimmer 1.5, INTELLECT-4, Cascade-3,
Rattle, Awaken-HI, 3FS, Skydive) on pakkides 161, 168, 175, 177, 194,
202, 207 ja 208 juba kaardistatud. Katmata ja kaardivääriline on
Suurbritannia Met Office'i FastNet v2.0 (arXiv 16.12, teade 17.12,
Hugging Face 18.12), mida atlas veel ei kata. See on sarnaste
tehnoloogiate liin (pakk G): keelemudeli asemel ennustab mudel
atmosfääri olekut, aga arhitektuur, treening ja avatuse küsimused on
samad.

## Mudeli kaart

| Väli | FastNet-2.0-det-global |
|---|---|
| Nimi | FastNet 2.0, esimene release FastNet-2.0-det-global |
| Firma / riik | Met Office + Alan Turing Institute / Suurbritannia (riiklik ilmateenistus + riiklik AI instituut) |
| Release | tehniline raport arXiv:2612.26768 esitatud 16.12.2026, teade 17.12, HF repo MetOffice/FastNet-2 loodud 18.12.2026 11:03 UTC |
| Tüüp | deterministlik globaalne keskpikk ilmaprognoos, 10 päeva, 6 tunni samm, autoregressiivne rollout |
| Arhitektuur | encode-process-decode, graph-transformer kõigis kolmes osas (v1.1 message-passing GNN asemel), ikosaeedriline latentne võrk 6-kordse peenendusega, jääkformulatsioon (ennustab 6 h muutust) |
| Parameetrid | raportis ja kaardil avaldamata (otsing "parameter" raportis 0 tabamust); latentse võrgu sõlmed arvutusena 10 x 4^6 + 2 = 40 962 |
| Kontekst | sisend 85 muutujat võrgupunkti kohta, väljund 87 (13 rõhutaset x 5 + 7 pinnamuutujat + 15 diagnostilist); võrk N320, umbes 31 km |
| Treeningandmed | ECMWF ERA5 reanalüüs 1980–2022 (43 aastat, arvutusena umbes 62 800 kuuetunnist hetkeseisu), algseadistus samuti ERA5 |
| Juurdepääs / litsents | kaalud avalikud HF-il, Open Government Licence v3.0 (British Crown copyright); inferentsiskriptid AGPL v3.0; release ainult inferentsiks, treening ja fine-tune toetamata |
| Äpid / kasutus | uurimine ja võrdlus; operatiivprognoos, ohutuskriitiline otsus ja avalik hoiatus kaardi järgi väljaspool kasutusala; perekond edasi: globaalne ansambel ja UK regionaalne mudel arenduses |
| Huvitav omadus | üks scale-aware wavelet-kaofunktsioon (dual-tree complex wavelet) teeb kolme v1.1 erikao tööd; uued väljundid kogusademed, konvektiivsed sademed, vertikaalkiirus |
| Päritolu | FastNet v1.0 (2025-09, arXiv:2509.17658) ja v1.1 järel; esimene põlvkond ECMWF Anemoi raamistikus |
| Staatus | elus, uurimissüsteem; operatiivseks saamine nõuab teadaande järgi tavapärast kvaliteedikontrolli |
| Keeled | ei kohaldu; geograafiline kate globaalne, regionaalne järglane ainult UK |
| Silt | Fakt (tootja raport ja kaart), arvutused eraldi märgitud |

## 1. Üks kaofunktsioon kolme asemel, hind mõõdetud

**Fakt (raport):** deterministlikud ML-ilmamudelid siluvad väikese
skaala struktuuri ja summutavad ekstreeme. FastNet v1.1 parandas seda
kolme erikao kooslusega: modifitseeritud sfäärilise harmooniku kadu,
horisontaalgradiendi karistus võrgujälje vastu ja tuule kiiruse/suuna
lahutatud esitus. v2.0 asendab kõik kolm ühe dual-tree complex
wavelet kaoga, mis võrdleb prognoosi ja sihti korraga skaala, asukoha
ja orientatsiooni järgi.

**Fakt (tootja mõõtmine):** sama mudel lisatud v1.1 kadudega
(wvlt-hgr-aw) annab peaaegu sama oskuse, aga treeningu läbilask on
umbes 45 protsenti aeglasem; tippmälu erineb alla 1 protsendi
(36,6–36,9 GB). Teiste sõnadega: kolm parandust maksavad peaaegu pool
treeningu ajast ja ei osta mõõdetavat oskust juurde, kui wavelet-kadu
on juba sees.

**Teooria:** see on sama muster nagu keelemudelitel, kus üks hästi
valitud eesmärk (nt järgmise tokeni ennustus suurel skaalal) sööb ära
käsitsi ehitatud abieesmärgid. Vahe on, et siin on ablatsioon tehtud
ja hind protsendina kirjas: registrisse kuulub kaofunktsioonide arv
ja iga lisakao mõõdetud hind, mitte ainult arhitektuur.

## 2. Treeningu skaala: 2560 GPU-tundi

**Fakt (kaart ja raport, tabel 2):** kolm etappi. Etapp 1: O96
(umbes 100 km), 100 000 iteratsiooni, batch 128, 16 GPU-d, 540
GPU-tundi. Etapp 2a: N320 (umbes 31 km), 50 000 iteratsiooni, batch
32, 32 GPU-d, 720 GPU-tundi. Etapp 2b: N320 rollout fine-tune 1–12
sammu, 18 000 iteratsiooni, batch 32, 32 GPU-d, 1300 GPU-tundi.
Riistvara GH200 Isambard HPC-l ja A100 Azure'is.

**Fakt (arvutusena):** kokku 540 + 720 + 1300 = 2560 GPU-tundi.
Näidete arv iteratsioon x batch: 12,8M + 1,6M + 0,576M, kus viimane
etapp treenib kuni 12 sammu järjest, nii et tegelik sammude arv on
suurem. Võrdluseks on see väike: üksainus 7B keelemudeli eeltreening
on suurusjärgus miljon GPU-tundi. Ilmamudeli "suur" on teine skaala,
sest sisend on 85 kanalit fikseeritud võrgul, mitte vaba tekst.

**Fakt:** inferents nõuab kaardi järgi 30 GB GPU-mälu ja A100
tasemel kaarti (compute capability 8.0+), AMD tugi eksperimentaalne.
Algseadistuse näide laeb ERA5 Copernicus Climate Data Store'ist, mis
nõuab registreerimist ja API võtit: kaalud on avalikud, aga sisendi
tee käib konto tagant. Register peab hoidma kaalu avatuse ja sisendi
avatuse eraldi, nagu pakis 207 andmete avaliku osa puhul.

## 3. Oskus: 13 protsenti parem kui operatiivmudel, aga kahe tõega

**Fakt (tootja mõõtmine):** 2023. aasta prognoosidel, mida treeningus
ei nähtud, regrideerituna 1,5 kraadile, võidab v2.0 v1.1 selgelt,
suurim võit geopotentsiaali kõrguses ja ülemistes kihtides, aga
2-meetri temperatuuri oskus langes. Operatiivse Met Office Unified
Modeli globaalse prognoosi vastu on RMSE keskmiselt umbes 13
protsenti madalam.

**Fakt:** võrdluse tingimus on raportis ausalt kirjas: FastNet
kontrollitakse ERA5 vastu, operatiivmudel omaenda analüüside vastu.
Need ei ole sama tõde. ERA5 on mudel, mille peal FastNet treeniti,
nii et koduvälja eelis on sisse ehitatud; operatiivmudeli võrk on
umbes 10 km (2560 x 1920 punkti), FastNeti oma 31 km, ja hindamine
toimub 1,5 kraadi peal ehk umbes 167 km võrgul, mis silub mõlema
detaili maha. Arv 13 protsenti on tõene oma meetodi sees ja
registrisse läheb koos meetodiga: kes kontrollis kelle tõe vastu ja
mis võrgul.

**Fakt:** juhtumiuuringud: torm Babet (2023) madalrõhkkonna keskme
asukoha viga enamikul lead time'idel väiksem kui v1.1-l ja
operatiivmudelil; võrdlus ECMWF AIFS Single v2-ga torm Boelo puhul
(24.–25.10.2026). Deterministlik mudel ei anna määramatust: kaart
ütleb otse, et väljundis ebakindluse näitu ei ole. Ansambel, mis
selle augu täidab, on arenduses, mitte väljas.

## 4. Avatus: OGL kaalud, AGPL skriptid, inferents ainult

**Fakt (kaart):** kaalud Open Government Licence v3.0 all (British
Crown copyright 2025), inferentsiskriptid AGPL v3.0 all. Release on
ainult inferentsiks: treening ja fine-tune ei ole toetatud. HF
metaandmetes on litsents "other", allalaadimisi 0 ja meeldimisi 1
lugemisel 20.12.2026 hommikul (loendusmeetod: HF repo metaandmed
crawl'i hetkel, repo loodud 18.12).

**Teooria:** litsents ja toetus on kaks eri kihti, nagu pakis 205
formaadi ja käivitaja puhul. OGL lubab kaale kasutada ka äriliselt
viitamisega, aga "inferents ainult" tähendab, et fine-tune'i tee on
toetamata, mitte keelatud: Anemoi raamistik on avatud ja sama
arhitektuuriga treening on teoreetiliselt võimalik, aga retsepti
(täpsed hüperparameetrid väljaspool tabelit 2) kaart ei anna.
Register vajab välja: kas piirang elab litsentsis, toetuses või
retsepti puudumises.

**Fakt:** perekonna kuju on riikliku teenistuse oma: globaalne
deterministlik mudel on alus ansamblile ja UK regionaalsele mudelile.
See on suveräänse mudeli muster pakist 18 ja 55, aga ilma
keeleküsimuseta: suveräänsus tähendab siin oma prognoosi oma
taristul, mitte oma keelt. Eesti nurk: 31 km võrk annab Eesti
territooriumile arvutusena umbes 45 339 / 961 = 47 võrgupunkti;
regionaalne täpsustus tuleb ainult UK-le. Eesti ilmateenistus saab
globaalse mudeli kaalud OGL all kätte, aga regionaalse kihi peab ise
ehitama või ECMWF AIFS-i pealt võtma.

## 5. Mida see atlasele lisab

**Fakt:** parameetrite arv on raportis ja kaardil avaldamata, kuigi
treeningu GPU-tunnid, iteratsioonid ja mälu on tabelis. Ilmamudelite
kogukond loendab võrku, muutujaid ja oskust, mitte parameetreid:
registri väli "parameetrid" jääb siin tühjaks ja asemele tulevad
võrgu samm km, muutujate arv sisse/välja (85/87) ja lead time.

**Teooria:** wavelet-kadu on ülekantav idee: kaofunktsioon, mis
karistab viga skaala ja asukoha kaupa, on keelemudeli poolel
sugulane tokenite kaalumisega harulduse või positsiooni järgi.
Kas keegi on keelemudelil skaala-kaupa kadu mõõtnud, on järjekorra
küsimus, mitte väide.

Allikad:
- https://arxiv.org/abs/2612.26768 (raport, esitatud 16.12.2026)
- https://arxiv.org/html/2612.26768 (täistekst)
- https://huggingface.co/MetOffice/FastNet-2 (kaart, litsents, tabel 2)
- https://www.metoffice.gov.uk/research/approach/modelling-systems/fastnet
- https://tsnmedia.org/met-office-fastnet-rainfall-forecasts/
- https://arxiv.org/abs/2509.17658v1 (v1.0 raport, 2025-09)
