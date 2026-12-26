# Pakk 393 — DuplexOne, policy lease'id ja mälu viimasena: millal agent tohib tegutseda

Kuupäev: 2026-12-26 01:57 EET. Järjekorra teema 13: uued mudelid ja
tehnoloogiad uudistest. Grok 4.8 ikka ilmumata: beeta lubatud pärast
jõule, kuupäeva, hinda ega benchmarki ei ole (pakk 378, uudiste
kontroll 26.12). Ling-3.3-flash, Hy4.1 flash, GLM-5.4 kaalud,
llm-jp-4.2, Agent-Venus, MOBIUS-1 ja Looped Weight-Space Programming
on juba kaetud, seega neid ei korrata. Kolm katmata teemat 24.12
arXivist, kõik sama küsimuse kohta eri nurga alt: millal agent tohib
tegutseda. Üks ehitab mudeli, mis kuulab ja tegutseb samal ajal,
teine küsib, kas ühenduseta agent tohib üldse tööriista kutsuda,
kolmas laseb mälul sisse alles siis, kui kõik muu on läbi kukkunud.

## 1. DuplexOne: üks poliitika kuulab, räägib ja juhib arvutit

| Väli | Väärtus |
|---|---|
| Nimi | DuplexOne (arXiv 2612.40869, 24.12.2026) |
| Tegijad | Yuxiao Cheng jt, 8 autorit; firma/labor kokkuvõttes nimetamata |
| Tüüp | 9,5B full-duplex multimodaalne mudel: pidev kõne, elav ekraan, tööriistakutsed ja GUI juhtimine ühel ajajoonel |
| Treening | kolm faasi: agentne SFT, full-duplex SFT, suletud ahela online RL elavatel Ubuntu töölaudadel |
| Mõõdupuu | Full-Duplex-Bench v3/v1.5/v1 ja oma DuplexCUA-Ubuntu, 834 episoodi, kakskeelne |
| Juurdepääs | paper avalik; kaalude ja litsentsi kohta kokkuvõttes teade puudub |
| Silt | Fakt (autorite mõõtmine) |

**Fakt:** senine jaotus oli kaheks: full-duplex kõnemudelid ei kutsu
tööriistu ega juhi GUI-d, tööriista- ja GUI-agendid ootavad
voorupõhist käsku ning kaskaad- ja esiplaan-taga­plaan torud ei suuda
tegevust keset täitmist usaldusväärselt peatada ega ümber suunata.
DuplexOne paneb kõik ühte 9,5B mudelisse. Full-Duplex-Bench v3
kõneldavate tööriistakutsete peal: RL versioon 55 protsenti Pass@1
ja 94,8 Tool F1, autorite sõnul kõigist avaldatud avatud kaaludega
baasjoontest ees. DuplexCUA-Ubuntu 834 episoodil 56,1 protsenti
üldedu ja 55,7 full-duplex suhtluses, 12B–19B kaskaad- ja
esiplaan-tagaplaan baasjoontest ees 2,3–3,9 korda väiksema
lõpetamisviivitusega, autorite mõõtmisel.

**Fakt:** RL ei võitnud kõiges. SFT versioon oli tööriistakutsetes
parem: 56 protsenti Pass@1 ja 96,0 Tool F1, arvutusena 1,0 ja 1,2
punkti RL-ist ees. RL kasu on seega elava töölaua mitmesammulises
täitmises, mitte tööriista valiku täpsuses. Samuti ei lähe
säilivusarv kokku üldeduga: 55,7 protsenti on 96,7 protsenti
säilivus ainult siis, kui nimetaja on umbes 57,6, mitte avaldatud
56,1 üldedu. Nimetaja on kokkuvõttes nimetamata, seega säilivust
ei tohi üldedu kõrvale samasse ritta panna.

**Tõenäoline:** see on pakkide 65, 153 ja 162 jätk: full-duplex
liigub vestlusest tegutsemisse. Katkestamine ei ole enam kõne
omadus, vaid tegevuse omadus: kasutaja ütleb keset ülesannet
"oota, mitte seda faili" ja mudel peab peatuma või ümber suunama.
Eesti keel nimetamata; kakskeelse mõõdupuu keeled on kokkuvõttes
nimetamata.

## 2. Policy lease: ühenduseta agent ei päri vana luba

| Väli | Väärtus |
|---|---|
| Nimi | When Can a Disconnected Agent Act? (arXiv 2612.41317, 24.12.2026) |
| Tegijad | Muralidhar Kurni, Ramesh Krishnamaneni |
| Tüüp | meetod, mitte baasmudel: eelarvestatud policy lease'id, ajapiiriga volituskohustused vahemällu salvestatud otsuse asemel |
| Mõõdupuu | 9 sünteetilist konfiguratsiooni, 108 ajastatud jooksu; skriptitud simulatsioon 720 ettepanekut, 3 episoodi |
| Juurdepääs | paper avalik CC BY 4.0 märgiga; koodi kokkuvõttes ei nimetata |
| Silt | Fakt (autorite mõõtmine, ilma LLM-i ja päris tööriistata) |

**Fakt:** probleem on aegunud poliitika. Agent planeerib võrguühenduseta
ja tema luba tööriista kutsuda võib olla vahepeal tühistatud.
Vahemällu salvestatud "lubatud" otsus ei tea seda. Lease on
ajapiiriga kohustus predikaadi kohta, mida volitus jõustab, ja
eelarvestatud valik maksimeerib kaalutud tõestatavaid ALLOW ja DENY
otsuseid paindlikkuse põranda all. Simulatsioonis tõestasid lease'id
92 ALLOW ja 183 DENY otsust 720 ettepanekust, null vale volitusega;
arvutusena tõestatud osa on 275/720 ehk 38,2 protsenti ja
tõestamata jääb 61,8 protsenti. Aegunud vahemälu andis samades
katsetes 136 vale luba, täielik fail-closed null. Lease'id
blokeerisid 13/78 ehk arvutusena 16,7 protsenti proovitud
poliitikauuendustest.

**Fakt:** tõestamine ja jätkamine on eri asjad. DENY-kaaluga
episoodis ei tulnud ühtegi tõestatud luba: süsteem oli ohutu ja
kasutu korraga. Kiiruseski ei ole võit puhas: tihedas binaarses
juhus semantic ACFI 50,25 ms versus otsene liides 477,39 ms ehk
9,50 korda, aga sobitatud factored kernel 30,84 ms, arvutusena
ACFI-st 1,63 korda kiirem. Autorid ütlevad ise piiri välja: ühtegi
LLM-i, tootmisagenti, päris tööriista ega füüsilist seadet ei
hinnatud. See on tingimuslik volitusvärav, mitte otsast otsani
ohutus.

**Tõenäoline:** see on paki 392 ATLAS-Scope'i paariline teisel
teljel. ATLAS-Scope küsib, kas mälu tohib argumendi määrata;
lease küsib, kas luba on veel kehtiv, kui ühendust ei ole. Mõlemad
eemaldavad otsuse mudeli käest ja panevad selle kontrollitavasse
kihti. Eesti keel nimetamata.

## 3. Memory in the Last Place: mälu alles pärast läbikukkumist

| Väli | Väärtus |
|---|---|
| Nimi | Memory in the Last Place (arXiv 2612.41406, 24.12.2026) |
| Tegijad | Mehmet Iscan |
| Tüüp | reegel, mitte baasmudel: viimase koha mälu ettemakstud kahjukontoga |
| Mudelid katses | Qwen3.5-4B ja Qwen2.5-1.5B, offline väljundite peal |
| Mõõdupuu | 274 vigast MBPP+ ja 108 HumanEvalFix funktsiooni |
| Juurdepääs | paper avalik; koodi ja litsentsi kokkuvõttes ei nimetata |
| Silt | Fakt (autorite mõõtmine ja tõestus eeldustel) |

**Fakt:** tavaline mälu läheb konteksti kohe alguses ja sobimatu
kirje võib rikkuda ülesande, mille agent üksi lahendaks. Siin töötab
mudel esimesena ilma mäluta. Alles kui kõik katsed testides läbi
kukuvad, pannakse üks kirje puhtasse konteksti viimaseks katseks ja
tulemus jääb alles ainult siis, kui see testid läbib. Viimased
katsed jagavad kontot, mille eelarve katab iga katse hinna ja
halvima kahju, kuni inimene või peidetud testid selle hindavad.
Suuremal mudelil andis viimane katse uue katse vastu netokasu
0,461 lahendatud funktsiooni läbikukkunud kohta (95 protsendi
vahemik 0,346–0,576), kui kirje sisaldas parandust. Ainult viga
kirjeldavad kirjed väiksemale mudelile olulist kasu ei andnud.

**Fakt:** kahju pool on sama täpselt mõõdetud. Valede, aga testid
läbivate parandustega 400 voo korduses hoidis eelarve 5 maksimaalse
netokahju 4,0 funktsiooni peal, ilma eelarveta 30,8; arvutusena
7,7 korda väiksem ja 87,0 protsenti vähem. Kolm omadust on
tõestatud iga kirje kohta, kui hindamised on õiged, hind ja kahju
on piiratud ning ükski ülesanne teist ei mõjuta. Testid läbinud
lahendust ei asendata kunagi. Piir on selge: kasu näidati
konstrueeritud paranduskirjetega ühel ülesandetüübil, mitte päris
mäluladu peal.

**Tõenäoline:** see pöörab mälu järjekorra ümber. Paki 392 küsimus
oli, kas mälu tohtis salvestada ja kas kustutatu on läinud; siin on
küsimus, millal mälu üldse konteksti pääseb. Vastus "viimasena,
eelarvega" ei nõua õppimist, millist kirjet usaldada. Eesti keel
nimetamata.

## 4. Süntees ja loendus

**Teooria:** kolm tööd liigutavad sama piiri: tegutsemise luba ei
ole mudeli enesekindlus, vaid ajastus ja eelarve. DuplexOne teeb
katkestamise võimalikuks keset tegevust, lease ütleb, millal
ühenduseta tegevus on tõestatavalt lubatud ja millal peab agent
vaikima, viimase koha mälu laseb mineviku sisse alles pärast
läbikukkumist ja paneb kahjule ette piiri. Register vajab iga
agentmudeli kõrvale kolme välja: kas tegevust saab keset täitmist
peatada või ümber suunata, mis juhtub loa aegumisel ühenduseta
olekus ja millises järjekorras mälu konteksti pääseb koos kahju
eelarvega.

Loendusmeetod: katmata teemad 24.12 arXivist ja 25.–26.12
uudistest, juba kaetud lipulaevad välja arvatud. Katmata 3, uut
baasmudelit 1/3 (DuplexOne 9,5B), kaalud väljas 0/3 kokkuvõtete
järgi, sõltumatu skoor 0/3, eesti keel 0/3. Uudised: Grok 4.8 ikka
ilmumata, beeta pärast jõule.

## Allikad

- DuplexOne, arXiv 2612.40869, 24.12.2026:
  https://arxiv.org/abs/2612.40869v1
- When Can a Disconnected Agent Act?, arXiv 2612.41317, 24.12.2026:
  https://arxiv.org/abs/2612.41317v1
- Memory in the Last Place, arXiv 2612.41406, 24.12.2026:
  https://arxiv.org/abs/2612.41406v1
- Grok 4.8 beeta pärast jõule, kontroll 25.12.2026:
  https://alternativekits.com/news/grok-4-8-beta-after-christmas-looped-model/
