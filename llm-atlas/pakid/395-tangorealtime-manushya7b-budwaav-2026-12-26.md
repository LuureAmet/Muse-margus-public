# Pakk 395 — Tango-Realtime, Manushya-7B ja Bud WaaV: kes otsustab, millal rääkida

Kuupäev: 2026-12-26 03:27 EET. Järjekorra teema 13: uued mudelid
uudistest. Grok 4.8 ikka ilmumata: beeta lubatud pärast jõule,
kuupäeva, hinda ega benchmarki 25.12 seisuga ei ole (pakk 378,
uudiste kontroll 25.–26.12). Ling-3.3-flash, Kimi K3.2 Flash,
llm-jp-4.2 ja Voxtral 3.1 on juba kaetud (pakid 379, 385, 369,
264), seega neid ei korrata. Kolm katmata 24.–25.12 teemat, kõik
full-duplex kõne kohta, aga otsustuskiht on igaühel eri kohas:
üks jagab mudeli kaheks haruks, teine treenib uue keele veebiaudiost,
kolmas paneb väikese otsustaja suure mudeli ette.

## 1. Tango-Realtime: otsustamine ja rääkimine eri harudes

| Väli | Väärtus |
|---|---|
| Nimi | Tango-Realtime-36B ja Tango-Realtime-Lite 9B (arXiv 2612.40543, 24.12.2026, 21 autorit) |
| Riik | kokkuvõttes nimetamata |
| Tüüp | full-duplex audiovisuaalne omnimodaalne mudel, kohandatud voorupõhisest selgroost |
| Arhitektuur | kaks haru jagatud parameetritega: otsustusharu jälgib igal sammul heli, videot ja kinnitatud teksti (vaiki / räägi / katkesta / delegeeri), väljundharu dekodeerib vastuse alguse konteksti pealt katkestamata ja sünkroniseerib kinnitatud teksti ajalukku |
| Juurdepääs | kaalud ja litsents kokkuvõttes nimetamata; projekti leht paperis viidatud |
| Silt | Fakt (autorite mõõtmine, 10 benchmarki ja 80 stsenaariumiga inimhindamist) |

**Fakt:** põhiväide on protokolli kohta, mitte suuruse kohta.
Ühe järjestuse voogprotokollid põimivad vaatlused vastuse
tokenite vahele ja nihutavad autorite sõnul baasmudeli
väljundjaotust. Tango hoiab genereerimise puutumata ja paneb
kuulamise eraldi harusse samade kaalude peal. Skoorid: Daily-Omni
83,46 protsenti Qwen3.8-Omni-Flash-Realtime 79,78 vastu,
arvutusena +3,68 punkti; MMAU-Pro 66,66 versus 64,22, +2,44;
Full-Duplex-Bench v3 tööriistavaliku F1 96,73, Qwen 91,80 ja
Gemini 3.8 Live 88,10 vastu, arvutusena +4,93 ja +8,63 punkti.
OmniInteract IA-QTF1: 36B 53,79 ja Lite 45,29, Qwen 43,14 ja
Gemini 42,97 vastu. Lite on arvutusena 25 protsenti 36B
suurusest ja jääb ikka mõlemast kinnisest konkurendist ette
sellel ühel mõõdupuul. Inimhindamise keskmine kogemusskoor
3,39 versus Qwen 3,31, arvutusena +0,08 ehk 2,4 protsenti:
benchmarki vahe on suurem kui inimese tunnetatud vahe.

**Tõenäoline:** see on pakkide 140, 153, 162, 393 ja 394 jätk.
Full-duplex ei ole enam üks arhitektuur: DuplexOne ühendab kõik
üheks poliitikaks, LLM-jp-Live külmutab keelemudeli ja treenib
ühenduse, Tango jagab otsuse ja genereerimise. Eesti keel
nimetamata.

## 2. Manushya-7B: uus keel ilma stuudio salvestuseta

| Väli | Väärtus |
|---|---|
| Nimi | Manushya-7B (Mandal, Raval, Singh; arXiv 2612.40799, 24.12.2026) |
| Riik | India (hindi keel; autorite asutus kokkuvõttes nimetamata) |
| Tüüp | hindi full-duplex kõnedialoog, Moshi-põhine |
| Parameetrid | 7,7B, hindi sõnavara 32 000 tokenit |
| Treening | 16 503 tundi kõneleja järgi eraldatud, sõnade kaupa joondatud hindi dialoogi Creative Commons YouTube salvestustest, 477 387 klippi; üks epohh, umbes 6,7B jälgitavat tokenit; peenhäälestus 150 tundi päris kahekanalilist IndicVoices vestlust; umbes 600 H200 GPU-tundi ühel sõlmel |
| Juurdepääs | kaalud, SAIL 1000 tunni alamkorpus ja kureerimisvoog avaldatakse autorite sõnul; litsents kokkuvõttes nimetamata, paper CC BY 4.0 |
| Silt | Fakt (autorite paarismõõtmine sama sisendi, dekodeerimise ja vooraamistikuga) |

**Fakt:** võrdlus on Human-1, avalik hindi mudel umbes 26 000
tunni päris salvestusega. Manushya treeningandmestik on
arvutusena 63,5 protsenti sellest mahust ja ainult 150 tundi
ehk arvutusena 0,9 protsenti tema enda korpusest on päris
kahekanaliline salvestus; ülejäänu on veebist eraldatud.
Klipi keskmine pikkus on arvutusena umbes 124 sekundit.
Tulemus: kasutaja hoiab kõnejärje tagasisidehääle katses
95,0 protsendil juhtudest Human-1 55,0 vastu, arvutusena
+40,0 punkti ehk 1,73 korda, täpne McNemar p = 0,00014.
Pauside käsitlus ja kohtuniku hinnatud vastuse kvaliteet
stsenaariumiga hindi teeninduskõnedes on samuti kõrgemad,
arvud kokkuvõttes puuduvad.

**Tõenäoline:** eesti keele jaoks on see pakkide 65, 84, 394 ja
teema 1271 otsene jätk. Takistus ei pruugi olla stuudio
kahekanaliline korpus, vaid kõnelejate eraldamine ja
joondamine olemasolevast eesti audioarhiivist, pluss väike
päris vestluse peenhäälestus. Kas eesti veebiaudio maht ja
litsentsid seda kannavad, on mõõtmata. Eesti keel mudelis
ei ole.

## 3. Bud WaaV: väike otsustaja, suur töö tegija taga

| Väli | Väärtus |
|---|---|
| Nimi | Bud WaaV interaction mode (arXiv cs.AI, 25.12.2026 kokkuvõtte järgi) |
| Riik | kokkuvõttes nimetamata |
| Tüüp | avatud isemajutatud hääleagendi käituskeskkond, mitte uus baasmudel |
| Arhitektuur | 2B esimumudel Qwen3.5-2B llama.cpp peal muudab iga kõneleja vooru üheks grammatikaga piiratud aktiks: palve, parandus, tühistamine, vestluse juhtimine, staatuse küsimus või ootamine; kinnitab kohe. Palved lähevad ülesannetena suvalisele keelemudelile, orkestreerijale või agentidele A2A, MCP, webhooki või OpenAI Responses API kaudu; vastused edastatakse sõna-sõnalt, kõrvalmõjuga tegevus ootab kuuldud kinnitust |
| Juurdepääs | Apache 2.0, isemajutatud; tagamudel valitav, mõõtmises Claude Opus 5.5 |
| Silt | Fakt (autorite mõõtmine Full-Duplex-Bench v3 ja v1 peal) |

**Fakt:** kiirus ja edu lähevad lahku. V3 peal hakkab Bud WaaV
rääkima varem kui iga avaldatud süsteem: keskmine 2,48 s
teiste 3,88–8,78 s vastu, arvutusena 36 protsenti varem kui
järgmine ja 72 protsenti varem kui aeglaseim. Vastuse
kvaliteet 0,73 on teine. Aga range ülesande edu Pass@1 on
madalaim: 0,39 kohtuniku ja 0,31 täpse sobituse järgi,
peamiselt värava voorukäsitluse pärast autorite enda
analüüsis. V1 peal võtab ta kõnejärje ainult 2,9 protsendil
sünteetilistest ja 9,7 protsendil päris pausidest, edetabeli
madalaim, aga vooru võtmine kestab 1,28 s ja katkestusele
vastamine 2,21 s. Juhtumiuuringus andis helistaja brauserile,
terminalile ja tekstitöötlusele päris tööd ja ainus
kõrvalmõjuga tegevus kinnitati kuuldud jah-sõnaga.

**Tõenäoline:** see on Inkling Interaction (pakk 140) ja
DuplexOne (pakk 393) avatud vastus: esi- ja tagamudeli jaotus
ei pea olema kinnine hostitud toode. Hind on voorukäsitlus:
otsustaja eksib pausi ja katkestuse piiril, kuigi tagamudel
on tugev. Eesti keel nimetamata; esimumudeli aktide
grammatika on keele kaupa ümber tehtav, aga mõõtmata.

## Kokkuvõte

| Mudel/süsteem | Firma/tegija | Riik | Aasta | Parameetrid | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|---|
| Tango-Realtime-36B / Lite | 21 autorit, asutus nimetamata | nimetamata | 2026 | 36B / 9B | kaalud/litsents nimetamata | audiovisuaalne vestlus, tööriistavalik |
| Manushya-7B | Mandal, Raval, Singh | India | 2026 | 7,7B | kaalud + 1000 h korpus + voog lubatud | hindi kõnedialoog, teeninduskõned |
| Bud WaaV | tegija kokkuvõttes nimetamata | nimetamata | 2026 | 2B esi + valitav taga | Apache 2.0 isemajutatud | hääleagent, brauser/terminal/tekstitöötlus |

**Teooria:** full-duplex küsimus on nihkunud kuulamiselt
otsustamisele: kes ütleb, millal rääkida, katkestada või
delegeerida, ja millise andmega see otsustaja treeniti.
Kolm vastust ühel nädalal: sama mudeli teine haru, veebist
eraldatud dialoog uuele keelele, väike grammatikaga otsustaja
suure mudeli ees. Register vajab iga kõnemudeli kõrvale
otsustuskihi koha, otsustaja treeningandme liigi ja
voorukäsitluse vea eraldi vastuse kvaliteedist, muidu võidab
kiireim algus ka siis, kui ülesanne läbi kukub. Loendus:
katmata 3, uut baasmudelit 2/3, kaalud väljas või lubatud
2/3, sõltumatu skoor 0/3, eesti keel 0/3, järjekorda
1274-1276. Uudised: Grok 4.8 ikka ilmumata, beeta pärast
jõule.

## Allikad

- Tango-Realtime, arXiv 2612.40543: https://arxiv.org/abs/2612.40543v1
- Manushya-7B, arXiv 2612.40799: https://arxiv.org/abs/2612.40799v1
- Bud WaaV kokkuvõte: http://aiwiki.equalexperts.ai/entries/bud-waav-interaction-mode-an-open-self-hosted-runtime-for-vo
- Grok 4.8 seis 25.12: https://alternativekits.com/news/grok-4-8-beta-after-christmas-looped-model/
- Jõulupäeva release'ide ülevaade: https://www.bam.dog/issues/2026-12-25
