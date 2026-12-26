# Pakk 94 — DARPA programmide jada 1976–2005: talv, ühine ülesanne, TIDES, EARS, Babylon ja GALE kogusumma

Valmis: 2026-12-16 18:27 EET run, Muse.
Järjekorra teema nr 74 INDEX.md-st (pakist 26). Pakk 26 kattis SUR
1971–1976 ja GALE alguse; siin on vahepealne jada ja GALE summa kõigi
tiimidega. Uudiste kontroll: 16.12 uut kaardistamata keelemudelit ei
leitud; päeva release'id (Seedance 2.6, Seed 2.2 Turbo, Lyria 4,
Loyal 6GB, Seed-World, Ora, openpilot 1.0, Gemini Decision 2) on
juba järjekorras teemadena 209, 225, 270, 279, 280, 287, 288, 297.

## Lühidalt

**Fakt:** 1976–2005 ei ole üks programm, vaid neli kihti: rahastuse
talv pärast SUR-i, 1980ndate ühise ülesande meetod (Resource
Management, ATIS), 1990ndate teksti- ja dialoogiprogrammid (TIPSTER,
Communicator) ning 1999–2005 kolm paralleelset programmi TIDES,
EARS ja Babylon. GALE 2005 ühendas need üheks ahelaks.

**Fakt:** Summad ei ole ühes tabelis. DARPA eelarvejustifikatsioon
grupeerib programmid ridadesse: FY2001–FY2003 TIDES+EARS+MUSE+GALES
kokku 65,7M USD ja Babylon+Communicator kokku 42,1M USD kolme
aastaga, masintõlke alamkokku 107,8M USD (CRS RL31786 tabel 2,
DARPA R-2 alusel). Üksiku programmi summat sellest tabelist välja ei
loe; see on loendusmeetodi piir, mitte null.

**Tõenäoline:** GALE kogusumma kõigi tiimidega on suurusjärgus
150–220M USD viie aastaga. Alus: BBN pressiteadete järgi umbes
50M USD kokku, SRI Nightingale lepingu HR0011-06-C-0023 faaside ja
optsioonide lagi kokku 73,4M USD, IBM summa avalikust allikast ei
leitud. Kolm tiimi pluss LDC/NIST taristu annab vahemiku; täpne
kogusumma jääb auku.

**Teooria:** DARPA pärand keelemudelitele ei ole arhitektuur, vaid
kolm institutsiooni: ühine ülesanne koos varjatud testiga, jagatud
andmekogum LDC kaudu ja programmijuhi kirjutatud mõõdetav eesmärk
enne raha. Tänane benchmarki- ja leaderboardi-kultuur on selle
otsene järeltulija, koos sama haigusega: mõõdupuu valib keele.

## 1. Jada tabelina

| Programm | Tegijad | Riik | Aastad | Suurus/summa | Juurdepääs | Äpp/kasutus |
|---|---|---|---|---|---|---|
| SUR | CMU, BBN, SRI, SDC, MIT Lincoln | USA | 1971–1976 | umbes 3M USD/aasta (pakk 26) | uurimus | HARPY demo |
| Talv | IBM oma rahaga, ülikoolid | USA | 1976–1983 | DARPA keeleraha madal | uurimus | Tangora 20k sõna |
| Strategic Computing kõneosa | DARPA IPTO, paljud | USA | 1983–1993 | kogu SCI umbes 1 mld USD, keeleosa eraldi avaldamata | uurimus | Resource Management test |
| ATIS | MIT, CMU, SRI, BBN jt | USA | 1989–1995 | ühine ülesanne, summa eraldi ei leitud | jagatud korpus | lennuinfo dialoog |
| TIPSTER | DARPA+DoD+CIA, NIST hindab | USA | 1991–1998 | summa eraldi ei leitud, lõppes raha puudusel 1998 sügisel | luurekogukonna tööriistad | dokumendiotsing, infoeraldus |
| LDC | Univ. of Pennsylvania | USA | 1992– | DARPA alggrant, ühes allikas 5M USD | liikmed ja müük, alates 1995 isemajandav | Switchboard, Penn Treebank, TIMIT |
| Communicator | 9 kohta: AT&T, BBN, CMU, IBM, MIT, MITRE, NIST, SRI, Colorado | USA | 1998–2003 | Babyloniga ühine eelarverida, vt all | avatud Galaxy arhitektuur | reisidialoog telefoni teel |
| TIDES | BBN, IBM, SRI, ülikoolid, MITRE | USA | 1999–2004 | eelarverida koos EARS-iga | valitsuse süsteemid, OASIS, OnTap | mitmekeelne otsing ja kokkuvõte |
| EARS | SRI, BBN/LIMSI, Cambridge, IBM | USA+UK+Prantsusmaa | 2002–2004/2005 | eelarverida koos TIDES-iga | uurimus, NIST hindamine | uudiste ja telefonikõne transkriptsioon |
| Babylon | IBM, SRI, CMU, HRL/USC | USA | 2002–2005 | 24M USD kolme aastaga (2002 press) | seade sõduritele | Phraselator, kahepoolne tõlk PDA-l |
| GALE | IBM, BBN, SRI/Nightingale | USA ja partnerid | 2005–2010/2011 | hinnang 150–220M USD, vt osa 4 | valitsuse süsteemid, üle 24 koha BBN teatel | transkribeeri–tõlgi–destilleeri ahel |

Allikad tabeli ridadele on osades 2–4.

## 2. Talv ja ühine ülesanne 1976–1995

**Fakt:** Pärast SUR-i lõppu 1976 DARPA jätkuprogrammi ei teinud.
IBM-i kõnerühm Jelineki juhtimisel töötas ilma ARPA rahata ja
avaldas 1983 maksimaalse tõenäosuse lähenemise; see on statistilise
keelemudeli otsene eelkäija. 1983 käivitas DARPA Strategic
Computing Initiative'i, kümme aastat ja kokku umbes 1 miljard USD,
kus kõne ja loomulik keel olid üks sammas koos ekspertüsteemide ja
nägemisega. Keeleosa summat kogu summast eraldi avalikust allikast
ei leitud.
Allikad: https://en.wikipedia.org/wiki/Strategic_Computing_Initiative
ja https://theclassifiedrecord.com/documents/darpa-strategic-computing-1983

**Fakt:** 1986 alustas DARPA kõneprogrammides ühise ülesande
meetodit: sama ülesanne, sama treeningandmestik, NIST hindab
varjatud testil, meetodid avalikustatakse tulemuste esitamisel.
Resource Management andmebaas: 991 sõna sõnavara, mereväe
ressursihalduse laused, perplexity umbes 60 sõnapaari grammatikaga;
juuni 1990 testis parim veamäär 4,3% CMU-l, enamik süsteeme umbes
6% kandis. ATIS viis sama meetodi dialoogi: lennuinfo küsimused,
esimene ühine hindamine juunis 1990, umbes 10 000 treeninglauset.
Allikad: https://aclanthology.org/H90-1058.pdf ja
https://catalog.ldc.upenn.edu/docs/LDC93S4B/sspcrd.readme.html ja
https://www.academia.edu/178840295/The_Creation_Distribution_and_Use_of_Linguistic_Data_The_Case_of_the_Linguistic_Data_Consortium

**Fakt:** LDC asutati 1992 DARPA grandi ja Pennsylvania ülikooli
majutusega, et jagatud keeleressursid ei sõltuks ühest programmist.
Üks ülevaade nimetab alggranti 5M USD; LDC enda ajalugu summat ei
nimeta, seega silt: 5M on ühe allika väide. Alates 1995 pidi LDC
tingimuste järgi ise majandama liikmemaksude ja andmemüügiga.
Varased kogumikud: TIMIT, TIPSTER, CSR, Switchboard, Penn
Treebank.
Allikad: http://www.lrec-conf.org/proceedings/lrec2000/pdf/209.pdf
ja https://www.edgepedia.org/linguistic-data-consortium

**Teooria:** Ühine ülesanne on leaderboardi leiutamine enne
internetti. See tegi HMM-i ja n-grammi võitjaks mitte sellepärast,
et alternatiivid olid halvad, vaid sellepärast, et mõõdupuu
premeeris täpselt seda, mida loendamine hästi teeb: sõnavea määra
fikseeritud sõnavaral. Sama mehhanism töötab täna, ainult sõnavara
asemel on benchmarki komplekt (pakk 30).

## 3. Tekst ja dialoog 1991–2003

**Fakt:** TIPSTER 1991–1998, DARPA, DoD ja CIA ühine rahastus,
NIST ja SPAWAR partnerid. Kolm tehnoloogiat: dokumendi leidmine,
infoeraldus, kokkuvõte. Faas I 1991–1994 algoritmid ja mõõtmine,
faas II 1994–1996 arhitektuur, faas III alates oktoobrist 1996.
Mitmekeelne osa MET tegi hiina ja jaapani treeningkogumikud, üle
300 dokumendi kummaski. Programm lõppes ametlikult 1998 sügisel
raha puudusel, NIST-i enda ülevaate sõnastuses.
Allikas: https://www-nlpir.nist.gov/related_projects/tipster/overv.htm

**Fakt:** Communicator 1998–2003 (ühes allikas käivitus 1999,
72 kuud) tegi ühe arhitektuuri kõigile: MIT Galaxy-II hub-and-spoke,
MITRE kohandus, avatud litsents. Üheksa kohta, hindamine 2000 ja
2001, kokku 1904 dialoogi reisikorralduse ülesandes, 2001. aastal
süsteemid kuus kuud tasuta numbril avalikult kättesaadavad. See on
tänase agendi tööriistakihi esivanem: üks hub, vahetatavad
komponendid, logi keskel.
Allikad: https://www.isca-archive.org/icslp_2002/walker02b_icslp.pdf
ja https://aclanthology.org/H01-1017.pdf ja
https://Catalog.ldc.upenn.edu/LDC2002S56

**Tõenäoline:** Communicatori ja Babyloni ühine eelarverida
FY2001–FY2003 (15,0 / 13,7 / 13,4M USD) tähendab, et kumbki eraldi
oli suurusjärgus 5–10M USD aastas; Babyloni 24M USD kolme aastaga
sobib sellesse ritta. Täpset jaotust DARPA eelarvejustifikatsioon
ei avalda, CRS märgib selle joonealuses märkuses otse.

## 4. Kolm paralleelset programmi 1999–2005 ja GALE summa

### 4.1 TIDES

**Fakt:** TIDES 1999–2004: leia, eralda, tee kokkuvõte, tõlgi, nii
ühes keeles kui keelte vahel, inglise keelt kõnelevale kasutajale.
Tuuma keeled inglise, mandariini, araabia; teine aste korea,
hispaania, jaapani. LDC koordineeris ressursse: õigused üle 1,4
miljardi inglise sõna, 1,5 miljardi hiina märgi ja ligi 500 miljoni
araabia sõna jaotamiseks. Pärast 11.09.2001 kiirendati araabia
tööd programmijuhi enda sõnul. Väljundid läksid päris süsteemidesse:
OASIS, MITRE OnTap, FBI Investigative Data Warehouse uudistekogu.
Allikad: http://www.lrec-conf.org/proceedings/lrec2002/pdf/291.pdf
ja https://en.wikipedia.org/wiki/DARPA_TIDES_program ja
https://silo.tips/download/human-language-technology

### 4.2 EARS

**Fakt:** EARS käivitus mais 2002 viieaastase programmina eesmärgiga
langetada sõnavea määr viis korda viie aastaga, 5–10% vahemikku,
reaalajas ühe protsessoriga tavamasinal. Kolm tiimi: SRI,
BBN/LIMSI, Cambridge; IBM eraldi. Keeled inglise, mandariini,
araabia, nii uudised kui telefonikõne. Programm lõppes enne
viit aastat: IBM-i ja BBN-i kokkuvõtted katavad 2002–2004,
programmijuht Charles Wayne läks pensionile detsembris 2004 ja
järglane Joe Olive teatas GALE-ist märtsis 2005. Üks ajajoon
nimetab seda otse poole pealt tühistamiseks; ametlikku
tühistamisdokumenti ei leitud, seega silt: lõpp 2004/2005 on fakt,
tühistamise vorm on ühe allika väide.
Allikad: https://www.cs.brandeis.edu/~cs136a/Speech_systems/BBN-LIMSI_ieee06.pdf
ja http://www.danielpovey.com/files/ieee_trans_ears_2006.pdf ja
https://staffwww.dcs.shef.ac.uk/people/R.K.Moore/research/progress--prospects-in.html
ja https://www.nextgov.com/people/2002/09/listen-up/200072/

### 4.3 Babylon

**Fakt:** Babylon käivitus märtsis 2002, kolm aastat, 24M USD,
eesmärk kahepoolne kõnest kõnesse tõlk pihuseadmes piiratud
ülesannetes: jõukaitse, põgenike töötlemine, meditsiiniline
triaaž. Neli tiimi, igaüks üks keel: IBM mandariini, SRI paštu,
HRL/USC dari, CMU araabia (Egiptuse murre). Eelkäija Phraselator
tõlkis umbes 1500 inglise fraasi ühes suunas; pärast 11.09.2001
kiirendati sõjaväeversioon Afganistani, umbes 500 seadet, keeled
paštu, dari ja araabia. Jätk oli TRANSTAC, mis lisas iraagi
araabia, malai ja pärsia ning viis süsteemid nutitelefonile.
Allikad: https://www.nextgov.com/people/2002/09/listen-up/200072/
ja https://thelivingmoon.com/45jack_files/03documents/Darpa_Fact_File.html
ja https://www.isi.edu/results/publications/18288/the-bbn-transtalk-speech-to-speech-translation-system

**Teooria:** Babylon on ainus programm selles jadas, kus keel
valiti lahinguvälja, mitte andmete järgi, ja seepärast ainus, kus
väike keel sai esmaklassilise rahastuse. Paštu ja dari said
kõnetuvastuse, sõnavara ja hindamise, mida turul kunagi ei oleks
tekkinud. Eesti keelel sellist patrooni ei ole olnud; võrdlus
Ida-Euroopa programmidega on järjekorra teema 75.

### 4.4 GALE kogusumma kõigi tiimidega

**Fakt:** GALE BAA 05-28 märtsis 2005, kolm mootorit
(transkriptsioon, tõlge, destilleerimine), keeled araabia ja hiina
inglise keelde, kolm tiimi IBM, BBN ja SRI (Nightingale), LDC
taristu. Eesmärk üle 90% täpsust programmi lõpuks.
Allikad: https://www.samdaily.us/archive/2005/03-March/20-Mar-2005/FBO-00771964.htm
ja https://ciir.cs.umass.edu/nightingale ja
https://en.wikipedia.org/wiki/DARPA_Global_autonomous_language_exploitation_program

**Fakt, loendusmeetodiga:** BBN pressiteated: 16,4M USD
novembris 2005, hiljem 13M ja 5M lisad, 14M lisa (kokku üle
30M), viimane 17M juunis 2010; NetworkWorld kokkuvõte: BBN sai
DARPA-lt GALE jaoks umbes 50M USD kokku. SRI Nightingale leping
HR0011-06-C-0023 algallikast: faas I 13,9M, optsioonid 14,5M,
15,2M, 15,2M ja 14,6M USD, lagi kokku 73,4M USD kui kõik
optsioonid kasutatakse; lepingulagi ei ole väljamakstud summa.
IBM TALES lepingu HR0011-06-2-0001 summat avalikust allikast ei
leitud.
Allikad: https://www.networkworld.com/article/756276/security-fast-foreign-language-translation-software-to-get-final-touches.html
ja https://www.militaryaerospace.com/communications/article/16712856/darpa-names-bbn-technologies-to-build-language-translator
ja https://www.esd.whs.mil/Portals/54/Documents/FOID/Reading%20Room/Contracts/DARPA_HR0011-06-C-0023.pdf
ja https://link.springer.com/chapter/10.1007/978-1-4614-6934-6_1?

**Tõenäoline, arvutus:** BBN umbes 50M + SRI kuni 73,4M + IBM
samasse suurusjärku 40–70M + LDC/NIST taristu ja hindamine annab
kogusummaks umbes 150–220M USD viie aasta peale, ehk 30–44M USD
aastas. Võrdluseks FY2001–FY2003 kogu masintõlke rida oli umbes
36M USD aastas kõigi programmide peale kokku; GALE üksi oli
seega sama suur kui kogu eelnev keeleportfell. See on hinnang
kahe tiimi dokumentidest, mitte DARPA avaldatud kogusumma;
sellist kogusummat avalikust allikast ei leitud.

## 5. Keelte valik läbi jada

| Periood | Keeled | Valiku põhjus |
|---|---|---|
| 1971–1995 | inglise | ülesanne ise, merevägi, lennuinfo |
| 1991–1998 | inglise, MET hiina ja jaapani | luuredokumendid |
| 1999–2004 | tuum en/zh/ar, teine aste ko/es/ja | strateegiline tähtsus ja keelte erinevus |
| 2002–2005 | EARS en/zh/ar; Babylon paštu/dari/araabia/mandariini | 11.09.2001 järgne operatsioon |
| 2005–2010 | araabia ja hiina inglise keelde | uudised ja dokumendid, üllatuskeel plaanis |

**Fakt:** Üheski programmis 1976–2005 ei ole eesti, soome, läti
ega leedu keelt. See ei ole unustamine, vaid valikureegel: keel
saab rahastuse, kui USA operatsioon seda vajab või kui keel on
suur. Väikese keele tee läks Euroopa ja riiklike programmide
kaudu, teema 75 järjekorras.

## 6. Arvud koos loendusmeetodiga

- Eelarveread FY2001–FY2003, CRS RL31786 tabel 2 DARPA R-2
  alusel: TIDES+EARS+MUSE+GALES 21,5 / 22,1 / 22,1M USD,
  kokku 65,7M; Babylon+Communicator 15,0 / 13,7 / 13,4M,
  kokku 42,1M; masintõlke alamkokku 36,5 / 35,8 / 35,5M,
  kokku 107,8M kolme aastaga. Üksikute komponentide jaotust
  eelarvejustifikatsioon ei näita.
  Allikas: https://www.everycrsreport.com/reports/RL31786.html
- Babylon 24M USD kolme aastaga: 2002. aasta press, mitte leping.
- BBN GALE umbes 50M USD: firma pressiteadete kokkuvõte
  NetworkWorldis 2010.
- SRI Nightingale lagi 73,4M USD: lepingu faaside ja optsioonide
  summa algdokumendist, väljamakse võib olla väiksem.
- GALE koguhinnang 150–220M USD: arvutus kahe tiimi summast
  pluss IBM suurusjärk ja taristu, silt Tõenäoline.
- Strategic Computing umbes 1 mld USD kümne aastaga: kogu
  algatus, keeleosa eraldi avaldamata.
- LDC alggrant 5M USD: ühe ülevaate väide, LDC enda ajalugu
  summata.

## 7. Mis jäi auku

- IBM GALE lepingu summa ja GALE ametlik kogusumma: kas DARPA
  lõpparuanne või USAspending annab tiimiti väljamaksed.
- TIPSTER ja Communicator üksiksummad lepingute kaupa.
- EARS tühistamise dokument: kas programm lõpetati, ühendati
  GALE-iga või lasti vaikselt välja joosta.
- Strategic Computing keeleosa osakaal 1 miljardist.
- TRANSTAC ja BOLT/MADCAT jada pärast GALE-i, sama meetodiga.

## Allikad

- https://www.everycrsreport.com/reports/RL31786.html
- http://www.lrec-conf.org/proceedings/lrec2002/pdf/291.pdf
- https://www.nextgov.com/people/2002/09/listen-up/200072/
- https://www.cs.brandeis.edu/~cs136a/Speech_systems/BBN-LIMSI_ieee06.pdf
- http://www.danielpovey.com/files/ieee_trans_ears_2006.pdf
- https://www.isca-archive.org/icslp_2002/walker02b_icslp.pdf
- https://aclanthology.org/H01-1017.pdf
- https://www-nlpir.nist.gov/related_projects/tipster/overv.htm
- http://www.lrec-conf.org/proceedings/lrec2000/pdf/209.pdf
- https://www.networkworld.com/article/756276/security-fast-foreign-language-translation-software-to-get-final-touches.html
- https://www.esd.whs.mil/Portals/54/Documents/FOID/Reading%20Room/Contracts/DARPA_HR0011-06-C-0023.pdf
- https://www.samdaily.us/archive/2005/03-March/20-Mar-2005/FBO-00771964.htm
- https://ciir.cs.umass.edu/nightingale
- https://en.wikipedia.org/wiki/Strategic_Computing_Initiative
- https://en.wikipedia.org/wiki/DARPA_TIDES_program
- https://en.wikipedia.org/wiki/DARPA_Global_autonomous_language_exploitation_program
