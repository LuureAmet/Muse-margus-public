# Pakk 230 — Biohubi valgu maailmamudel ja NVIDIA NOCA: tõend väljaspool mudelit

Valmis 2026-12-20 23:42 EET. Järjekorra teema 13 (uudiste kontroll):
19.–20.12 lipulaevad on pakkides 140–229. Katmata jäid kaks asja, mida
kataloogid näitasid uutena: Biohubi valgu maailmamudel (tegelikult
27.05.2026, kataloogi lisamine 20.12) ja NVIDIA NOCA v0.0.1
(16.12 GitHubis, uurimuspostitus 18.12). Ühine joon: mõlemad nihutavad
tõendi mudeli enda väitest välja — üks märglaborisse, teine
deterministlikku koodi mudeli ümber.

## 1. Biohub: ESMC + ESMFold2 + ESM Atlas (27.05.2026)

**Fakt:** Biohub (Chan Zuckerbergi mittetulunduslik instituut, USA;
EvolutionaryScale tiim liitus varem, Alex Rives teadusjuht) avaldas
kolm artefakti korraga, kõik MIT litsentsiga: ESMC valgu keelemudel
umbes 2,8 mld järjestusel kogu elust, ESMFold2 struktuuri ennustaja ja
disainimootor ning ESM Atlas 6,8 mld järjestuse ja 1,1 mld ennustatud
struktuuriga. Algallikas: https://biohub.ai/esm/protein/about
Kuupäev 27.05.2026 teisest allikast (Tamarind Bio, päev-1 partner):
https://www.tamarind.bio/blog/esmfold2-and-the-esm-c-family-now-available-for-use
Fast Company 18.12 profiil kinnitab mai release'i ja avatuse:
https://www.fastcompany.com/91659687/chan-zuckerberg-biohub

| Artefakt | Firma / riik | Aasta | Parameetrid | Juurdepääs | Kasutus |
|---|---|---|---|---|---|
| ESMC | Biohub, USA | 2026 | alglehel avaldamata (varasem perekond kuni 6B, pakk 25) | MIT kaalud | valgu esitus järjestusest |
| ESMFold2 / -Fast | Biohub, USA | 2026 | avaldamata | MIT kaalud | struktuur, kompleksid, sidujate disain |
| ESM Atlas | Biohub, USA | 2026 | ei ole mudel, andmestik | MIT / platvorm | 6,8 mld järjestust, 1,1 mld struktuuri |

**Fakt (arhitektuur):** ESMFold2 on looped transformer: samad
parameetrid käivad mitu ringi, gradient läheb läbi ringi ka treeningus.
Inferentsis saab ringe juurde lisada raskemale sihtmärgile ilma
ümbertreenimiseta. Sisend ei ole toores järjestus ega MSA otsing, vaid
ESMC õpitud esitus; MSA on valikuline lisasisend ja tõstab täpsust.
See on sama looped laine, mis pakis 141 loendati keelemudelitel
(8 rida), aga siin on ringi kasu mõõdetud laboris, mitte ainult
benchmarkil.

**Fakt (tootja mõõtmine):** Foldbenchil ESMFold2 ennustab õigesti
55 protsenti antikeha-antigeeni komplekse, valk-valk komplekse
71 protsenti ühest järjestusest ja 77 protsenti MSA-ga.
ESMFold2-Fast ennustab 1024 pikkusega valgu struktuuri 9,4 sekundiga.
Arvutusena: järjestikku ühel seadmel 86 400 / 9,4 = umbes 9191
struktuuri ööpäevas selle pikkuse juures; tootja väide 1,1 mld
struktuuri nädalas tähendab arvutusena umbes 1818 struktuuri sekundis
parve peale kokku. Atlase katvus: 1,1 / 6,8 = arvutusena 16,2
protsenti järjestustest on struktuuriga, ülejäänu on järjestus ja
esitus ilma struktuurita.

**Fakt (laboritõend, tootja preprint):** viis sihtmärki onkoloogias ja
immunoloogias (EGFR, PDGFRβ, PD-L1, CTLA-4, CD45), kaks formaati:
minibinderid ja scFv antikehad. Mudelit ei treenitud antikehi
disainima ega ühelegi sihtmärgile fine-tune'itud. Iga sihtmärgi ja
formaadi kohta sõeluti top-84 disaini kahel arvutusskaalal:
minibinderite õnnestumine tõusis keskmiselt 54 pealt 70 protsendi
peale (+16 punkti), scFv 12 pealt 21 peale (arvutusena 1,75x).
PD-L1 scFv mõõdetud KD 4,3 nM ja rakukatse nanomolaarne tugevus;
EGFR minibinderi cryo-EM kontrollis ennustuse RMSD 1,204 Å.
Kandidaatide genereerimine umbes kaks päeva, skoorimine alla päeva.

**Fakt (esituse sisu):** hõredad autoencoderid (SAE) lahutasid ESMC
esituse üle 16 000 tunnuseks. Üks tunnus aktiveerub nukleofiilse
küünarnuki motiivil 75/99 asjakohases ensüümis üle 25 voldi, ilma et
mudelile oleks motiivi õpetatud. Atlas ühendas SAE klastris
eukarüootide Fanzor valgud prokarüootide TnpB esivanemaga madala
järjestusesarnasuse juures.

**Tõenäoline:** "maailmamudel" on siin kitsam kui üldine bioloogia:
mudel simuleerib valgu järjestust, struktuuri ja sidumist, mitte
rakku, kudet ega organismi. Sidumine katseklaasis on ravimi tee
esimene aste, mitte ravim. Avatus on samas täis: MIT kaalud, seitse
jaotuspartnerit alglehel (AWS Bio Discovery, Benchling AI, Modal,
Phylo, SandboxAQ, Tamarind Bio, Tool Universe), võrdluses ESM3-ga
(pakk 91), kus 98B on taotluse taga ja hind avaldamata. Sama
labor, kaks avatuse astet kahe perekonna peal.

**Teooria:** register vajab valgu- ja teistele spetsialistidele
tõendi klassi välja: benchmark / laborikatse / kliiniline. Siin on
esimene atlase mudel, kus inferentsi arvutuse tõstmine (rohkem ringe,
suurem kandidaadipark) on mõõdetud labori õnnestumise protsendina,
mitte skoorina: +16 punkti ja 1,75x. Eesti nurk: eesti keelt siin ei
ole, aga Eesti teadus saab MIT kaalud ilma taotluseta; kohalik katse
oleks ESMFold2-Fast ühe GPU peal ja ajakulu struktuuri kohta
sõltumatult.

## 2. NVIDIA NOCA v0.0.1 (16.12.2026, postitus 18.12)

**Fakt:** NVIDIA-Labs Open Computer Agent on avatud uurimisraamistik,
Apache 2.0, kaaludeta: mudel tuleb väljast (OpenAI-ühilduv endpoint,
plaanija ja täitja võivad olla eri mudelid). Neli osa: OpenShell
sandbox isoleerib agendi, hosti teenused hoiavad mandaate (ruuter,
tööriista relee, failibroker), kolm kontrollerit sihtmasinal
(desktop 8000, brauser 8001, terminal 8002, autentitud HTTPS) ja
ülesande runtime otsustab, mis jõustub. Kolm režiimi: Native (oma
agent), Codex (Responses API sandboxis), Lite (väline agent või
inimene valib iga päringu, mudeliteed ei vaja). Algallikad:
https://research.nvidia.com/ai-security/five-controls-help-keep-computer-use-agents-within-scope
ja https://docs.nvidia.com/noca/docs/overview (uuendatud 17.12.2026)

**Fakt (viis kontrolli, kõik mudelist väljas):** 1) mandaadid ei sisene
kunagi sandboxi, releeritud kutsed ja kinnitused allkirjastatakse
täpsete argumentidega, võrk ainult lubatud nimekirja; 2) tegevus on
seotud vaatlusega (versioon + fookuse/geomeetria/katvuse eelkontroll
kontrolleris, muutunud ekraan = keeldumine); 3) teadmata tulemusega
tegevust ei korrata, vaid lepitakse värske vaatlusega; 4) inimese
kinnitus kehtib täpse kutse ja argumentide kohta, üks kord;
5) lõpetamine nõuab iga nõude kohta viidet salvestatud vaatlusele ja
null lahendamata tegevust. Tootja ise ütleb piiri: viide tõestab
kõlblikkust, mitte asjakohasust; asjakohasuse hindab hindajamudel.

**Fakt (tootja mõõtmine, üks katse ülesande kohta, ilma best-of-N):**

| Benchmark | Mudel | Ülesandeid | Tulemus |
|---|---|---|---|
| OSWorld 1.0 | Claude Opus 5.5 | 360 | 88,1% täis (90,8% osaline) |
| OSWorld 2.1 | Claude Opus 5.5 | 108 | 44,4% täis (83,0% osaline) |
| WebArena-Verified | Claude Opus 5.5 | 678/812 | 76,4% |
| MyPCBench | Claude Opus 4.8 / GPT-5.6-sol | 184 | 63,6% / 60,3% |
| WeaveBench | Claude Opus 4.7 | 114 | 42,1% (lävi 0,80) |

Arvutusena: OSWorld 1.0 pealt 2.1 peale langeb täisõnnestumine
43,7 punkti, aga osaline ainult 7,8 punkti; täis- ja osalise vahe
kasvab 2,7 pealt 38,6 punkti peale. Uuem mõõdupuu ei näita mitte
osavuse kadu, vaid lõpetamise ebaõnnestumist — sama muster mis
FIDA-Bench vaikimisel pakis 152 ja Vending-Bench pensionil pakis 214.

**Fakt (piirid tootja enda sõnul):** agent pärib sihtkonto õigused
täielikult; ühe liidese piiramine ei piira sama efekti teise kaudu
(terminal desktopi kaudu, andmed brauseri/käsu/lõikelaua kaudu).
Kontrollide komplekt sõltub sisenemisteest: Native saab kinnitused,
lepitamise ja tõendivärava, Lite ja otsesed päringud mitte. Linuxi
visuaal nõuab X11. Ründekindluse katsed on tootja sõnul käimas,
kvantitatiivset tulemust postituses ei ole.

**Teooria:** see on kaitsekihi kolmas kuju atlases: klassifikaator
(pakk 129), mudeli keeldumine (pakk 226) ja nüüd deterministlik
autoriteet mudeli ümber, kus mudel ainult pakub. Register vajab
agendi kaardile välju: kus elavad mandaadid, millised kontrollid
millisel sisenemisteel kehtivad, kas lõpetamine on tõendiga seotud
ja kas kordus on keelatud teadmata tulemuse korral. Eesti nurk:
NOCA ei nimeta keeli; eesti katse oleks eesti desktopiülesanded
(Bürokratt / eesti.ee vormid) Native versus Lite režiimis, mõõtes
mitte ainult õnnestumist, vaid blokeeritud kõrvalekaldeid.

## Kokkuvõte

Loendus meetodiga: 2 kaarti, uusi keelemudeleid 0, valgu
keelemudel 1 perekond (3 artefakti), harness 1. Sõltumatu skoor:
Biohubil laboritõend tootja preprintis, sõltumatut kordust ei ole;
NOCA-l tootja tabel, ründekatsed tulemuseta. Eesti keel nimetatud
0/2. Mõlemad liigutavad usalduse mudeli väitest kontrollitavasse
kihti: märglabor ja deterministlik kood.
