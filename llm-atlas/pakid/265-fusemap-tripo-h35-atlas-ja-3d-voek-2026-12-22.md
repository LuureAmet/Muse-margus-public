# Pakk 265 — FuseMap ja Tripo H3.5: atlas kui mudel, võrk kui toode

Kuupäev: 2026-12-22 01:57 EET run. Teemad järjekorrast 879–880 (pakist 264).
Mõlemad on sarnaste tehnoloogiate klass (pakk G liin), mitte keelemudelid:
üks loeb geene ja ruumi, teine kirjutab 3D-võrku. Koos näitavad nad
detsembri teist otsa: mudel, mille väljund ei ole tekst, vaid koordinaat
või toode.

## 1. FuseMap kaart

| Väli | Sisu |
|---|---|
| Nimi | FuseMap |
| Labor | Broad Institute of MIT and Harvard / Eric and Wendy Schmidt Center; Wang Lab, Harvard bioelectronics (Digest AI nimetus) |
| Riik | USA |
| Release | Nature Methods artikkel 21.12.2026; eelkäija bioRxiv preprint 27.05.2024 |
| Tüüp | ruumiline molekulaarne alusmudel (spatial transcriptomics foundation model) |
| Sisend | geeniekspressioon + ruumiline asukoht hiire ajus |
| Andmed | 7 atlase, 18,6 mln rakku/spot'i, 26 665 geeni, 434 lõiku |
| Väljund | geenide, rakkude ja ruumi ühisrepresentatsioon; molCCF (molecular common coordinate framework) |
| Juurdepääs | kood GitHubis ja andmed Zenodos avalikult; PyPI pakett `fusemap` 1.1.3 (13.09.2026); interaktiivne molCCF andmebaas |
| Parameetrid | avaldamata loetud allikates |
| Eesti keel | ei kohaldu |

**Fakt:** FuseMap on isejuhendatud (self-supervised) süvaõppe raamistik, mis
ühendab seitse suurt hiire aju atlase ühte representatsiooni ja ehitab
sellest molCCF-i: molekulaarse ühise koordinaatraami, millega eri atlase
rakutüübi annotatsioonid ühtlustatakse. Artikkel seob mudeli agentse
AI-süsteemiga atlase uurimiseks, visualiseerimiseks ja annotatsiooniks.
Allikad: Nature Methods https://www.nature.com/articles/s41592-026-03322-4 ;
Digest AI kokkuvõte https://digestai.news/story/researchers-release-fusemap-an-ai-foundation-model-for-mouse-brain-atl ;
PyPI https://pypi.org/project/fusemap/

**Fakt (arvutusena):** 18,6 mln rakku 7 atlase peale on keskmiselt
2,66 mln atlase kohta; 434 lõigu peale 42 857 rakku lõigu kohta.
26 665 geeni on sisendi sõnavara suurus — võrreldav väikese keelemudeli
tokeniseriga, aga iga "token" on geen ja järjestus on ruum, mitte lause.

**Fakt:** release'i vorm on artikkel + kood + andmed, aga kihiti liikuv:
PyPI versioon 1.1.3 on septembrist 2026, artikkel detsembrist, preprint
2024. aasta maist. PyPI leht hoiatab ise, et käsikirja töövood ja praegune
tarkvara erinevad (anchor alignment, Agent v2) ning artikli taastootmiseks
tuleb kasutada Zenodo külmutatud arhiivi ja selle konfiguratsioone.
Agent v2 vajab eraldi keskkonda ja registreeritud teaduslikku kerneli.
Litsentsi loetud allikatest ei kinnitunud — järjekorda 881.

**Teooria:** FuseMapi huvitav omadus atlase jaoks on koordinaat kui
väljund. Keelemudel vastab tekstiga, FuseMap vastab kohaga ühises raamis:
uus rakk saab asukoha ja tüübi selle järgi, kuhu ta molCCF-is langeb.
See on sama liigutus mis embedding-otsingus (pakk 87), aga sihtruum on
nimetatud ja versioonitud (molCCF), mitte mudeli sisemine vektor.
Register vajab välja "väljundi raam ja selle versioon" iga mudeli kohta,
mille vastus on koht, mitte lause.

## 2. Tripo H3.5 kaart

| Väli | Sisu |
|---|---|
| Nimi | Tripo H3.5 (v3.5-20261108 Preview) |
| Firma | Tripo AI |
| Riik | Hiina juured, globaalne teenus; Pekingi esitlus 16.12 teiste mudelitega |
| Release | Studio eelvaade 25.11.2026, teade 08.12, Pekingi laienemine 16.12 (S1/P2.0/Part S1.0) |
| Tüüp | pilt/tekst-3D generatiivne alusmudel (H-seeria) |
| Sisend | tekst kuni 1024 märki, üks pilt või 2–4 vaadet (esivaade kohustuslik) |
| Väljund | GLB-võrk kuni 2 mln tahku standard / 5 mln detailed, kuni 8K PBR tekstuur |
| Hind API-s | 0,30 USD tekstuurita, 0,40 standard, 0,50 detailed, 0,60 8K; detailed geomeetria +0,15, osad +0,30 |
| Juurdepääs | Tripo Studio, Tripo API, fal API (3 endpointi); kaalud 0, public preview |
| Äpid | 3D-printimine (slicer), mänguvarad, Blender/Unreal/Maya pluginad |
| Eesti keel | nimetamata; tekstiprompti keeled avaldamata |

**Fakt:** H3.5 lubab veekindlat (watertight) ja manifold-võrku, mis läheb
otse slicerisse ilma paranduspassita; Studios on printability kontroll
(õhukesed seinad, servavead) tasuta ja Auto Fix 10 krediiti, genereerimine
30 krediiti eelvaates. Kohalik regenereerimine parandab osa varast ilma
tervet mudelit uuesti tegemata. Piirangud eelvaates: ainult kolmnurk-
topoloogia (quad ja smart_low_poly puuduvad), fal tagastab ühe GLB
(fbx null), tasuta kasutaja genereerib, aga ei ekspordi.
Allikad: https://news.the9.pro/models/tripo-h3-5/ ;
https://3dprinting.com/news/tripo-ai-releases-h3-5-image-to-3d-model-with-built-in-printability-check/ ;
https://www.awn.com/news/tripo-ais-h35-turns-one-image-print-ready-3d-model ;
https://www.nextmodel.cn/en/knowledges/news/34715/

**Fakt (arvutusena):** tahkude lagi kasvas eelkäija H3.1 2 mln pealt
5 mln peale, arvutusena 2,5x; hind standardtekstuuriga 0,40 USD on
Meshy 7.5 1,20 USD vastu arvutusena 3x odavam, 8K tase 0,60 Meshy
1,40 vastu 2,33x. Täisdetailne tellimus (8K + detailed geomeetria)
on 0,60 + 0,15 = 0,75 USD, osadega 1,05 USD. Sõltumatu Top 3D AI
pimehääletus: ELO 1116, 117 võitu – 39 kaotust ehk 75,0 protsenti,
eelkäija 1090 ja Meshy 7.5 1076 ees. Tootja enda neli mõõdikut
(427 paari, 114 teksti, 176 agendi võrdlust, 241 printi) on
sõltumatu korduseta ja 3dprinting.com märgib, et teade numbrit ei anna.

**Teooria:** H3.5 müüb kontrollitavat omadust, mitte ilu: veekindel
võrk on jah/ei omadus, mida slicer ise kontrollib, nagu InverseFlow
refolding (pakk 256) ja Stardusti PoseBusters (pakk 258). Kolm
detsembri mudelit kolmes domeenis (valk, molekul, 3D-vara) seovad
skoori füüsikalise tagasikontrolliga; tekstil sellist kontrolli ei ole.
Register vajab välja "väljundi kontrollija" (slicer / refolding /
hindaja / inimene) iga generatiivse mudeli kaardile. Võrdlus Claude
3D Buildsiga (pakk 260): Anthropic annab 3D artefakti vestluse sees,
Tripo annab faili API kaudu hinnaga mudeli kohta — sama väljundiklass,
vastandlik jaotus.

## 3. Loendus ja uudised

Loendus meetodiga: 2 katmata release'i järjekorrast 879–880, 2 kaarti,
kaalud 0/2 (FuseMap kood ja andmed avalikud, kaalude seis kinnitamata;
Tripo ainult API/Studio), sõltumatu skoor 1/2 (Tripo pime ELO),
eesti keel 0/2 (FuseMap ei kohaldu, Tripo nimetamata).

Uudised: Grok 4.8 ikka ilmumata 22.12 varahommikul — Musk 17.12 lubas
1,7T mudeli 21.12 nädalal, arendajadokumentatsioon näitab ikka
Grok 4.7 lipulaevana (2/6 USD, 500k kontekst), mudeli ID ja hind
puuduvad; nimi liikus septembri 2,5T pealt 1,7T peale. Allikad:
https://aitopkit.com/news/grok-4-8-release-date ;
https://www.tikr.com/blog/not-yet-a-leading-model-musk-pours-cold-water-on-grok-4-8-before-it-even-releases

Järjekorda: 881 FuseMapi litsents, kaalud ja Agent v2 kernel;
882 Tripo tekstiprompti keeled ja eesti prompti katse;
883 väljundi kontrollija register detsembri generatiivsetel mudelitel;
884 Grok 4.8 ilmumise kontroll mudeli ID järgi.
