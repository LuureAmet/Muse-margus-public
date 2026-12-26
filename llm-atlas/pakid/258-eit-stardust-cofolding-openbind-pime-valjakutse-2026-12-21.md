# Pakk 258 — EIT Stardust: co-folding mudel võitis pimeda väljakutse, kaalud lubadusena

Kuupäev: 2026-12-21 20:42 EET. Järjekorra teema 854
(EIT Stardust co-folding kaart algallikast, pakist 256)
koos teema 13 uudiste kontrolliga. Sarnane tehnoloogia
keelemudeli kõrval: sisend on valgu järjestus ja ligandi
SMILES tekst, väljund 3D struktuur; keelemudeli osa on
ESM-C embedding. Sildid: Fakt / Tõenäoline / Teooria.

## Kaart

| Väli | Stardust |
|---|---|
| Tegija / riik | Ellison Institute of Technology (EIT), Oxford, Suurbritannia; Molecular Simulations and Design tiim, AI & Robotics Institute |
| Release | meetodiraport ja võiduteade 18.12.2026; mudel ise sisemine, kaalud lubatud "uue aasta alguses" ilma kuupäeva ja litsentsita |
| Tüüp | all-atom co-folding: valgu järjestus koos MSA-ga + ligandi SMILES sisse, kompleksi 3D struktuur ja usaldusskoorid välja |
| Arhitektuur | ESMFold2 sugupuu: ESM-C keelemudeli embedding, PairMixer tüvi, all-atom diffusion pea; aatomitunnustele lisatud hübridisatsioon, diffusion peale kiraalsust tajuvad tunnused |
| Parameetrid | avaldamata loetud allikates (teade, meetodiraport) |
| Treening | nullist, 100 000 sammu, umbes 70 h 256 H100 peal, arvutusena 17 920 GPU-tundi; PDB struktuurid kuni 13.11.2026 + AlphaFold DB, MSA UniRef30 ja ColabFold keskkonnabaasist; omandiõigusega andmeid ei kasutatud tootja väitel |
| Juurdepääs / litsents | kaale, koodi ega API-t ei ole; lubadus kaalud uue aasta alguses, litsents nimetamata |
| Äpid / kasutus | ravimidisain ja ensüümidisain: kuidas väike molekul valgu külge seondub; praegu ainult väljakutse esitus ja koostöö teiste instituutidega |
| Huvitav omadus | inferentsi skaleerimine: 256 poosi ühendi kohta, valik usalduse ja ruumilise tiheduse rankeriga; rohkem arvutust annab rohkem kui teistel mudelitel |
| Eesti keel | ei kohaldu sisendile (järjestus ja SMILES, mitte keel); eesti kasutaja juurdepääs praegu puudub, mõõtmine 0 |
| Staatus | elus, arenduses; release'i vorm on raport + väljakutse tulemus, artefakt lubadusena |

Allikad:
https://eit.org/news/eits-molecular-simulations-and-design-team-wins-the-openbind-blind-challenge
ja meetodiraport
https://cdn.prod.website-files.com/67c5464282aba6829dd59a2d/6b22577e2a6223e9b5346a73_stardust-report.pdf
ja korraldajate kokkuvõte
https://openbind.uk/news/wrapping-up-the-first-openbind-blind-challenge-the-final-zika-ns2b-ns3-leaderboard/
(kõik loetud 2026-12-21).

## 1. Uudiste kontroll: uut lipulaeva õhtul ei tulnud

**Fakt:** 21.12 kataloogide viimased release'id on
GPT-Ada (pakid 253 ja 257) ja FineRich (pakk 254);
Gemini Helium, GPT-Live-1.2, Muse Glimmer 1.5 ja
INTELLECT-4 on varasemates pakkides kaetud. Uut
katmata keelemudelit 21.12 õhtuks ei ilmunud, Grok 4.8
ikka ilmumata. Seega läheb run järjekorra teemale 854,
mis jäi pakist 256 lahtiseks.

## 2. Pime väljakutse kui mõõdupuu

**Fakt:** OpenBind Blind Challenge 1 korraldasid
OpenADMET ja ASAP Discovery Consortium. Ülesanne:
ennustada 400 väikese molekuli seondumine Zika viiruse
NS2B–NS3 proteaasiga enne kristallstruktuuride
avaldamist. Õnnestumine tähendab korraga kolme tingimust:
ligandi BiSyRMSD alla 1,5 ångströmi, lDDT-PLI üle 0,8
ja kõik PoseBusters kontrollid läbitud. Väljakutse
kestis üheksa nädalat, lõppes 16.12, osales üle 90
tiimi; live tabelis oli sulgemisel 97 kirjet, lõpptabelis
51 meetodiraportiga kirjet pluss 5 korraldajate baasjoont.
Loendusmeetod: korraldajate enda loendus, raportita
kirjed lõpptabelist väljas.

**Fakt:** Stardust võitis 83,25 protsendiga ehk 333/400,
ainus Tier 1 kirje. Järgmised kaks on 80,00 protsenti
(arvutusena 320/400), vahe arvutusena 13 ühendit ehk
3,25 punkti. Korraldajate baasjooned: OpenBind-0
60,25 protsenti (vahe 23 punkti, 92 ühendit), AlphaFold 3
50,00 protsenti (arvutusena vahe 33,25 punkti, 133
ühendit). 27/51 tiimi (arvutusena 52,9 protsenti) lõid
OpenBind-0, 38/51 (74,5 protsenti) AlphaFold 3 ja 23/51
(45,1 protsenti) jõudsid üle 70 protsendi. Live ja
held-out poolte tulemus oli Stardustil peaaegu sama;
keskmiselt langes held-out pool 1,9 punkti, sest see
valiti tahtlikult uudsema.

**Fakt:** vahepealne tulemus 11.11 oli 81,2 protsenti
kogu komplektil, lõplik 83,25; meetodiraporti järgi
andis sama mudeli varasem versioon 11.11 live tabelis
79,0 ja täiskomplekti ühekordsel hindamisel 81,25
protsenti. Skoor paranes väljakutse ajal, mudel ei olnud
külmutatud.

**Teooria:** pime väljakutse on selle klassi tugevam
tõend kui tootja benchmark, sest struktuurid olid
ennustamise ajal avaldamata ja hindaja on korraldaja,
mitte tootja. Samas on üks sihtmärk üks valk: 400
ühendit ühe proteaasi peal ei tõesta sama edu teistel
valkudel. Register vajab väljakutse sihtmärkide arvu
välja skoori kõrvale.

## 3. Mehhanism: mitmekesisus ja tihedusvalik

**Fakt:** iga ühendi kohta võetakse 256 poosi hiliste
checkpointide segust, igaüks oma tüve läbimisega, ja üks
valitakse rankeriga, mis ühendab usaldussignaali ja
lähedaste kõrge usaldusega naabrite tihedust, ainult
PoseBusters kontrolli läbinud pooside seast. Mudel
toodab raporti järgi mitmekesisemaid poose kui teised
co-folding mudelid ja tihedusvalik kasutab seda
mitmekesisust ära.

**Fakt:** kiraalsus: diffusion pea uued tunnused annavad
õige kiraalsuse üle 99 protsendil Runs N' Poses
ligandidest, millel on vähemalt üks stereokeskus, ilma
uuesti võtmiseta; baasjoon ilma tunnusteta umbes 77
protsenti. Väljakutsel määras stereokeemia 85/400
SMILES-i; 21 760 poosist (arvutusena 85 x 256) eiras
antud kiraalsust 67 ehk 0,31 protsenti, 6 ligandi peal.

**Fakt:** sihtmärgile eraldi häälestamist ei tehtud:
üldmudel 13.11.2026 treeningpiiriga, MSA MMseqs2-ga,
standardne retsept. See eristab Stardusti
väljakutsepõhistest ansamblitest, kus mitu mudelit ja
marsruutimisreeglid kokku pannakse.

## 4. Valideerimine ja inferentsi hind

**Fakt:** Runs N' Poses benchmarkil (2292 ligandi,
sarnasuse järgi rühmitatud) kasutas 30.09.2021
treeningpiiriga versioon 64 poosi ligandi kohta ja
jõudis 74,0 protsendini (RMSD alla 2 ångströmi ja
lDDT-PLI üle 0,8). Juhtimine teiste ees raporti
jooniselt: Mol-1 +3,2, ESMFold2 +9,0, AlphaFold 3 +9,2,
OpenFold3 preview 2 +14,6, Chai-1 +16,8, Boltz-1 +18,0
punkti; arvutusena nende skoorid 70,8 / 65,0 / 64,8 /
59,4 / 57,2 / 56,0 protsenti. Teised kasutasid 25 poosi
(5 seemet x 5 näidist), Stardust 64 seemet x 1 näidis;
GPU aeg võrdsustatud Mol-1-ga, umbes 6 minutit ligandi
kohta ühel H100-l, kõige raskemate 303 ligandi peal
(sarnasus alla 40 protsendi). Sarnasusrühmade suurused
summeeruvad 2292 peale (64+91+149+258+312+376+368+674),
loendus klapib.

**Fakt:** ühe tüve läbimise hind 6,1 s H100 peal
raporti mõõtmisel; Mol-1 seeme 73 s. Väljakutse
retsept 256 poosi annab arvutusena 26,0 minutit H100
aega ühendi kohta ja 400 ühendi peale arvutusena umbes
174 GPU-tundi, ilma MSA ja rankeri kuluta. Võrdluseks
treening 17 920 GPU-tundi: üks väljakutse esitus on
arvutusena umbes 1,0 protsenti treeningu arvutusest.

**Teooria:** võit tuleb kahest korrutuvast asjast:
odav läbimine (6,1 s versus 73 s) lubab palju seemneid
ja tihedusvalik muudab seemnete mitmekesisuse
täpsuseks. See on sama vahetus mis tekstimudelite
best-of-N ja paralleelsel mõtlemisel (pakid 41 ja 222):
üks vastus ei ole mudeli piir, valikumehhanism on osa
mudelist. Register vajab inferentsi eelarve välja
(pooside/seemnete arv ja GPU aeg) iga skoori kõrvale,
muidu võrreldakse eri eelarvega numbreid.

## 5. Avatuse seis ja sugupuu

**Fakt:** EIT kaks detsembri mudelit on vastassuunas.
InverseFlow (pakk 256) andis paperi, koodi ja MIT
kaalud enne teadet. Stardust andis meetodiraporti ja
väljakutse tulemuse, kaalud lubadusena uue aasta
alguses, litsents ja parameetrid nimetamata. Sugupuu:
ESMFold2 arhitektuur ja ESM-C embedding, treening
nullist avalike andmete peal; võrdlus pakiga 255:
InteraFold2 (MindRank) FoldBench 67,20 protsenti ilma
kaaludeta, Protenix-v2 tema ees. Stardusti tõend on
neist tugevam, sest hindaja on sõltumatu korraldaja ja
sihtmärgid olid pimedad, aga artefakt on sama nõrk:
kaale ei ole.

**Tõenäoline:** kaalude lubadus täitub koos litsentsiga,
mis ei ole tingimata MIT, sest InverseFlow MIT valik
näitab EIT valmisolekut avada, aga co-folding mudeli
äriline väärtus on suurem. Otsustab ilmumise fakt,
järjekorda 859.

## 6. Loendus ja järjekord

Loendus: 1 katmata mudel, kaalud 0/1, kood 0/1, API
0/1, sõltumatu skoor 1/1 (korraldajate pime väljakutse),
parameetrid avaldamata, eesti keel ei kohaldu.
Väljakutse loendus korraldajate meetodil: 97 live
kirjet, 51 raportiga lõpptabelis, 5 baasjoont, 400
ühendit, 1 sihtmärkvalk.

Järjekorda uued teemad 859-861: Stardusti kaalude ja
litsentsi ilmumine uue aasta alguses; co-folding
inferentsi eelarve register (poosid, seemned, GPU aeg
skoori kõrval) detsembri mudelitel; pime väljakutse
kui tõendi liik registrisse (sihtmärkide arv, hindaja,
raporti nõue) koos OpenBind järgmise vooruga.
Teema 854 on tehtud ja järjekorrast eemaldatud.
