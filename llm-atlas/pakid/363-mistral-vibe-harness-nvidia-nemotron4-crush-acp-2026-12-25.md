# Pakk 363 — Mistral Vibe harness, Nvidia Nemotron-4 koalitsioon ja Crush ACP

Kuupäev: 2026-12-25 03:27 EET run. Järjekorra teema 13 (uudised).
Katmata kolm rida 22.–24.12 uudistest. Sildid: Fakt / Tõenäoline /
Teooria. Skoorid sõltumatu mõõtja või tootja mõõtmisel, nagu märgitud.

## 1. Mistral Vibe harness: Nano +10,4 punkti kaalu muutmata

| Väli | Sisu |
|---|---|
| Nimi | Mistral Vibe uuendatud harness (uus mudel ei ole) |
| Firma/labor | Mistral AI |
| Riik | Prantsusmaa |
| Release | 2026-12-24, nädal pärast Mistral 5 Nano/Flash preview'd 17.12 |
| Tüüp | koodiagendi harness: kontekst, tööriistad, käskude lubamine, kordus/peatumine |
| Mudelid all | Mistral 5 Nano 95B/7B aktiivne, Flash 422B/24B aktiivne, max reasoning |
| Juurdepääs | Vibe toode + avatud repo mistralai/mistral-vibe; avalik viimane v3.2.9 (23.12) |
| Äpid | Mistral Vibe koodiagent, Max plaan 74,99 USD/kuu päev varem |
| Silt | Fakt (tootja teade + Artificial Analysis sõltumatu indeks) |

**Fakt:** Artificial Analysis Coding Agent Index v2.1 (FrontierCode-AA 2.0,
Terminal-Bench 4.1, SWE-Atlas-QnA-AA keskmine) liikus harness'i vahetusega:
Nano 31,27 pealt 41,65 peale ja Flash 43,07 pealt 47,46 peale. Ümardatult
teatab Mistral 31→42 ja 43→47. Arvutusena on Nano kasv +10,38 punkti ehk
+33,2 protsenti ja Flash +4,39 punkti ehk +10,2 protsenti, kaalud muutmata.
Nano suurim osa tuli käsurea ülesannetest: Terminal-Bench 26,3 pealt 40,4
protsendi peale; FrontierCode 19 pealt 23 peale, SWE-Atlas 48 pealt 62 peale
(ümardatud alamread). Flash alamread 25/47/58 pealt 26/53/63 peale.

**Fakt:** hind ja aeg liiguvad eri suunda. Nano ülesanne kallines 0,35 pealt
0,42 USD peale (arvutusena +20 protsenti) ja tokenid 17,6M pealt 23,2M peale
(+31,8 protsenti), aga aeg langes 33,8 pealt 26,5 minuti peale (-21,6
protsenti). Flash odavnes 0,67 pealt 0,63 USD peale (-6,0 protsenti), aeg
30,3 pealt 24,5 minuti peale (-19,1 protsenti), tokenid 17,4M pealt 17,2M
peale. Väiksem mudel ostab harness'iga edu tokenitega, suurem säästab mõlemat.

**Fakt:** mis harness'is muutus, Mistral ei avaldanud: blogi ega changelog'i
kohta ei leitud ja testitud build kandis silti "3.2.7-w5rc1", mis ei vasta
ühelegi avalikule release nimele. Avalik v3.2.9 (23.12) hoiab /goal silmuseid
pikkadel ülesannetel elus, laseb Unixi taustaprotsessidel headless CLI
väljumise üle elada, lisab device-code sisselogimise ja karmistab
tundlike failide kinnitusi git diff/log/show peal. Kas kasutaja, kes täna
uuendab, saab mõõdetud skoori, ei ole tõendatud.

**Teooria:** harness on saanud oma release rea mudeli kõrval: sama kaal,
kaks skoori, vahe suurem kui paljude mudelipõlvkondade vahe. Register vajab
harness'i nime, versiooni ja buildi silti iga agentiskoori kõrvale, muidu
loetakse harness'i kasu mudeli kasuks. Eesti keel nimetamata: Vibe eesti
koodikäskude katse puudub, järjekorda 1178.

Allikad: https://geroundtable.com/mistral-vibe-harness-nano-42-flash-47-coding-index/ ;
https://hum.vibes.dev/s/mistral-small-coder-gains-10-points-from-new-software-around-it/ ;
https://aitamer.news/posts/mistral-vibe-harness-update-lifts-mistral-5-nano-flash-coding-scores/

## 2. Nvidia frontier mudelifirma: Nemotron-4 koalitsioon, keel ainus auk

| Väli | Sisu |
|---|---|
| Nimi | Nemotron-4 (Super varakult 2027), viis avatud mudeliliini |
| Firma/labor | Nvidia, partnerid Mistral, Perplexity, Cognition |
| Riik | USA; partnerid Prantsusmaa ja USA |
| Release | teade 2026-12-01, Huang No Priors 22.12; Super varakult 2027 |
| Tüüp | avatud baasmudel, partnerid teevad fine-tune ja RL post-training |
| Parameetrid | avaldamata; suurus, litsents ja skoorid puudu |
| Juurdepääs | avatud kaalud lubadusena; Frontier Model Forum liige 21.12 koos SpaceXSI-ga |
| Äpid | Mistral 5 Nano/Flash preview'd 17.12 Nemotron-4 Lightning/Super baasil |
| Silt | Fakt (Huang ja Catanzaro avalikud väited), frontier seis tootja väide |

**Fakt:** Jensen Huang ütles 22.12 No Priors saates, et Nvidia saab frontier
AI mudelifirmaks viie avatud liiniga: Nemotron keel, Cosmos füüsiline AI,
GR00T humanoidrobotid, Alpamayo sõitmine, BioNeMo bioloogia. Tema väide:
välja arvatud keel on Nvidia kõigis frontier ja defineerib sektori; keel on
tunnistatud auk, mille Nemotron-4 peab frontier'i lähedale viima. Üldise
vestluse tippu ta ei luba: OpenAI, Anthropic, Google ja xAI võivad ees
jääda, Nvidia ehitab tuuma ja partnerid treenivad selle erialadele paremaks
kui üldmudelid. Bryan Catanzaro toetas sama ambitsiooni 19.12.

**Fakt:** tõendina nimetatakse Mistral 5: Huang ütles, et see on ehitatud
Nemotron-4 vundamendile, Catanzaro täpsustas Lightning ja Super baasid,
aga Mistrali enda 17.12 launch postitus Nemotron-4 ei maininud. Märtsi
Nemotron Coalition plaan ütles, et Mistraliga tehtud baas saab Nemotron-4
aluseks. Seega on päritoluahel avalik Nvidia poolelt ja vaikne Mistrali
poolelt, sama muster nagu litsentsi pesemise pakis 73, ainult siin on
varjamine partneri, mitte tuletise poolel.

**Fakt:** Nemotron-4 Super on lubatud varakult 2027, 5x läbilase väitega
01.12 teates, aga suurus, litsents ja täpsusskoorid on avaldamata. Nvidia
parim praegune mudel Artificial Analysis Intelligence Indexis on 13 punkti
ühe kajastuse järgi. Partnerite hulgas nimetati ka CrowdStrike turva,
Microsoft ja Salesforce kuni 60 protsendi täpsusekasvuga oma ülesannetel
tootja teates. Huang lisas, et kus lõppkasutus on küsitav, Nvidia rendib
kiipe müümise asemel ja jälgib neid eluea lõpuni.

**Teooria:** kiibimüüja, kes müüb kõigile frontier laboritele, saab ise
near-frontier baasi omanikuks: konkurents kolib kaaludest post-training
retsepti ja partneri andmetesse. Register vajab baasi omaniku, koos
eeltreenijate ja partneri post-training osa välju iga tuletise kaardile,
muidu paistab Mistral 5 puhtalt Prantsuse mudelina. Eesti keel nimetamata,
järjekorda 1179.

Allikad: https://aifrontierpost.com/articles/nvidia-jensen-huang-frontier-model-company-no-priors-dec22/ ;
https://news.sulat.com/2026/12/24/nvidia-frontier-models/ ;
https://chipdispatch.com/articles/huang-puts-nemotron-4-on-path-to-the-open-model-language-frontier

## 3. Crush v1.2.0: ACP redaktorisse ja süsteemiprompt pooleks

| Väli | Sisu |
|---|---|
| Nimi | Crush v1.2.0 |
| Firma/labor | Charm (charmbracelet/crush) |
| Riik | USA |
| Release | 2026-12-24, 7 päeva pärast v1.1.0 |
| Tüüp | terminali koodiagent, mudel vahetatav, Go binaar |
| Parameetrid | oma mudelit ei ole; töötab valitud pakkuja mudelil, ka kohalikul |
| Juurdepääs | avatud lähtekood, FSL-1.1-MIT litsents repo järgi |
| Äpid | Zed ja JetBrains IDE ACP kaudu, terminal, client/server režiim |
| Silt | Fakt (release märkmed), benchmarke ei avaldatud |

**Fakt:** Crush räägib nüüd Agent Client Protocoli (ACP): `crush acp` laseb
Zedil ja JetBrains IDE-del teda agendina juhtida, iga lõim on tavaline Crush
sessioon samade tööriistade, lubade ja ajalooga. ACP kaudu loeb agent
salvestamata redaktori puhvrit, kirjutab failid redaktori kaudu, käivitab
kinnitatud käsud ja taustatööd redaktori terminalis, võtab heli-prompti ja
näitab konteksti täitumist, lõime hinda, tihendamisi ja subagendi
tööriistakõnesid. Muudatuste loendus sõltub meetodist: 227 changelog kirjet
ühe loenduse järgi (45 uut, 134 parandust, 19 jõudlust, 6 turva), 249 teise
järgi; ACP kirjeid 36 ja serveri kirjeid 44.

**Fakt:** süsteemiprompt ja tööriistakirjeldused on umbes poole väiksemad:
umbes 10k tokenit interaktiivses sessioonis 21,7k asemel, arvutusena -53,9
protsenti ja 11,7k tokenit säästu iga sessiooni alguses enne esimest sõna.
Tööriista väljund mõõdetakse nüüd mudeli kontekstipikkuse järgi ja kompaktse
prompti saab välja lülitada (`option compact-prompt false`). Client/server
režiim sai väljamineva bridge dial-out, jätkatavad SSE vood Last-Event-ID
järgi, automaatsed TCP tokenid ja tööruumi kaupa isoleeritud konfigi, MCP
registrid ja mandaadid; TCP liiklus ei ole krüpteeritud ja kaugmasina jaoks
soovitatakse SSH tunnelit. Benchmark skoori release ei avaldanud.

**Teooria:** harness'i hind kolib kahte kohta korraga: Vibe tõstab skoori
rohkemate tokenitega, Crush lõikab fikseeritud promptimaksu pooleks ilma
skooriväiteta. Register vajab harness'i fikseeritud tokenimaksu välja iga
agendi kaardile, sest 11,7k tokenit sessiooni kohta on väikese mudeli
kontekstis märgatav osa ja eesti keele tokenimaks korrutab selle veel.
Eesti keel nimetamata, järjekorda 1180.

Allikad: https://agentbreakingchanges.com/tools/crush/v1.2.0/ ;
https://aicoder.com/news/news-20261224-charm-crush-v1-2-0-acp-client-server-bridge ;
https://aiticker.site/tools/crush/1.2.0/

## Kokkuvõte ja loendus

Loendusmeetod: kolm katmata rida 22.–24.12 uudistest, iga rida üks
release või teade algallika või sõltumatu indeksi järgi. Katmata 3, uut
baasmudelit 0/3 (harness, koalitsiooniplaan ja agendi versioon), kaalud
väljas 0/3 uut, sõltumatu skoor 1/3 (Vibe Artificial Analysis indeksil),
eesti keel 0/3. Uudised: Grok 4.8 ikka ilmumata, beeta pärast jõule.

Järjekorda: 1178 Vibe harness buildi kordus ja eesti koodikäsk, 1179
Nemotron-4 Super ilmumine ja Mistral 5 päritoluahel, 1180 Crush ACP ja
promptimaksu kordus eesti sessioonil.
