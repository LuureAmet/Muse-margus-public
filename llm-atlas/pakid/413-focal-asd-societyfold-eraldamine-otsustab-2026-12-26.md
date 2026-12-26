# Pakk 413 — FOCAL, ASD ja SocietyFold: eraldamine otsustab

Kuupäev: 2026-12-26 16:57 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash 26.12 teade on paki 379 release,
uudiste pealkirjad Dory 2.0, RSIBench, LLaVA-OneVision-2.5,
reward-seeker checkpoint ja HappyShrimp 2.0 on juba pakkides
302, 386, 383, 332 ja 381. Grok 4.8 ikka ilmumata, beeta
lubatud pärast jõule. Kolm katmata tööd ühendab üks küsimus:
mis juhtub, kui kaks asja, mida tavaliselt koos tehakse,
eralda. FOCAL eraldab õppimise eesmärgid ajas. ASD eraldab
kohtuniku tõendi vastusest endast. SocietyFold eraldab
ennustuse skaala indiviidist. Kõigil kolmel juhul ei muutu
mudel suuremaks, vaid korraldus muutub ja skoor liigub.

## 1. FOCAL: eesmärgid järjest, mitte korraga

| Väli | Väärtus |
|---|---|
| Nimi | FOCAL (Foundation-Oriented Cognitive Adaptation Learning); arXiv 2612.40641, 26.12.2026 |
| Firma/labor | National University of Singapore, Indian Institute of Science, Tencent; autorid Vetcha, Ashwin K M, Wang, Liu |
| Tüüp | domeenikohandamise treeningparadigma, mitte uus baasmudel |
| Arhitektuur | kolm ajaliselt eraldatud etappi: aluse kinnistamine hüperkonvolutsioonilise generaatoriga, teadmise ja ülesande joondamine variatsioonilise pudelikaelaga, kerge spetsialiseerumine |
| Skaala | katsed Qwen2.5 mudelitel 0,5B ja 1,5B; suuremad mudelid ja teised perekonnad autorite sõnul kontrollimata |
| Juurdepääs | kokkuvõttes nimetamata; kaalude avaldamist ei nimetata |
| Äpid/kasutus | erialadomeeni kohandamine, kus üldistamine ja spetsialiseerumine üksteist segavad |
| Keeled | kokkuvõttes nimetamata; eesti keel nimetamata |
| Silt | Fakt (kokkuvõte ja HTML algus; arvud autorite mõõtmisel, täistekst lugemata) |

**Fakt:** autorite järgi seob tavaline kahetasandiline
metaõpe üldistamise ja kohandamise ühe pesastatud
optimeerimise sisse ja see tekitab heterogeensete ülesannete
peal tugeva gradiendiinterferentsi: mudel jääb kompromissi,
mis ei spetsialiseeru. FOCAL rullib optimeerimissilmuse
lahti kolmeks ajaliselt sõltumatuks etapiks range
hierarhiaga. Autorite mõõtmisel võidab see kahetasandilisi
baasjooni, näiteks MAML-en-LLM, domeenisisestel ülesannetel
ja üldistab domeenist välja tugevalt; täpsed skoorid
kokkuvõttes puuduvad. Kohandamise jälg on hõredam:
hõredus 10,01 protsenti MAML-en-LLM 1,55 protsendi vastu,
arvutusena 6,5 korda, L1 norm 65 protsenti madalam aga
suurimad kaalud 1,8 korda kõrgemad. Eri domeenide jäljed on
autorite sõnul selgelt erinevad.

**Tõenäoline:** see on adapterite ja LoRA liini (pakid 15,
45, 47) teine nurk. Seal eraldati kohandus oma faili;
siin eraldatakse kohanduse etapid ajas, et gradiendid
üksteist ei segaks. Hõredam ja domeeniti erinev jälg tähendab
registri jaoks, et kohanduse kaart vajab etappide välja:
milline osa õpiti aluse, milline joondamise ja milline
spetsialiseerumise etapis, koos hõreduse nimetajaga. Eesti
haru oleks sama katse eesti domeenil: kas ajaline
eraldamine annab eesti kohandusele hõredama jälje kui
korraga õppimine ja kas jälg jääb eesti keele omaks, mitte
inglise kompromissiks. Piir on selge: 0,5B ja 1,5B peal
mõõdetud tulemus ei ütle veel, kas sama kehtib 8B või 70B
peal.

## 2. ASD: kohtunik loeb allikat, mitte vastust

| Väli | Väärtus |
|---|---|
| Nimi | ASD (Auditing Source Dependence); arXiv 2612.41116, esitatud 14.11.2026, teade 26.12 |
| Tüüp | LLM-kohtuniku auditimeetod, mitte uus baasmudel |
| Arhitektuur | kaks etappi: iga ülesande kohta asjakohaste ja ebaoluliste artiklite kataloog, artiklid lõikudeks retoorilise rolli sildiga; sama vastus hinnatakse allikaartiklit tõendist sisse ja välja vahetades ning üksikuid lõike vastandlikult muutes |
| Skaala | 3 benchmarki (BiomniBench, BixBench, LABBench2); ülevaate järgi 356 ülesannet ja 3 kohtunikku |
| Juurdepääs | kokkuvõttes nimetamata |
| Äpid/kasutus | teadusbenchmarkide hindamine, kus eksperthinnang on liiga kallis ja ülesanded on tehtud avaldatud artiklitest |
| Keeled | kokkuvõttes nimetamata; eesti keel nimetamata |
| Silt | Fakt (kokkuvõte; arvud autorite mõõtmisel, täistekst lugemata) |

**Fakt:** autorite mõõtmisel tõstab asjakohase artikli
asendamine allikaartikliga kohtuniku täpsust 70 juhul 72-st,
arvutusena 97,2 protsendil võrdlustest. LABBench2 peal
läbib kohtunik ilma allikaartiklita ainult 4,9 protsenti
viitevastustest, allikaartikliga 52,5 protsenti,
arvutusena vahe 47,6 punkti ja 10,7 korda. Ühe lõigu
eemaldamine muudab 5,0 protsenti otsustest, sama sisendi
uuesti hindamine 0,3 protsenti ja lõigu ümbersõnastamine
0,5 protsenti; arvutusena on eemaldamise mõju 16,7 korda
suurem kui kordushindamise müra. Tulemuste plokid muudavad
otsuseid kõige sagedamini, 17,9 protsenti teiste rollide
10,1 kuni 13,6 protsendi vastu. Ülevaate järgi annavad
meetodi ja tulemuste lõigud üle 60 protsendi absoluutsest
sekkumise mõjust ja mitteallika artiklite lisamine võib
täpsust hoopis langetada.

**Tõenäoline:** see on kontrollijate registri (pakk 106) ja
DogmaBenchi (pakk 409) otsene jätk. Seal mõõdeti, kas
kontrollija laseb vale läbi; siin mõõdetakse, millest
kohtuniku otsus tegelikult sõltub. Skoor ilma tõendi
nimekirjata ei ole võrreldav: sama vastus saab 4,9 või
52,5 protsenti ainult selle järgi, kas allikas on kohtuniku
laual. Register vajab iga kohtunikuga mõõdetud skoori
kõrvale tõendi välja koos nimetajaga: millised dokumendid
kohtunik nägi, kas allikas oli sees ja kui palju otsus
allika eemaldamisel liigub. Eesti haru oleks sama audit
eesti teadusülesannetel: kas kohtunik hindab eesti vastust
või otsib tuttavat allikat, ja kas eesti allika puudumine
langetab skoori sama järsult.

## 3. SocietyFold: ühiskonda ei pea indiviidhaaval mõtlema

| Väli | Väärtus |
|---|---|
| Nimi | SocietyFold-4B; arXiv 2612.41259, 24.12.2026, teade 26.12 |
| Tüüp | sotsiaalne maailmamudel info leviku ennustamiseks |
| Arhitektuur | Cross-Scale Social Reasoning: alt üles treening indiviidist rühma ja populatsioonini, ülalt alla järeldus, kus kollektiivne ennustus valib, kelle kohta eraldi mõelda; selgroog Qwen3.5-4B ühe LoRA adapteriga kõigil kolmel skaalal |
| Parameetrid | 4B klass (Qwen3.5-4B selgroog) |
| Treeningandmed | TRACE-TREE: 10 000 infokaskaadi seotud 22,1 miljoni sotsiaalmeediakonto võrguga, avalikest kirjetest |
| Juurdepääs | kokkuvõttes nimetamata; kaalude avaldamist ei nimetata |
| Äpid/kasutus | jagamiskaskaadide suuruse ja leviku ennustamine |
| Keeled | 11 teemat ja 5 keelerühma, nimekiri kokkuvõttes puudub; eesti keel nimetamata |
| Silt | Fakt (kokkuvõte ja HTML algus; arvud autorite mõõtmisel, täistekst lugemata) |

**Fakt:** autorite mõõtmisel võidab ühine peenhäälestus
ühe skaala treeningut kõigil kolmel skaalal. Indiviidi
järeldusel vähendab SocietyFold-4B järgmise põlvkonna
jagamiste arvu keskmist absoluutviga 29,4 protsenti
parima null-lasu tulemuse vastu üheksa üldmudeli seas;
täisteksti alguse järgi on tugevaim null-lasu baasjoon
GPT-6 Luna ja kasvuviga langeb 35,3 protsenti. Kõigil
11 teemal ja viiel keelerühmal on viga madalam kui kahel
tõhusal simulatsiooni baasjoonel sama mudeliga.
Indiviidi järelduselt kohanduvale üleminek vähendab
lõpliku kaskaadi suuruse viga 61 protsenti ja
tokenikulu 93,4 protsenti; arvutusena jääb alles
39 protsenti veast ja 6,6 protsenti tokenitest.
Indiviidi tegevuse ennustamise õppimine parandab
kollektiivset ennustust, aga täpne simulatsioon ei nõua
iga indiviidi kohta mõtlemist.

**Tõenäoline:** see on maailmamudelite ja käitumismudelite
liini (pakid 25, 77, 405) uus kuju: mudel ei ennusta
teksti ega videot, vaid inimeste jagamisotsuseid ja teeb
seda kolme skaalaga korraga. Register vajab iga
simulatsiooniskoori kõrvale skaala välja koos nimetajaga:
millisel skaalal treeniti, millisel järeldati ja kui palju
tokeneid indiviidi kohta kulus, sest 93,4 protsenti
odavam ja 61 protsenti täpsem ei ole sama mudeli kaks
numbrit, vaid kahe korralduse vahe. Eesti haru oleks
keelerühmade nimekiri täistekstist ja katse eesti
kaskaadidel: kas väikese keele levik käitub nagu suur
keelerühm või vajab oma skaalat.

## Süntees: eraldamine otsustab

**Teooria:** kolm tööd näitavad sama mustrit kolmel
tasandil. Ajas eraldamine teeb kohanduse jälje 6,5 korda
hõredamaks ja domeeniti erinevaks. Tõendi eraldamine
näitab, et kohtuniku skoor liigub 47,6 punkti ainult
allika olemasolust. Skaala eraldamine teeb ennustuse
61 protsenti täpsemaks ja 93,4 protsenti odavamaks
korraga. Ühelgi juhul ei kasvanud parameetrite arv;
kasvas korralduse täpsus. Register vajab iga mudeli ja
skoori kõrvale eraldamise välja koos nimetajaga:
etappide järjekord ja hõredus, kohtuniku tõend ja allika
mõju, treeningu ja järelduse skaala ning tokenid
indiviidi kohta.

Loendus: katmata 3, uut baasmudelit 1/3 (SocietyFold-4B
on treenitud mudel, FOCAL ja ASD on meetodid), kaalud
väljas 0/3 kokkuvõtete järgi, arvulisi skoore
kokkuvõttes 3/3, sõltumatu skoor 0/3, eesti keel 0/3.
Uudiste kontroll: Ling-3.3-flash 26.12 teade on paki 379
release; Dory 2.0, RSIBench, LLaVA-OneVision-2.5,
reward-seeker ja HappyShrimp 2.0 juba kaetud; Grok 4.8
ikka ilmumata, beeta pärast jõule.

## Allikad

- FOCAL: https://arxiv.org/html/2612.40641 (arXiv 2612.40641)
- ASD: https://arxiv.org/abs/2612.41116v1 (arXiv 2612.41116)
- SocietyFold: https://arxiv.org/abs/2612.41259v1 (arXiv 2612.41259)
- Ling-3.3-flash teade: https://aiseek.dev/en/stories/5b09f331-96e4-4443-9df9-2ba08eb089c3
- Tänased pealkirjad: https://toolsift.ai/llm-news/2026-12-26/

## Järjekorda lisatud

1328. FOCAL skoorid ja eesti haru: domeenisisene ja
domeeniväline skoor täistekstist baasjoonte vastu, katse
suuremal mudelil ja teisel perekonnal, eesti domeeni
kohandus ajaliselt eraldatult versus korraga koos jälje
hõredusega; etappide järjekord ja hõredus iga kohanduse
kõrvale (pakk 413, ühendab pakid 15, 45, 47).
1329. ASD tõendi väli ja eesti haru: kohtunike nimed ja
ülesannete arv benchmarki kaupa täistekstist, ekspertide
klapp allikaga ja ilma, eesti teadusülesannete audit sama
protokolliga; kohtuniku tõend ja allika mõju iga
kohtunikuskoori kõrvale (pakk 413, ühendab pakid 106, 409).
1330. SocietyFold keelerühmad ja eesti haru: viie
keelerühma ja 11 teema nimekiri ning skaalade arvud
täistekstist, kaalude ja andmete juurdepääs, eesti
kaskaadide katse; treeningu ja järelduse skaala ning
tokenid indiviidi kohta iga simulatsiooniskoori kõrvale
(pakk 413, ühendab pakid 25, 77, 405).
