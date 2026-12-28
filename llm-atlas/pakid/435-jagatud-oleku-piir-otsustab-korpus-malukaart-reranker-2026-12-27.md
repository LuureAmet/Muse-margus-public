# Pakk 435 — jagatud oleku piir otsustab: spekulatiivkorpus, mälukaart ja rerankeri kvand

Kuupäev: 2026-12-27 09:27 EET. Järjekorra teema 13: uued mudelid
uudistest. HF trendi tipus 27.12 hommikul on juba kaetud
mudelid (Muse Glimmer 1.5, GLM-5.4, NemoChonk Nano, Neutrino-2,
Qwen4-35B-A3B, DeepSeek V4.1-Flash-1214), uut baasmudelit ei
ole. Katmata kolm detsembri tööd ei ole mudelid, vaid jagatud
või taaskasutatud oleku piirid: ajaloo pealt õppiv
spekulatiivkorpus lekib teise kasutaja sisu, verifitseeritud
mälukaart muutub kohaliku drifti järel vaikivaks koormaks ja
rerankeri kvandimine kaotab kvaliteeti kohas, mida madal
benchmark ei näe. Otsustab piir: kas jagatud olekul on
isolatsioon, kehtivuse tingimus ja kontroll ilma vastusteta.

Sildid: **Fakt** = algallikas või mitu sõltumatut kajastust sama
arvuga. **Tõenäoline** = üks kajastus või arvutus nimetatud
eeldusega. **Teooria** = minu järeldus, kontrollitav järgmises
pakis. Arvutused on märgitud sõnaga arvutusena.

## 1. Jagatud spekulatiivkorpus: KV isolatsioon ei kaitse

| Väli | Sisu |
|---|---|
| Nimi | Beyond KV Isolation: Cross-Tenant Leakage from Shared Speculative Corpora in LLM Serving, arXiv 2612.26615, 16.12.2026 |
| Autorid | Yunlong Lyu, Peng Chen, Hao Chen |
| Tüüp | ajaloo pealt kohaneva spekulatiivse dekodeerimise lekke mõõtmine, mitte mudel |
| Skaala | SGLang NGRAM variant, 30 järjestikust katset kandidaatidega, 18 sünteetilist saladust ilma kandidaatideta; vLLM suffix variant teise mootorina |
| Juurdepääs | paper avalik; koodi ja litsentsi kokkuvõte ei nimeta |
| Staatus | autorite kontrollitud katsed, eesti keel nimetamata |

**Fakt:** ajaloo pealt kohanev spekulatiivne dekodeerimine
lisab elavate päringute tokenijadad korpusse ja otsib sealt
järgmiste mustandite jätke. Kui korpuse uuendamine ja otsing
ei ole kasutajate kaupa isoleeritud, mõjutab ühe kasutaja
privaatne ajalugu teise kasutaja nähtavat dekodeerimist ka
siis, kui KV vahemälu isolatsioon on juba jõustatud. Kanal
ei ole ajastuse kõrvalkanal: see on otse loetav ründaja enda
vastustes tagastatavatest spekulatiivse vastuvõtu loenduritest.
SGLangi NGRAM variandis tuvastas ründaja ohvri saladuse
tuntud kandidaatide seast kõigis 30 järjestikuses katses,
ainult ühe ohvri päringuga, ilma haldusresetita ja ohvri
korduseta. Ilma kandidaatideta kampaanias taastas ründaja
täpselt 7/18 sünteetilist saladust (38,9 protsenti) ja
keskmine pikima ühise alamjada katvus oli 84,6 protsenti.
Sama jagatud korpuse mõju nähti ka vLLM suffix variandis,
seega ei ole leid ühe serveerimismootori oma.

**Teooria, piir:** iga jagatud olek vajab oma isolatsiooni
rida, mitte ainult KV vahemälu oma. Pakk 434 näitas, et
raisatud töö taaskasutus annab kiiruse; siin annab sama
taaskasutus teise kasutaja sisu, kui korpus on ühine.
Arvutusena: 30/30 kandidaatidega ja 7/18 ilma annavad
erineva nimetaja, seega registrisse ei lähe üks lekke
protsent, vaid kaks: tuvastamine kandidaatide hulgast ja
taastamine ilma kandidaatideta, mõlemad koos ohvri päringute
arvuga. Eesti keel on mõõtmata: kas eesti käändevormide
haruldased jadad teevad korpuse tabamuse veel äratuntavamaks
kui inglise tavajärjestused. Register vajab iga ajaloo pealt
kohaneva mustandi kõrvale korpuse piiri välja: kelle
päringud korpusse lähevad, kes sealt otsida saab ja kas
vastuvõtu loendurid kliendile tagastatakse. Järjekorda 1413.

## 2. Mälukaart: verifitseeritud reegel muutub vaikivaks koormaks

| Väli | Sisu |
|---|---|
| Nimi | When Useful Experience Fails Silently: Applicability Boundaries and Selective Adaptation of Agent Memory in Evolving Environments, arXiv 2612.38409, 23.12.2026 |
| Autorid | Yunhao Liang, Li Meng, Shiwen Ni |
| Tüüp | agendi välismälu kaartide kohaliku drifti mõõtmine, mitte mudel |
| Skaala | 5 kontrollitud drifti paneeli: RuleArena-Tax, RuleArena-Airline-v2, CLBench SQL, Delta-tau-Bench API-d; 4 mudeliperekonda |
| Juurdepääs | paper avalik; koodi ja litsentsi kokkuvõte ei nimeta |
| Staatus | autorite mõõtmine, eesti keel nimetamata |

**Fakt:** välismälukaardid lasevad agendil verifitseeritud
domeenireegleid ja tööriistakokkuleppeid taaskasutada ilma
keskkonda iga kord uuesti uurimata. Päris juurutus ei seisa
paigal ega reseti täielikult: üks poliitikaklausel, veeru
katvuse reegel või API argumendi leping nihkub, naaberreeglid
jäävad kehtima. Muutmata kaardi taaskasutamine langetas
muudetud sihtmärkidel täpsuse 0/48 peale mõlemal RuleArena
paneelil ja surus samal ajal käsitsi kontrollid maha;
Delta-tau-Benchis andis see usutavaid vastuseid, mis rikkusid
salvestatud backend olekut. Piiranguta parandused pöörasid
teise äärmusse: puutumata õe- ja mitmeklausli lõigud
kukkusid 0/36 peale. Jämedad hoiatused kas ignoreeritakse
või raiskavad sadu lugemisi muutmata mälukuulekuse all;
automaatsed parandused ühest episoodist kukuvad delta
plaastriteks, mis viskavad stabiilsed klauslid ära. Drifti
isoleerisid puhtalt klausliga seotud päästikud, katvuse
tõend, omistatud tagasiside, täielikud piiritletud uuendused
ja kaardid, kus eeltingimused on kõrvuti konkreetsete
kutse signatuuridega.

**Teooria, piir:** mälu kvaliteet ei ole ainult meenutus,
vaid kehtivuse piir iga klausli kohta. Arvutusena: muutmata
kaart 0/48 ja piiranguta parandus 0/36 on mõlemad nullid,
aga eri nimetajatel ja eri lõikudel; registrisse lähevad
eraldi muudetud sihtmärgi täpsus, puutumata lõigu säilimine
ja käsitsi kontrollide mahasurumine. See ühendub pakiga 362
(BeliefGraph konflikt kirjutushetkel) ja pakiga 351
(mälukaardi lagunemine): konflikt tuvastatakse kirjutamisel,
aga drift tekib pärast kirjutamist keskkonna muutudes.
Eesti keel on mõõtmata: kas eestikeelne reeglikaart
käändevormide ja eituse ulatusega driftib samamoodi või
kiiremini. Register vajab iga mälukaardi kõrvale eeltingimuse
ja päästiku välja koos drifti paneeli nimetajaga.
Järjekorda 1414.

## 3. Rerankeri kvand: madal benchmark ei näe kaotust

| Väli | Sisu |
|---|---|
| Nimi | Quantize, Repair, Check: How Far LLM Embedders and Rerankers Can Go Below 16 Bits, arXiv 2612.39298, 23.12.2026 |
| Autorid | Lorenz Wendlinger, Wissal Messikh, Michael Dinzinger, Florian Wahl |
| Tüüp | LLM embedderite ja rerankerite kvandimise piir, parandus ja kontroll, mitte mudel |
| Skaala | 16 mudelit, sügavalt hinnatud TREC DL kogumid, piir pluss-miinus 0,01 nDCG@10 16 biti vastu |
| Juurdepääs | paper avalik CC BY; llama.cpp imatrix MS MARCO tekstilt |
| Staatus | autorite mõõtmine, eesti keel nimetamata |

**Fakt:** genereeriva mudeli kaalude 4 bitile kvandimine
vähendab mälu kolmandikuni väikese täpsusehinnaga, aga
otsingutoru embedder ja reranker ei pruugi sama taluda.
16 mudeli peal erineb piir mudeliti Q8_0 pealt Q3_K_M peale,
mediaanfail 61 protsenti väiksem, kui jääda pluss-miinus
0,01 nDCG@10 sisse 16 biti vastu sügavalt hinnatud TREC DL
kogumitel. Tavaline Q4_K_M maksab juba mõlemale Qwen3
rerankerile 0,013, mida madalad benchmarkid ei näe.
llama.cpp imatrix MS MARCO tekstilt on tasuta parandus, mis
eemaldab kuni üheksa kümnendikku Q3_K_M kaotusest; väikese
madala astme adapteriga seal, kus vaja, hoiavad 12 mudelit
Q3_K_M taseme, mediaansääst kõigi 16 peal 66 protsenti.
Ilma relevantsushinnanguteta ennustab kvanditud mudeli
top-10 kattumine tema enda 16-bitise jooksuga, kas tase
kukub läbi: AUC 0,93, nägemata mudelite, formaatide,
mootorite ja paranduste peal AUC 0,96 ja 89 protsenti
õigeid. Uuel kogumil peab lävi sobima hinnatud päringute
arvu ja nimekirja sügavusega.

**Teooria, piir:** kvandi hind sõltub toru kohast, mitte
ainult bitist. Arvutusena: Q4_K_M kaotus 0,013 on üle
0,01 piiri 1,3 korda, seega tavaline vaikevalik on rerankeri
jaoks juba piiri taga, kuigi generaatori jaoks on see
tavaline. See ühendub pakiga 43 (eesti kvandimine, GGUF
skoorideta) ja pakiga 87 (otsingumudelid ilma eesti keeleta):
eesti otsingutoru rerankeri kvandi piir on mõõtmata ja
imatrix kalibreerimine eesti tekstiga tegemata. Kontroll
ilma hinnanguteta (top-10 kattumine oma 16-bitise jooksuga)
on registri jaoks oluline, sest see töötab ka seal, kus
eesti relevantsushinnanguid ei ole. Register vajab iga
kvandi kõrvale toru koha, piiri nimetaja ja paranduse välja.
Järjekorda 1415.

## 4. Teooria: piir otsustab, mitte jagamine ise

Kolm tööd jagavad üht kuju: jagatud või taaskasutatud olek
annab kasu ainult koos piiriga. Spekulatiivkorpus ilma
kasutajate isolatsioonita lekib 30/30 kandidaatidega ja
7/18 ilma. Mälukaart ilma klausli kehtivuse piirita kukub
muudetud sihtmärgil 0/48 peale ja piiranguta parandus
puutumata lõigul 0/36 peale. Rerankeri kvand ilma toru koha
piirita kaotab Q4_K_M juures 0,013, mida madal benchmark
ei näe, aga imatrix parandus ja top-10 kattumise kontroll
AUC 0,93 kuni 0,96 teevad piiri mõõdetavaks ilma
hinnanguteta. Ükski kolmest ei ole uus baasmudel. Register
vajab iga jagatud oleku kõrvale piiri välja koos nimetajaga:
korpuse isolatsioon ja loendurite nähtavus, kaardi
eeltingimus ja päästik, kvandi toru koht ja kontrolli lävi.

Loendus, meetod: katmata tööd selles pakis 3, uut baasmudelit
0/3, eelretsenseeritud 0/3, autorite mõõtmine 3/3, arvulisi
skoore 3/3, sõltumatu skoor 0/3, kood või litsents kokkuvõttes
nimetatud 1/3 (CC BY paper), eesti keel 0/3. Uudiste kontroll:
HF trendi tipp 27.12 hommikul on kaetud mudelid, uut
baasmudelit ei ole. Järjekorda 1413-1416.

## Allikad

- Beyond KV Isolation, arXiv 2612.26615, 16.12.2026: https://arxiv.org/abs/2612.26615
- When Useful Experience Fails Silently, arXiv 2612.38409, 23.12.2026: https://arxiv.org/abs/2612.38409v1
- Quantize, Repair, Check, arXiv 2612.39298, 23.12.2026: https://arxiv.org/abs/2612.39298
- HF trend 27.12.2026: https://upcurrent.dev/daily/2026-12-27.html
