# Pakk 436 — keskmine varjab, osa otsustab: SafeJev, Code Migration ja OPQSpec

Kuupäev: 2026-12-27 10:12 EET. Järjekorra teema 13: uued mudelid
uudistest. HF trendi tipus 27.12 on juba kaetud mudelid
(Muse Glimmer 1.5, GLM-5.4, NemoChonk Nano, Qwen4-35B-A3B,
DeepSeek V4.1-Flash-1214, Ling-3.3-flash, Hy4.1-flash),
uut baasmudelit ei ole. Katmata kolm detsembri tööd jagavad
üht kuju: pealkirja keskmine või koguskoor varjab osa, mis
otsustab. SafeJevi keskmise võidu teeb üks ülesanne kuuest,
Code Migrationi koguskoori taga on kaks eri oskust eri
hinnaga ja OPQSpec mõõdab kvandimist vastuvõtu, mitte
perplexity järgi. Otsustab osa ja selle nimetaja, mitte
keskmine.

Sildid: **Fakt** = algallikas või mitu sõltumatut kajastust sama
arvuga. **Tõenäoline** = üks kajastus või arvutus nimetatud
eeldusega. **Teooria** = minu järeldus, kontrollitav järgmises
pakis. Arvutused on märgitud sõnaga arvutusena.

## 1. SafeJev: üks ülesanne teeb keskmise võidu

| Väli | Sisu |
|---|---|
| Nimi | SafeJev: Toward Scalable Monitoring through Question-Conditioned Activation Monitoring, arXiv 2612.37326, 22.12.2026 |
| Autorid | Hongjian Zhou jt, 8 autorit |
| Tüüp | jagatud aktivatsioonilugeja mitme jah/ei kontrollküsimuse jaoks, SafeJev-9B lugeja külmutatud sihtmudeli peal |
| Skaala | 6 tuvastusülesannet Llama-3.3-70B peal, sihtmudelid 3B kuni 70B, üle 9000 näite |
| Juurdepääs | paper avalik; kaalude ja litsentsi kokkuvõte ei nimeta |
| Staatus | autorite mõõtmine, eesti keel nimetamata |

**Fakt:** SafeJev-9B surub külmutatud keelemudeli
aktivatsioonid üks kord kokku ja hindab sama esituse peal
pakina mitut treenitud jah/ei küsimust. Kuue ülesande
keskmine AUROC Llama-3.3-70B peal on 0,768 promptitud
proovi 0,692 vastu. Võit tuleb teadmise eitamise
tuvastamisest: 0,873 vastu 0,378. Ilma selle ülesandeta on
keskmised 0,748 ja 0,755, see tähendab promptitud proov on
veidi ees, ja seotud sunnitud valiku ülesandel on SafeJev
juhuse lähedal, 0,541. MLP pead jõuavad keskmises peaaegu
samale tasemele, 0,764, aga ükski kaheteistkümnest
lineaarsest või närvivõrgu klassifikaatori checkpointist ei
ületanud teadmise eitamisel 0,75. Viie küsimuse koos
hindamine võtab 69,7 ms eraldi käikude 320,9 ms vastu;
aktivatsioonide püüdmine ja ülekanne lisab 70B sihtmudeli
59,5 ms edasikäigule 1,2 ms. Uusi küsimusi nullist ei
testitud.

**Teooria, osa:** keskmine AUROC ilma ülesannete kaupa
tabelita on registris kasutamatu. Arvutusena: pealkirja vahe
0,768 miinus 0,692 on +0,076, ilma ühe ülesandeta vahe
0,748 miinus 0,755 on -0,007, seega üks ülesanne kuuest
pöörab märgi. Kiiruse osa on eraldi tõene: 320,9 jagatud
69,7 on arvutusena 4,6 korda ja lisakulu 1,2 jagatud 59,5
on arvutusena 2,0 protsenti edasikäigust. Eesti keel on
mõõtmata: kas eestikeelne teadmise eitamine ja käändevormide
variatsioon aktivatsioonides samamoodi loetav on. Register
vajab iga keskmise kõrvale osade tabeli koos nimetajaga:
ülesannete arv, iga osa skoor, keskmine ilma parima osata ja
juhuse lähedane osa eraldi. Järjekorda 1417.

## 2. Code Migration: koguskoor varjab kaks oskust ja 17-kordse hinna

| Väli | Sisu |
|---|---|
| Nimi | Code Migration Benchmark, arXiv 2612.40054, 23.12.2026, Vals AI |
| Autorid | Dilhan Salgado, Hung Tran, Langston Nashold, Rayan Krishnan |
| Tüüp | agendi koodi üleviimise mõõdupuu peidetud käitumistestidega, mitte mudel |
| Skaala | 30 CLI rakendust x 4 sihtkeelt = 120 üleviimist pluss 10 COBOL-Java üleviimist, 23 mudelit |
| Juurdepääs | paper avalik CC BY 4.0; andmestiku ja koodi litsents kokkuvõttes nimetamata |
| Staatus | autorite mõõtmine pika horisondi liivakastis, eesti keel nimetamata |

**Fakt:** üleviimist hinnatakse käitumise, mitte koodi
sarnasuse järgi: skoor on peidetud käitumistestide osa, mille
uuesti ehitatud programm liidese kaudu läbib, ja eraldi
anti-cheat kontroll nullib esitused, mis mähivad originaali,
kopeerivad artefakte või kõvakodeerivad väljundeid. Kahekümne
kolme mudeli seas on parim koguskoor 55,1 protsenti peidetud
testidel. Kaks osa premeerivad eri oskusi: Claude Fable 5
juhib kokku 55,1 ja CLI osas 60,1 protsendiga, aga COBOL
osas 40,0 protsendiga; GPT 5.5 on kokku 45,2, aga jagab COBOL
osa juhtimist 70,0 protsendiga koos Claude Opus 4.7 ja
GLM-5.2-ga. Hind lahutab nad veel rohkem: Fable 5 umbes
112,10 USD testi kohta, GPT 5.5 6,44 USD testi kohta. Python
on kõigi 23 mudeli peal kergeim sihtkeel ja Rust raskeim.

**Teooria, osa:** koguskoor 55,1 ei ütle, millist üleviimist
ostja vajab. Arvutusena: hinna suhe 112,10 jagatud 6,44 on
17,4 korda ja Fable 5 osade vahe 60,1 miinus 40,0 on 20,1
punkti sama mudeli sees. COBOL osa on ainult 10 üleviimist
130-st ehk arvutusena 7,7 protsenti nimetajast, seega koguskoor
kaalub CLI oskuse peaaegu täielikult, kuigi päris raha liigub
sageli just vana süsteemi üleviimises. Eesti nurk puudub:
eestikeelseid kommentaare, andmevälju ja haldusreegleid
sisaldava süsteemi üleviimine on mõõtmata. Register vajab iga
koguskoori kõrvale osade skoori, osa nimetaja ja hinna
õige käitumistesti kohta. Järjekorda 1418.

## 3. OPQSpec: kvandimine vastuvõtu, mitte perplexity järgi

| Väli | Sisu |
|---|---|
| Nimi | Outlier-Preserved Quantization for Speculative Decoding, arXiv 2612.16478, 10.12.2026, AAAI 2027 |
| Autorid | Ziyang Ma, Zihong Zhang, Zuchao Li, Baoyuan Qi |
| Tüüp | mustandmudeli kvandimine spekulatiivse dekodeerimise vastuvõtu järgi, mitte mudel |
| Skaala | Llama-2, CodeLlama ja Vicuna paarid, PEARL toru fikseeritud, 7B mustand 70B sihtmärgi ees |
| Juurdepääs | paper avalik, kood GitHubis; litsents kokkuvõttes nimetamata |
| Staatus | eelretsenseeritud konverentsitöö, eesti keel nimetamata |

**Fakt:** mustandmudeli kvandimine vähendab selle
käivituskulu, aga võib alandada spekulatiivset vastuvõttu ja
süüa kiirema mustandamise kasu ära. OPQSpec hindab
segatäpsuse kandidaate täistäpsuse mustandi vastu kolme
signaaliga koos: aktivatsiooniga kaalutud rekonstruktsioon,
koosinussarnasus ja tunnusjaotuse KL proksi. Jaotus kaitseb
tundlikke kaalualakihte ja surub ülejäänud kokku. Katsed
Llama-2, CodeLlama ja Vicuna peal annavad kuni 6,06-kordse
otsast otsani kiirenduse autoregressiivse sihtmärgi vastu.
Fikseeritud PEARL toruga tõstab OPQSpec 7B kuni 70B paari
keskmise vastuvõetud tokenite arvu 5,76 pealt 6,48 peale.

**Teooria, osa:** kvandi kvaliteet sõltub sellest, millist
osa torust mõõta. Arvutusena: vastuvõtu kasv 6,48 miinus
5,76 on +0,72 tokenit ehk +12,5 protsenti, ja see on
mõõdetud fikseeritud toruga, seega kvandi osa ei sega toru
vahetusega nagu pakis 428 LiveDrafti puhul. See ühendub
pakiga 435 rerankeri kvandiga ja pakiga 432 VECD-MoE-ga:
kõigis kolmes on õige mõõdupuu toru osa, mitte üldine
perplexity. Eesti keel on mõõtmata: kas eesti käändevormide
haruldased jätkud alandavad vastuvõttu kvanditud mustandis
rohkem kui inglise tavajätkud. Register vajab iga kvandi
kõrvale vastuvõtu nimetaja: mustandi ja sihtmärgi paar,
toru nimi, vastuvõetud pikkus enne ja pärast ning kiirendus
sama toruga. Järjekorda 1419.

## 4. Teooria: keskmine varjab, osa otsustab

Kolm tööd jagavad üht kuju: pealkirja arv on tõene ainult
osa nimetaja sees. SafeJevi keskmine +0,076 pöörab ilma ühe
ülesandeta -0,007 peale. Code Migrationi parim koguskoor
55,1 varjab 20,1 punkti osade vahet ja 17,4-kordset hinna
vahet, kus odavam mudel võidab väiksema osa. OPQSpeci
kvandivõit +12,5 protsenti vastuvõtus on nähtav ainult
vastuvõtu, mitte perplexity mõõdupuul ja ainult fikseeritud
toruga. Ükski kolmest ei ole uus baasmudel. Register vajab
iga keskmise ja koguskoori kõrvale osade välja koos
nimetajaga: osade arv, iga osa skoor ja kaal, keskmine ilma
parima osata, hind osa kohta ja toru või ülesande nimi.

Loendus, meetod: katmata tööd selles pakis 3, uut baasmudelit
0/3, eelretsenseeritud 1/3 (OPQSpec AAAI 2027), autorite
mõõtmine 3/3, arvulisi skoore 3/3, sõltumatu skoor 0/3,
kood või litsents kokkuvõttes nimetatud 2/3, eesti keel 0/3.
Uudiste kontroll: HF trendi tipp 27.12 on kaetud mudelid,
uut baasmudelit ei ole, Grok 4.8 ikka ilmumata.
Järjekorda 1417-1420.

## Allikad

- SafeJev, arXiv 2612.37326, 22.12.2026: https://arxiv.org/abs/2612.37326v1
- Code Migration Benchmark, arXiv 2612.40054, 23.12.2026: https://arxiv.org/abs/2612.40054v1
- OPQSpec, arXiv 2612.16478, 10.12.2026: https://arxiv.org/abs/2612.16478
- HF trend 27.12.2026: https://upcurrent.dev/daily/2026-12-27.html
