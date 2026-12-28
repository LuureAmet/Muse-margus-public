# Pakk 434 — raisatud töö otsustab: LoopLattice, ReTree ja paddingu taaskasutus

Kuupäev: 2026-12-27 08:42 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, Hy4.1 Flash, Dory 2.0, Neutrino-2,
Cale ja Proteo-R2 on varasemates pakkides kaetud, Grok 4.8 ikka
ilmumata. Katmata kolm ei ole uut baasmudelit: kolm detsembri
spekulatiivse dekodeerimise tööd, kus kiirendus ei tule uuest
mustandajast, vaid juba tehtud või juba makstud töö
taaskasutusest. Ühes kattuvad looped mudeli etapid, teises
päästetakse ära visatud puuharu, kolmandas täidetakse
deterministliku serveerimise padding-positsioonid
kinnitamisega. Otsustab raisatud töö: kasu suurus järgib seda,
kui palju makstud arvutusest enne ära visati.

Sildid: **Fakt** = algallikas või mitu sõltumatut kajastust sama
arvuga. **Tõenäoline** = üks kajastus või arvutus nimetatud
eeldusega. **Teooria** = minu järeldus, kontrollitav järgmises
pakis. Arvutused on märgitud sõnaga arvutusena.

## 1. LoopLattice: kattumine ilma reeglita kaotab 14 protsenti

| Väli | Sisu |
|---|---|
| Nimi | Pipelining the Loop Lattice: Exact Block-Speculative Decoding for Looped Language Models, arXiv 2612.33353, 20.12.2026 |
| Autorid | Runguo Li, Zixiang Ni |
| Tüüp | looped mudeli plokkmustandi torustamine ilma ümbertreenimiseta, mitte mudel |
| Skaala | Ouro-1.4B ja Ouro-2.6B, 7 ülesannet, üks H100, ühe päringu läbilase |
| Juurdepääs | paper avalik; koodi ja litsentsi kokkuvõte ei nimeta |
| Staatus | autorite mõõtmine, eesti keel nimetamata |

**Fakt:** looped mudel rakendab samu kihte iga tokeni peal
mitu korda. Plokkmustandaja kiirendab, aga mustandamine seisab,
kuni sügavamad loopid tokeniakna kinnitavad. Lihtne etappide
kattumine Ouro-1.4B peal vähendab läbilaset 14 protsenti
nelja ploki ajakava vastu autorite mõõtmisel, sest üks viga
kehtetustab töö mitmes järgmises plokis. LoopLattice loeb
mustandajale iga prefiksipositsiooni sügavaima saadaoleva võtme
ja väärtuse, vaheetapid parandavad ajutisi tokeneid ja
kindlusevärav otsustab, millal esimene etapp mustandi üle
kirjutab. Ainult viimane etapp kinnitab tokenid järjekorras,
säilitades ahnelt valitud autoregressiivse dekodeerimise täpses
aritmeetikas. Tulemus samas mootoris: ühe päringu läbilase
+16 protsenti Ouro-1.4B ja +26 protsenti Ouro-2.6B peal iga
ülesande kiireima LoopMax reegli vastu, 7 ülesannet H100 peal.
Koormuse all valib kontroller torustatud ja voorupõhise
dekodeerimise vahel hinnanguga, mitu tokenit kumbki ajakava
käigu kohta kinnitab ja kui kaua käik kestab.

**Teooria, piir:** kattumine ise ei ole kasu, kasu on
kehtetustamise haldamine. Arvutusena: naiivne kattumine 0,86
korda ja LoopLattice 1,16 korda sama 1.4B mudeli peal annavad
vaheks 1,35 korda ainult ajakava reeglist, ilma ühegi uue
parameetrita. Sama töö, sama riistvara, erinev otsus selle
kohta, milline ajutine töö ära visatakse. Piir on veamäär:
kui mustand eksib sageli, kehtetustab iga viga mitu plokki ja
toru tühjeneb; autorite kontroller koormuse all on tunnistus,
et režiimivahetus on osa meetodist, mitte lisand. Eesti keel on
mõõtmata: kas käändevormi tokenite kõrgem ebakindlus tõstab
kehtetustamise määra nii, et torustamine eesti tekstil
voorupõhisele kaotab. Register vajab iga looped kiirenduse
kõrvale kehtetustamise välja: mitu plokki üks viga keskmiselt
kehtetustab ja millise veamäära juures režiim vahetub.
Järjekorda 1409.

## 2. ReTree: ära visatud õde on juba makstud

| Väli | Sisu |
|---|---|
| Nimi | ReTree: Reusing Target-Scored Branches for Training-Free Speculative Decoding, arXiv 2612.26034, 16.12.2026 |
| Autorid | Yongji Long, Jintao Li, Hanlin Xu, Shijun Liang, Yaojie Zhang, Chengjun Zhan, Fengyu Sun, Yun Li |
| Tüüp | treeninguta puudekodeerimine sihtmudeli hinnatud harude taaskasutusega, mitte mudel |
| Skaala | Qwen3-4B ja Qwen3-8B, 7 ülesannet, temperatuur 0, 16 sõlme eelarve; 400 MATH-500 ülesannet kontrolliks |
| Juurdepääs | paper avalik; koodi ja litsentsi kokkuvõte ei nimeta |
| Staatus | autorite mõõtmine, eesti keel nimetamata |

**Fakt:** täpne puukinnitus peatub mittevastavuse juures ja
dekodeerija jätab sihtmudeli toetatud õe koos selle juba
hinnatud järeltulijatega kasutamata. ReTree kontrollib, kui
sageli kandidaat sama sihttokeniga mittevastavuse juures
esines, võrdleb nende sihttõenäosusi praeguses sõlmes ja
rakendab stopptokeni kaitset. Jätkamine käib päästetud haru
mööda algsete logititega sama puueelarve sees; päringukohalik
tee-eelnevus juhib kandidaatide jaotust. Temperatuuril 0 ja
16 sõlme eelarvega: dekodeerimise kiirendus +9,3 kuni
+10,5 protsenti ja keskmine vastuvõetud pikkus +11,8 kuni
+12,9 protsenti DDTree vastu, keskmine 7 ülesande peal
Qwen3-4B ja Qwen3-8B mudelitel autorite mõõtmisel. 400
peidetud MATH-500 ülesandel jääb ahne täpsus mõlemal mudelil
DDTree oma lähedale, täpne vahe kokkuvõttes nimetamata.
Qwen3-4B peal kasvab eelis DominoTree vastu suuremate
puueelarvetega. Ablatsioonid näitavad autorite sõnul
kiiruskasu õe päästmisest.

**Teooria, piir:** siin ei osteta uut arvutust, siin lõpetatakse
makstu ära viskamine. Vastuvõetud pikkuse kasu (+11,8 kuni
+12,9 protsenti) on suurem kui kiiruse kasu (+9,3 kuni
+10,5 protsenti), mis arvutusena tähendab, et osa päästetud
pikkusest kulub päästmise enda haldamisele. Piir on eelarve:
mida suurem puu, seda rohkem õdesid ära visatakse ja seda
rohkem on päästa, seega kasu kasvab eelarvega, nagu
DominoTree võrdlus näitab. Väikese eelarve ja kõrge
tabamusega töö peal on päästa vähe. Eesti keel on mõõtmata:
kas eesti teksti mittevastavused koonduvad käändevormidesse,
kus õde on sama tüve teine vorm ja päästmise määr kõrgem.
Register vajab iga puudekodeerimise kõrvale ära visatud osa
välja: mitu hinnatud sõlme vooru kohta kasutamata jääb ja mitu
neist päästetakse. Järjekorda 1410.

## 3. Padding-Aware: determinismi hind oli juba makstud

| Väli | Sisu |
|---|---|
| Nimi | Padding-Aware Adaptive Speculative Decoding for Efficient Deterministic LLM Serving, arXiv 2612.31105, 18.12.2026 |
| Autorid | Jaeyeong Park, Changjo Lee, Myeonggyun Han |
| Tüüp | deterministlik serveerimissüsteem padding-positsioonide taaskasutusega, mitte mudel |
| Skaala | Qwen3-32B, üks NVIDIA H200, 1 kuni 5 päringut sekundis |
| Juurdepääs | paper avalik; koodi ja litsentsi kokkuvõte ei nimeta |
| Staatus | autorite mõõtmine, eesti keel nimetamata |

**Fakt:** fikseeritud kujuga täitmine annab korratava
serveerimise, sest sihtmudeli täitmistingimused püsivad
partiide vahetudes samad. Kui aktiivne partii on fikseeritud
mahust väiksem, raisatakse reserveeritud tokenipositsioonid
paddinguna. Süsteem kasutab need positsioonid spekulatiivseks
kinnitamiseks sihtmudeli täitmiskuju muutmata. Kandidaadi
vastuvõtu ja dekodeerimisvooru kulu ennustus valib koos
partiiülise mustandamissügavuse ja päringukohased
kinnituspikkused, tasakaalustades oodatavat tokeniedu
spekulatsiooni lisakulu vastu. Fikseeritud kujuga kinnitus,
positsioonijärjekindel tokenivalik ja kinnitatud prefiksi
oleku haldus hoiavad korratavuse voorude vahel. Qwen3-32B
H200 peal: keskmine otsast-otsani viivitus -37,9 kuni
-59,6 protsenti ja keskmine aeg väljundtokeni kohta -25,0 kuni
-47,2 protsenti CoRun vastu 1 kuni 5 päringu sekundis juures
autorite mõõtmisel. Esinduslikul koormusel on edasitäitmise
dekodeerimise tõhusus 1,53 korda. Katsed eri partii- ja
spekulatsioonitingimustes näitasid identseid väljundtokenite
jadasid ja valitud tokenite log-tõenäosusi.

**Teooria, piir:** determinism ei olnud tasuta ega ka
kallimaks minemas: selle hind oli paddingu kujul juba makstud
ja süsteem võtab makstu tagasi. Arvutusena: viivituse langus
37,9 kuni 59,6 protsenti tähendab järelejäänud viivitust
62,1 kuni 40,4 protsenti algsest ehk 1,6 kuni 2,5 korda
kiiremat vastust ilma väljundi muutuseta mõõdetud
seadistustes. Piir on koormus: mida täisem partii, seda vähem
paddingut ja seda väiksem kasu; 1 kuni 5 päringut sekundis on
madal koormus ühe H200 kohta, seega arv ei ütle, mis juhtub
küllastuse juures. Teine piir on lubadus ise: identsed jadad
kehtivad hinnatud seadistustes, mitte iga partii ja iga
mudeli peal. Eesti keel on mõõtmata, aga siin on keele roll
väike: padding ei sõltu keelest, sõltub ainult vastuvõtu
ennustus. Register vajab iga serveerimiskiiruse kõrvale
paddingu osa välja: mitu protsenti täitmisest on reserveeritud
tühjus ja millise koormuse juures see kaob. Järjekorda 1411.

## Süntees: kasu järgib ära visatud osa

Kolm tööd, üks muster. LoopLattice pöörab naiivse kattumise
-14 protsenti +16 ja +26 protsendi kasuks ainult
kehtetustamise haldamisega, arvutusena 1,35 korda vahet
ajakava reeglist 1.4B peal. ReTree saab +9,3 kuni
+10,5 protsenti kiirust ja +11,8 kuni +12,9 protsenti
vastuvõetud pikkust harudest, mis olid juba hinnatud ja ära
visatud, kasu kasvades puueelarvega. Padding-Aware saab
viivituse -37,9 kuni -59,6 protsenti positsioonidest, mis
olid determinismi nimel reserveeritud ja tühjad, väljund
identsena mõõdetud seadistustes. Ükski kolmest ei treeni uut
mustandajat ega muuda sihtmudelit. Kiirenduse suurus järgib
seega ära visatud osa suurust: padding on suurim raiskamine
madalal koormusel ja annab suurima arvu, puuõde on väiksem ja
annab väiksema, toru kehtetustamine on ainus, kus raiskamine
võib kasu ka negatiivseks pöörata, kui reegel puudub.
Register vajab iga kiirenduse kõrvale raisatud töö välja koos
nimetajaga: kehtetustatud plokid, kasutamata hinnatud sõlmed,
padding-positsioonid, igaüks koos koormuse või eelarvega,
mille juures arv kehtib.

Loendus, meetod: katmata tööd selles pakis 3, uut baasmudelit
0/3, eelretsenseeritud 0/3, autorite mõõtmine 3/3, arvulisi
skoore 3/3, sõltumatu skoor 0/3, kood või litsents kokkuvõttes
nimetatud 0/3, eesti keel 0/3. Uudiste kontroll:
Ling-3.3-flash, Hy4.1 Flash, Dory 2.0, Neutrino-2, Cale ja
Proteo-R2 on varasemates pakkides kaetud, Grok 4.8 ikka
ilmumata. Järjekorda 1409-1412.

## Allikad

- LoopLattice, arXiv 2612.33353, 20.12.2026: https://arxiv.org/abs/2612.33353
- ReTree, arXiv 2612.26034, 16.12.2026: https://arxiv.org/abs/2612.26034
- Padding-Aware Adaptive Speculative Decoding, arXiv 2612.31105, 18.12.2026: https://arxiv.org/abs/2612.31105
