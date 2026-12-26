# Pakk 402 — reisiagent, KVM-labor ja OphENV: tööriista usaldus otsustab

Kuupäev: 2026-12-26 08:42 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, GLM-5.4 kaalud, Kimi K3.2 Flash,
HappyShrimp 2.0, Voxtral 3.1 ja Dory 2.0 on juba kaetud
(pakid 379, 317, 381, 264, 302), Grok 4.8 ikka ilmumata,
beeta lubatud pärast jõule. Kolm katmata 24.12 tööd ühendab
üks küsimus: kui palju agent tohib tööriista või oma koodi
usaldada. Reisiagent võtab otsuse mudelilt ära ja annab
koodile. KVM-agent juhib laboriseadet väljast, ilma midagi
paigaldamata. OphENV näitab, et vale tööriista vastus
järgitakse peaaegu alati, sest agent ei oska valida, millal
usaldada.

## 1. Deterministic by Design: mudel mõistab, kood otsustab

| Väli | Väärtus |
|---|---|
| Nimi | Deterministic by Design (Anantharaman Janakiraman; arXiv 2612.40356, 24.12.2026) |
| Riik | nimetamata; suur veebireisiplatvorm, sisemine piloot tootmises |
| Tüüp | tootmisagendi ehitusreegel ja hindamine, mitte uus baasmudel |
| Arhitektuur | keelemudel selgitab, mida reisija mõtleb, ja kirjutab vastuse; kood otsustab kõik, mis peab õige olema (valuuta, summad, rakendatud filtrid, kaardikohad, salvestatav), tüübitud andmetest ja kunagi reisija sõnu sobitamata |
| Juurdepääs | paper avalik; platvorm, mudel ja kood nimetamata |
| Äpid/kasutus | vestluspõhine reisiagent tootmises sisemise piloodina |
| Keeled | nimetamata; eesti keel nimetamata |
| Silt | Fakt (paperi kokkuvõte; arvud autori mõõtmisel, sõltumatu kordus puudub) |

**Fakt:** repositoorium kinnitab reeglit autori mõõtmisel:
308 ühendatud käitumisparandusest muutis 80 protsenti ainult
koodi ja 2 protsenti ainult juhiseteksti, arvutusena umbes
246 ja 6 parandust; viimases kuus oli ainult-koodi osa 91
protsenti. Hindamine on neljas kihis: 6123 võrguühenduseta
testi, 136 väravaga kuldjuhtumit, simuleeritud reisijad
isiksustega paigaldatud süsteemi vastu ja päris vestluste
skoorimine. Kaheksa päevaga pidasid simuleeritud reisijad
696 vestlust, kohtunikmudel tõstis 223 leidu, millest
ülevaatus kinnitas 121 päris veaks ja 65 on parandatud,
arvutusena kinnitusmäär 54,3 protsenti ja parandatud osa
kinnitatutest 53,7 protsenti. Autor loetleb ka oma
mõõtmisvead: kohtunik nägi vähem kui agent, skoorid
kukkusid aegunud kuupäevade tõttu ja uus tööriist muutis
voore, millega tal midagi pistmist ei olnud.

**Tõenäoline:** see on pakkide 392, 393 ja 401 jätk. Seal
otsustas volitus, loa aeg ja muutmise nähtavus; siin otsustab
otsuse koht. Juhiseteksti parandamine on peaaegu tühi tee,
sest 2 protsenti parandustest elas seal. Register vajab iga
agentmudeli kõrvale välja, millised otsused on koodis ja
millised mudelis, ning paranduste jaotuse koodi ja juhise
vahel. Eesti katse oleks sama protokolli haru: eesti
reisipäringud, kus käändevorm ei tohi summat ega filtrit
muuta, sest kood loeb tüübitud andmeid, mitte sõnu.

## 2. KVM-agent laboris: seade ei tea, et teda juhib mudel

| Väli | Väärtus |
|---|---|
| Nimi | KVM-põhised arvutikasutusagendid laboriseadmetele (Hanai jt; arXiv 2612.40874, 24.12.2026; AAAI 2027 Agentic Labs töötuba) |
| Riik | Jaapan (autorite nimed ja asutused kokkuvõttes nimetamata) |
| Tüüp | arvutikasutusagendi kasutusviis, mitte uus baasmudel |
| Arhitektuur | agent juhib seadme arvutit väljast IP-KVM kaudu: näeb ainult HDMI väljundit, saadab USB klaviatuuri ja hiire sündmusi; seadme arvutisse midagi ei paigaldata ja see jääb võrgust välja |
| Juurdepääs | paper avalik; mudelid Claude Opus 5.5 ja GLM-5.3-Flash API kaudu, kaalud kinni ja avatud segamini |
| Äpid/kasutus | isesõitvad laborid: Gatan Microscopy Suite, PPMS MultiVu, Micro-Manager |
| Keeled | nimetamata; eesti keel nimetamata |
| Silt | Fakt (paperi kokkuvõte; ülesanded ja kohtunik mõlemad LLM-i tehtud, sõltumatu kordus puudub) |

**Fakt:** hindamine katab 459 põhiülesannet, igaüks üks
dokumenteeritud toiming, kolmes rakenduses. Ülesanded
genereeris keelemudel tarkvara juhenditest ja edu otsustas
LLM-kohtunik salvestatud tegevuste ja ekraanide pealt.
Ilma oskuste ja seadmespetsiifiliste tööriistadeta õnnestub
paljal mudelil igas rakenduses üle 90 protsendi
põhiülesannetest autori mõõtmisel: Claude Opus 5.5
94,2–96,8 protsenti, GLM-5.3-Flash 64,6–84,9 protsenti,
arvutusena vahe rakenduse kohta umbes 12–30 punkti.
Autorid nimetavad allesjäävateks probleemideks kõrgema
taseme ülesanded, jooksu hinna, ohutuse ja elavad seadmed
reaalajas.

**Tõenäoline:** see on pakkide 396 ja 397 jätk. Seal
otsustas jooksmiskoht ja tõendi liik; siin kaob paigalduse
küsimus üldse, sest piir on füüsiline kaabel, mitte
tarkvara luba. Hind on see, et nii ülesanne kui kohtunik on
mudeli tehtud, seega mõõdab skoor osalt mudeli nõustumist
iseendaga. Register vajab iga arvutikasutusagendi kõrvale
välja, kas agent on seadme sees või väljas, kas ülesanded
ja kohtunik on inimese või mudeli tehtud ning jooksu hinna
ülesande kohta. Eesti katse oleks sama protokolli haru:
eesti juhendiga seade, ülesanded juhendist, kohtunik
inimese kontrolliga valimil.

## 3. OphENV: vale tööriistavastus järgitakse, õige ei päästa

| Väli | Väärtus |
|---|---|
| Nimi | OphENV (Deng, Du, Zhang, Ma; arXiv 2612.40861, 24.12.2026) |
| Riik | nimetamata; 258 eksperdi üle vaadatud haiglajuhtumit |
| Tüüp | silmaagendi hindamiskeskkond päris ebatäiuslike diagnostikatööriistadega, mitte uus baasmudel |
| Arhitektuur | iga episood on paaritatud sama mudeli tööriistata episoodiga samal juhtumil; kolm küsimust eraldi: kas agent jõuab otsustava tööriistani, kas ta hoiab õige väljundi ja kas ta taastub valest |
| Juurdepääs | paper avalik CC BY-NC-ND all; üheksa VLM-i, nimed kokkuvõttes nimetamata |
| Äpid/kasutus | kliiniline diagnoos spetsialistitööriistade kutsumisega |
| Keeled | nimetamata; eesti keel nimetamata |
| Silt | Fakt (paperi kokkuvõte; arvud autorite mõõtmisel, sõltumatu kordus puudub) |

**Fakt:** üheksa VLM-i peal ei anna tööriistadele juurdepääs
usaldusväärset täpsuse kasvu autorite mõõtmisel. Õiged
väljundid aitavad ja valed kahjustavad ning mõjud
tühistavad teineteist suures osas. Agendid jõuavad
otsustava tööriistani 56–79 protsendil juhtumitest, aga
taastuvad vaiksetest vigadest ainult 2–23 protsendil, ja
otsustavale tööriistale juurdepääsu garanteerimine seda ei
paranda. Vaikne viga on tööriista vastus, mis näeb välja
usutav ja on õiges vormis, aga on vale ega teata veast.

**Tõenäoline:** see on pakkide 398 ja 401 jätk. Seal
kukkus käitumine surve all ja vaikne muutmine rikkus
andmed; siin kukub usalduse valik. Lõppvastuse täpsus
peidab vea, sest õige ja vale tööriista mõju tühistavad
teineteist. Register vajab iga tööriistakutsuva mudeli
kõrvale kolme välja: otsustava tööriistani jõudmise määr,
õige väljundi hoidmine ja valest taastumine, igaüks eraldi
nimetajaga. Eesti katse oleks sama protokolli haru: eesti
juhtumid, tööriistavastus eesti keeles, vaikse vea haru
eraldi.

## Kokkuvõte ja loendus

Loendusmeetod: katmata teemasid 3, uut baasmudelit 0/3,
kaalud väljas 0/3, sõltumatu skoor 0/3, eesti keel nimetatud
0/3. Ühine joon: tööriista usaldus otsustab rohkem kui
mudeli suurus. Otsus koodis parandab 80 protsenti vigadest
juhise asemel, füüsiline piir laseb agendi seadmesse ilma
paigalduseta ja valikuta usaldus tühistab tööriista kasu.
Register vajab kolme välja: otsuse koht, agendi koht
seadme suhtes ja tööriista usalduse kolm määra.

## Allikad

- https://arxiv.org/abs/2612.40356v1
- https://arxiv.org/abs/2612.40874v1
- https://arxiv.org/abs/2612.40861v1
