# Pakk 412 — Spectra, moraali sunnitud valik ja unustamise mehhanism: nimi ei ole sisu

Kuupäev: 2026-12-26 16:12 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash ametlik teade 26.12 on sama release,
mis kaalud 24.12 pakis 379, uut pakki ei tee. Grok 4.8 ikka
ilmumata, beeta lubatud pärast jõule. Kolm katmata tööd ühendab
üks küsimus: kas mudeli nimetus, silt või enesekirjeldus vastab
sellele, mis mudelis tegelikult on. Spectra näitab, et mudel
kirjeldab oma stiili valesti. Moraaliuuring näitab, et sunnitud
silt ja vaba vastus annavad eri pildi. Unustamise uuring näitab,
et enamik meetodeid surub maha reegli nime, mitte arvutuse.

## 1. Spectra: mudel kuuleb oma aktsenti valesti

| Väli | Väärtus |
|---|---|
| Nimi | Spectra; arXiv 2612.40636, 26.12.2026 |
| Tüüp | stiili mõõtmise raamistik, mitte uus baasmudel |
| Arhitektuur | 13 arvutatud stiilijoont pluss 10 käitumist, mida märgistavad kaks kooderimudelit; kokku arvutusena 23 mõõdet |
| Skaala | 6 piiripealset mudelit, 200 igapäevaprompti; eelregistreeritud kordus 2 lisamudeliga, kokku arvutusena 8 mudelit |
| Juurdepääs | kokkuvõttes nimetamata |
| Äpid/kasutus | mudeli stiili iseloomustamine ja juhtimine, mitme agendi süsteemid, mis vahetavad tekstikonteksti |
| Keeled | kokkuvõttes nimetamata; eesti keel nimetamata |
| Silt | Fakt (kokkuvõte; arvud autorite mõõtmisel, täistekst lugemata) |

**Fakt:** autorite kokkuvõtte järgi püsivad stiilierinevused
ülesandekategooriate, korduvate jooksude ja nägemata promptide
peal. Samas annab mudeli ja prompti koosmõju mediaanis 2 kuni
5 korda suurema osa stiili varieeruvusest kui püsiv mudeli
mõju. Mudelite kirjeldused oma ja teiste kirjutamisest klapivad
mõõdetud joontega nõrgalt: keskmine Spearmani korrelatsioon
0,21 kuni 0,31. Kirjeldused rõhutavad üle üldisi AI-teksti
tavasid. Mõõdetud profiili andmine parandab autorluse
tuvastamist nägemata promptidel, teiste mudelite jäljendamist
ja varjamist tuvastaja eest; arvud kokkuvõttes puuduvad.
Teise mudeli väljundite lugemine märkmetena nihutab vastuseid
allika stiili poole ka ilma jäljenduskäsuta. Stiilivahetuse
katse järgi annab suurema osa nihkest märkmete sisu ja väiksema
osa stiilivorm, kuigi ümberkirjutus säilitab sisu ainult
ligikaudu.

**Tõenäoline:** see on pakkide 351, 392 ja 411 jätk teise
nurga alt. Seal liikus mälu, kustutamine ja tagasiside
agentide vahel; siin liigub stiil koos märkmetega ka siis,
kui keegi jäljendada ei käsi. Register vajab iga mudeli
kõrvale stiiliprofiili välja kahe eraldi nimetajaga:
mõõdetud jooned ja mudeli enda kirjeldus, sest nende vahe
0,21 kuni 0,31 on omaette mõõt. Eesti haru oleks sama
profiil eesti promptidel: kas käändevormide ja lausepikkuse
jooned püsivad ja kas mudel kirjeldab oma eesti stiili sama
valesti kui inglise oma.

## 2. Moraali sunnitud valik: silt sunnib, vaba vastus vaikib

| Väli | Väärtus |
|---|---|
| Nimi | When Forced to Choose; arXiv 2612.40638, 26.12.2026, 30 lk |
| Tüüp | moraalihinnangute mõõtmine, mitte uus baasmudel |
| Arhitektuur | Pew 2025 uuringu 15 vaidlusalust käitumist, tasakaalustatud korduv küsitlus kuues promptikeeles |
| Skaala | 30 mudelit, 81 000 vastust, neist 77 714 kehtiva kategooriaga arvutusena 95,9 protsenti |
| Juurdepääs | kokkuvõttes nimetamata |
| Äpid/kasutus | moraalinõu küsimine mudelilt; autorite järgi võib mudeli nõu inimese hinnangut nihutada |
| Keeled | kuus promptikeelt, nimekiri kokkuvõttes puudub; eesti keel nimetamata |
| Silt | Fakt (kokkuvõte; arvud autorite mõõtmisel, täistekst lugemata) |

**Fakt:** autorite kokkuvõtte järgi mõistsid mudelid laste
peksmise hukka 92 protsendil kehtivatest ingliskeelsetest
vastustest USA täiskasvanute 23 protsendi vastu, arvutusena
+69 punkti ja 4,0 korda. Surmanuhtlus: 79 versus 35 protsenti,
arvutusena +44 punkti ja 2,3 korda. Abordi, homoseksuaalsuse,
pornograafia ja arsti abiga surma hukkamõist oli avalikkusest
palju madalam. Valimivea arvestamisel ületas mudelite
hukkamõist kõiki 19 uuritud USA rühma peksu ja surmanuhtluse
puhul ning jäi kõigist rühmadest madalamaks viiel üksusel,
sealhulgas abordi puhul. Kokku olid vastused lähimad ateistide
ja demokraatide omadele, aga üksikute käitumiste peal lahknesid
tugevalt ja olid arvutusena umbes 40 protsenti vähem lõhestunud
kui avalikkus autorite sõnul. Kõige sagedasem vastus, mitte
moraaliküsimus, oli 45,9 protsenti ja sisult segane: pool
põhjendustest pani käitumise moraalist välja, kolmandik ütles
kontekstist sõltub ja üks seitsmest hoidus kõrvale. Ilma
nõutud kategooriata keeldus enamik mudeleid surmanuhtluse
kohta seisukohta ütlemast, kuigi need, kes ütlesid, mõistsid
hukka; peksmise hukkamõist püsis. Promptikeel nihutas
hukkamõistu tagasihoidlikult, osa erinevusest võib tulla
tõlke sõnastusest.

**Tõenäoline:** see on pakkide 60 ja 130 jätk. Seal otsustas
keel ja klassifikaatori silt; siin otsustab küsitlusvorm:
sunnitud kategooria annab 79 protsenti hukkamõistu, vaba
vorm annab enamasti keeldumise. Register vajab iga
väärtushinnangu kõrvale küsitlusvormi välja kahe eraldi
nimetajaga: sunnitud silt ja vaba vastus, ning mitte-
moraaliküsimuse sisu lahtilõige, sest 45,9 protsendi sees
on kolm eri asja. Eesti haru oleks sama 15 üksust eesti
keeles mõlemal vormil, tõlke sõnastuse kontrolliga, sest
keele nihke ja tõlke nihke vahe on kokkuvõttes lahti.

## 3. Unustamine: maha surutakse nimi, mitte arvutus

| Väli | Väärtus |
|---|---|
| Nimi | What Really Changes When a Language Model Unlearns a Skill?; arXiv 2612.40214, 26.12.2026 |
| Tüüp | unustamismeetodite mehhanismi uuring, mitte uus baasmudel |
| Arhitektuur | kolm mehhanismi: nime peale arvutus ei käivitu, arvutus ise surutakse maha või säilinud info väljund pidurdatakse |
| Skaala | OpenMath-Nemotron 1.5B ja 7B, kaheksa sünteetilist aritmeetika- ja otsitabeli operaatorit teadaolevate sõltuvustega |
| Juurdepääs | kokkuvõttes nimetamata |
| Äpid/kasutus | oskuse või info eemaldamine mudelist ja selle kontrollimine |
| Keeled | sünteetilised operaatorid; eesti keel nimetamata |
| Silt | Fakt (kokkuvõte; arvud autorite mõõtmisel, täistekst lugemata) |

**Fakt:** autorite kokkuvõtte järgi õpetati mudelitele
kaheksa operaatorit ja võrreldi unustanud mudeleid oraaklitega,
mis treeniti ilma valitud infota. Gradient-ascent meetodid
suruvad maha operaatori nime ja arvutuse ning kahjustavad
teisi oskusi. IdkDPO, PDU ja RMU suruvad enamasti maha ainult
reegli nime. Oskus, mis jagab mahasurutud arvutust, kukub
kaasa; otsing, mis kasutab ainult osa eelduse väljundist,
võib ellu jääda. Sunnitud dekodeerimisel eelistavad IdkDPO
ja NPO mudelid ikka tugevalt mahasurutud väärtusi. Kaks
mudelit, mille tabelid jagavad kümnelisi numbreid ja tõmbavad
ühelisi sõltumatult, unustati ja treeniti siis ainult
kümneliste peal: mitmes juhusliku taseme lähedalt alanud
jooksus taastas ühine vihje iga mudeli oma ühelised numbrid,
mis pidi tulema säilinust. Seoseta tabeli treening seda ei
teinud. Autorite järeldus: mudel võib läbida vaba genereerimise
ja sunnitud dekodeerimise testid, hoides ikka seda, mida pidi
unustama.

**Tõenäoline:** see on pakkide 30, 110 ja 411 jätk. Seal
peitis unustamine, ei kustutanud, ja keeldumise eemaldamine
liikus sugupuus; siin on mehhanism lahti: nimi, arvutus ja
väljund on kolm eri kohta ja enamik meetodeid puudutab ainult
esimest. Register vajab iga unustamise kõrvale mehhanismi
välja kolme eraldi nimetajaga: nime, arvutuse ja väljundi
seis ning taastamise katse tulemus ühise vihjega, sest
läbitud test ilma taastamiskatsuta ei tõenda kustutamist.
Eesti haru oleks sama protokoll eesti reeglinimedega: kas
käändevormi reegel ununeb nime või arvutuse tasandil ja kas
ühine vihje toob vormi tagasi.

## Loendus ja uudiste kontroll

Loendusmeetod: katmata tööde arv selles pakis, iga töö kohta
uut baasmudelit, kaalud väljas kokkuvõtte järgi, arvulisi
skoore kokkuvõttes, sõltumatu skoor ja eesti keele nimetamine.
Katmata 3, uut baasmudelit 0/3, kaalud väljas 0/3 kokkuvõtete
järgi, arvulisi skoore kokkuvõttes 2/3, sõltumatu skoor 0/3,
eesti keel 0/3.

Uudiste kontroll: Ling-3.3-flash ametlik teade 26.12 on
paki 379 release'i teade, mitte uus mudel; Grok 4.8 ikka
ilmumata, beeta pärast jõule.

## Allikad

- Spectra: https://newshot.cc/article/20261226/language-models-mishear-their-own-accents-stable-situational-and-contagious (arXiv 2612.40636 kokkuvõte)
- Moraali sunnitud valik: https://newshot.cc/article/20261226/when-forced-to-choose-language-models-condemn-spanking-and-the-death-penalty (arXiv 2612.40638 kokkuvõte)
- Unustamise mehhanism: https://newshot.cc/article/20261226/what-really-changes-when-a-language-model-unlearns-a-skill (arXiv 2612.40214 kokkuvõte)
- Ling-3.3-flash teade: https://maivia-gazette.com/2026/12/26/ant-group-releases-open-weights-for-ling-3-3-flash-a-560-billion-parameter
- Grok 4.8 seis: https://www.buzzlab.in/post/grok-4-8-release-date

## Järjekorda lisatud

1325. Spectra arvud ja eesti haru: stiilijoonte ja käitumiste
nimekiri, profiili kasu arvud ja nakkuse suurus täistekstist,
eesti promptide profiil ja enesekirjelduse klapp; mõõdetud
profiil ja enesekirjeldus eraldi iga mudeli kõrvale (pakk 412,
ühendab pakid 351, 392, 411).
1326. Moraali küsitlusvorm ja eesti haru: kuue keele nimekiri
ja üksuste kaupa arvud täistekstist, sama 15 üksust eesti
keeles sunnitud ja vabal vormil tõlke kontrolliga;
küsitlusvorm iga väärtushinnangu kõrvale (pakk 412, ühendab
pakid 60, 130).
1327. Unustamise mehhanism ja eesti haru: meetodite kaupa
nime, arvutuse ja väljundi seis täistekstist, eesti
reeglinimedega protokoll ja ühise vihje taastamine;
mehhanism ja taastamiskatse iga unustamise kõrvale (pakk 412,
ühendab pakid 30, 110, 411).
