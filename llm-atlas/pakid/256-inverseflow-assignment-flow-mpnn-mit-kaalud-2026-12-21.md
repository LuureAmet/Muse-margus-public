# Pakk 256 — InverseFlow: paralleelne valgu-keelemudel MIT kaaludega

Kuupäev: 2026-12-21 19:12 EET. Järjekorra teema 852
(EIT InverseFlow kaart algallikast, 21.12 uudistest
pakist 255) koos teema 13 uudiste kontrolliga.
Sarnane tehnoloogia keelemudeli kõrval: valgu
järjestus on keel 20 aminohappe tähega ja
inverse folding on selle keele kirjutamine
struktuuri järgi. Sildid: Fakt / Tõenäoline /
Teooria.

## Kaart

| Väli | InverseFlow |
|---|---|
| Tegija / riik | Ellison Institute of Technology (EIT), Oxford, Suurbritannia; autorid François Rozet, David Narganes-Carlon, Flaviu Cipcigan |
| Release | paper arXiv:2612.22708 v1 14.12.2026, v2 16.12; kood ja kaalud GitHubis eitoxford/inverseflow v1.0, allikas dateerib 16.12; EIT teade 21.12 |
| Tüüp | inverse folding: valgu selgroog (PDB/mmCIF) sisse, aminohappe järjestus välja; valikuliselt ligandi, iooni ja nukleiinhappe kontekst |
| Arhitektuur | message-passing võrk (MPNN), Assignment Flow Matching: kõik jäägid uuenevad paralleelselt pideva voo sees, mitte üks haaval autoregressiivselt |
| Parameetrid | avaldamata loetud allikates (paperi kokkuvõte, teade, kataloog) |
| Juurdepääs / litsents | kood ja v1.0 kaalud MIT, ka äriline ja kinnise toote sees kasutamine lubatud teate säilitamisega; 4 checkpointi: koordinaadimüra 0,02 ja 0,10 ångströmi, molekulaarse kontekstiga ja ilma |
| Äpid / kasutus | valgu disain: järjestused etteantud struktuurile, liideste disain (disulfiidsillad, aromaatsed kontaktid, metallikoordinatsioon); väljund FASTA või skoorid CSV-na |
| Huvitav omadus | hiline otsustamine (commit late): ükski jääk ei lukustu enne lõppu, viga saab parandada; teise järgu sampler väheste võrguhindamistega |
| Eesti keel | ei kohaldu sisendile (sisend on struktuur, mitte keel); eesti kasutaja juurdepääs avatud, mõõtmine 0 |
| Staatus | elus, täisartefakt väljas: paper + kood + kaalud + litsents |

Allikad:
https://eit.org/news/eits-molecular-simulations-and-design-team-releases-state-of-art-inverse-folding-model-for-protein-complexes
ja https://arxiv.org/abs/2612.22708v2
ja https://toolome.bio/tools/inverseflow/
(kõik loetud 2026-12-21).

## 1. Uudiste kontroll: uut lipulaeva ei tulnud

**Fakt:** 21.12 pealkirjad on pakkides juba
kaetud: GPT-Ada ja Voyager pakis 253, FineRich
pakis 254, InteraFold-2.1 teade ja SuperSONIC
pakis 255, Gemini Helium ja GPT-Live-1.2
varasemates. Kataloogid nimetavad 21.12
viimaseks release'iks FineRichi ja GPT-Ada.
Uut katmata keelemudelit ei ilmunud; üks
katmata kanal lisandus: GitHub Copilot sai
GPT-Ada privaatbeeta 21.12 valitud Business ja
Enterprise klientidele (teisejärguline kokkuvõte,
algallikas github.blog changelog). See on sama
mudeli teine uks, mitte uus mudel, ja läheb
järjekorda teemana 855.

## 2. Mehhanism: autoregressioon versus voog

**Fakt:** juhtivad inverse folding mudelid
(LigandMPNN ja sugulased) valivad jääke
autoregressiivselt: sammude arv kasvab koos
järjestuse pikkusega ja varajane valik ei näe
hilisemaid, viga jääb sisse. InverseFlow
formuleerib ülesande pideva flow matchinguna
simpleksil: iga positsiooni aminohappe jaotus
liigub ajas ja kõik positsioonid uuenevad
korraga. Assignment Flow Matchingu kiirus on
kategoorilise denoising posterior'i suletud
vorm, mida õpitakse cross-entropy'ga; sellest
tuleneb teise järgu sampler, mis on täpne
väheste võrguhindamistega. Hindamiste arv
absoluutarvuna loetud allikates puudub.

**Teooria:** see on sama vahetus, mida atlas on
tekstis näinud diffusion- ja looped-mudelite
juures (pakid 88, 124, 160): järjestikune
kirjutamine asendub paralleelse täpsustamisega,
kus iga token jääb lõpuni muudetavaks. Valgu
juures on vahetus puhtam mõõta, sest väljundi
õigsusel on füüsikaline kontroll: kas
järjestus voldib tagasi samasse struktuuri
(refolding rate). Tekstis sellist ühtset
tagasivolditavuse mõõdikut ei ole; kohtunikud
ja benchmarkid täidavad selle koha halvasti
(pakk 106).

## 3. Numbrid: vahemik, mitte punkt

**Fakt:** FoldBench 1172 valgu kompleksi
liidest, sobitatud mitmekesisuse (matched
diversity) juures, autorite mõõtmisel:
järjestuse taastamine (native sequence
recovery) +1,6 kuni +2,3 protsendipunkti ja
ennustatud refolding rate +1,2 kuni +5,3
punkti LigandMPNN-i vastu, genereerimine
kolmandiku GPU ajaga. Arvutusena on see
66,7 protsenti vähem GPU aega ehk umbes 3x
läbilase sama riistvara peal, kui muud kulud
ei domineeri.

**Fakt:** kolm piirangut kuuluvad numbrite
kõrvale. Esiteks on võit vahemik, mitte punkt:
vahemiku laius on arvutusena 0,7 punkti
taastamisel ja 4,1 punkti refoldingul, mis
tähendab, et tulemus sõltub mitmekesisuse
seadistusest ja refolding on seadistusele
tundlikum. Teiseks on refolding ennustatud,
mitte laboris mõõdetud: teine mudel hindab,
kas järjestus voldib. Kolmandaks sõltumatut
kordust ei ole ja absoluutseid skoore
(teade ja kokkuvõte) ei anta, ainult vahed
LigandMPNN-i vastu. Register kirjutab seega:
vahe autorite mõõtmisel, absoluutne tase
teadmata.

**Tõenäoline:** liideste rõhk ei ole juhuslik.
Kompleksi liides on koht, kus järjestus peab
sobima kahe struktuuri ja võimaliku ligandiga
korraga; autoregressiivne valik lukustab ühe
poole enne teise nägemist. Paralleelne voog
näeb kogu liidest igal sammul. See seletab,
miks võit on mõõdetud just 1172 liidesel,
mitte üksikahelatel, ja miks teade toob esile
disulfiidsillad, aromaatsed kontaktid ja
metallikoordinatsiooni. Üksikahela number
loetud allikates puudub.

## 4. Release'i vorm: täiskomplekt

**Fakt:** ajatelg on paber enne teadet:
v1 14.12, v2 ja kood koos kaaludega 16.12,
EIT teade 21.12, arvutusena 5 päeva pärast
artefakti ja 7 päeva pärast paperit. Kaalud
on 4 checkpointi kahemõõtmelise ruuduna:
koordinaadimüra 0,02 ja 0,10 ångströmi
korda molekulaarne kontekst sees või väljas.
Litsents MIT nii koodile kui kaaludele,
kataloogi kontroll 21.12, GitHubi tärne 2
kataloogi loendusel samal kuupäeval.

**Teooria:** kõrvuta pakiga 255. InteraFold2
ja SuperSONIC olid raport ilma artefaktita;
InverseFlow on artefakt enne teadet ja litsents
ilma värava, käibepiiri ja territooriumita.
Detsembri loendus release'i vormi järgi
(pakk 255 teema) saab siit puhtaima rea:
teade, paper, kood, kaalud ja litsents kõik
olemas, igaühel oma kuupäev. Samal ajal on
parameetrite arv avaldamata: avatus ei tähenda
täielikku kaarti. Register hoiab mõlemat:
artefakti vorm täis, spetsifikatsioon poolik.

**Fakt:** EIT teade nimetab kõrval ka
co-folding mudelit Stardust, mis võitis
OpenBind Blind Challenge'i; kaalude, litsentsi
ja paperi seis loetud teates puudub. See on
järjekorra teema 854, mitte selle paki kaart.

## 5. Eesti nurk ja loendus

**Fakt:** sisend on struktuur, mitte keel,
seega eesti keele küsimus ei kohaldu.
Kasutaja juurdepääs on avatud MIT tingimustel
ilma konto ja väravata, mis on Eesti
teadlasele praktiline erinevus pakist 255:
InteraFoldi kasutus käib partneri pinna kaudu,
InverseFlow'i saab alla laadida ja kohalikult
käivitada. Kohaliku käivitamise riistvaranõue
loetud allikates puudub.

Loendus meetodiga: 1 katmata mudel, kaalud
1/1, kood 1/1, litsents nimetatud 1/1,
sõltumatu skoor 0/1, absoluutne skoor 0/1,
parameetrid 0/1, eesti mõõtmine ei kohaldu.
Uudiste kontroll: uut katmata lipulaeva
21.12 ei ilmunud, GPT-Ada Copiloti uks
järjekorda 855.

## Järjekorda lisatud

853. InverseFlow sõltumatu kordus: FoldBench
1172 liidest samal mitmekesisusel, absoluutsed
taastamise ja refolding skoorid LigandMPNN-i
kõrvale, hindamiste arv ja GPU aeg absoluutsena,
üksikahela number (pakk 256).
854. EIT Stardust co-folding kaart algallikast:
OpenBind Blind Challenge võit, paper, kaalud ja
litsents, võrdlus InteraFold2 ja Protenix-v2
pakist 255 (21.12.2026 uudised, pakk 256).
855. GPT-Ada GitHub Copiloti privaatbeeta
21.12: millised kliendid, milline mudeli
versioon ja hind, kas Voyageri värav ja
Copiloti uks on sama juurdepääs või kaks eri
tingimust (21.12.2026 uudised, pakk 256,
ühendab pakid 70 ja 253).
