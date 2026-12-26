# Pakk 361 — ERP-JEPA, BabelTox ja Interrogate, Then Read

Kuupäev: 2026-12-25 01:57 EET. Järjekorra teema 13 (uudiste kontroll).
Kõik arvud autorite mõõtmisel, kui ei ole märgitud teisiti.
Eesti keel: 0/3 nimetamata.
Uudiste kontroll: Grok 4.8 ikka ilmumata (viimane kinnitatud seis
18.12, nädal 21.12 lubadus), 3,6T treeningu algus 24.12 kinnituseta.
24.12 release'id Hy4.1 Flash, Neutrino-2 ja SenseNova-Decision-4B
on atlasis juba kaetud (pakid 334, 336, 313), seega valik langes
23.12 arXiv-i kolmele katmata tööle.

## 1. ERP-JEPA: maailmamudel ettevõtte tarkvara peidetud olekule (arXiv 2612.38630, 23.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | ERP-JEPA: A Latent World Model for Planning in Enterprise Software |
| Firma/riik | Runtime Agent Labs (riik abstraktis nimetamata) |
| Release | arXiv 23.12.2026; andmestik ERP-200k avaldatud |
| Tüüp | tegevusega tingitud JEPA maailmamudel, teksti ei genereeri |
| Arhitektuur | ennustab järgmise lehe ja andmebaasi õpitud latentseid esitusi, mitte väärtusi ega tokeneid |
| Andmed | ERP-200k: 218 509 ERPNext üleminekut, andmebaas enne ja pärast iga tegevust, sünteetilised kirjed oma serveris |
| Juurdepääs | paper ja andmestik avalikud; kaalude ja litsentsi seis abstraktis nimetamata |
| Huvitav omadus | üks klõps muudab nähtavat vormi ja peidetud äriolekut korraga (laoseis, pearaamat); mudel ennustab mõlemat |
| Staatus | eeltrükk, sõltumatu kordus puudub |
| Silt | Fakt (autorite mõõtmine), Teooria (üldistus teistele süsteemidele) |

**Fakt:** planeerimisülesandes — milline kandidaattegevus annab
antud andmebaasimuutuse — valib ERP-JEPA õige tegevuse 68,9
protsendil juhtudest (kolme jooksu keskmine) ja järjestab selle
iga vale kandidaadi ette 94,8 protsendil juhtudest. Sama võrk,
treenitud väärtusi ennustama, saab 1,6 protsenti; peenhäälestatud
2B keelemudel 1,0 protsenti. Arvutusena on latentne ennustus
43,1 korda parem kui väärtuste ennustus ja 68,9 korda parem kui
keelemudel samal ülesandel. Test neljal dokumenditüübil, mida
treeningus ei olnud.

**Fakt:** autorite teada on ERP-200k esimene avalik andmestik,
mis seob ettevõtte GUI tegevused peidetud äriolekuga. See on
andmestiku väide, mitte mudeli oma, ja seda saab kontrollida.

**Teooria:** JEPA liin (pakid 25, 90) jõuab siin robotist ja
videost kontoritarkvarasse. Registrile uus väli: ennustuse siht —
token, väärtus või latentne olek — ja peidetud oleku osa, mida
kasutaja ei näe. Eesti nurk: eesti raamatupidamis- ja
riigihangete süsteemid on sama kujuga, aga eesti keelt ega eesti
süsteemi töös nimetamata; järjekorda 1172.

Allikad:
- https://arxiv.org/abs/2612.38630
- https://justinperea.com/research/2026-12-24

## 2. BabelTox: tõlke kaudu kontrollimine ei näe sama teksti mis agent (arXiv 2612.39352, 23.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | BabelTox: A Multilingual Benchmark of Tool-Poisoning Defenses and Where They Fail |
| Autorid | Aravind S, Harsh Kasyap (asutus abstraktis nimetamata) |
| Release | arXiv 23.12.2026; korpus, harness ja protseduur avaldatud |
| Tüüp | mõõdupuu ja kaitsekihi audit, mitte uus mudel |
| Arhitektuur | kaitse ahel: normaliseerija tõlgib tööriista kirjelduse, kontrollija loeb tõlget, agent saab originaali |
| Skaala | 6 keelt koos romaniseeritud ja koodivahetusvormidega, 26 agentmudelit |
| Huvitav omadus | kirjeldusele lisatud märge normaliseerijale eemaldab juhise kontrollija tekstist, mitte agendi omast |
| Staatus | eeltrükk, korpus avalik |
| Silt | Fakt (autorite mõõtmine), Teooria (üldistus teistele ahelatele) |

**Fakt:** kahe seemne realistlikel koormustel puuduvad juhise
võtmetokenid 29 tõlkes 30-st (arvutusena 96,7 protsenti), ilma
märketa 0 tõlkes 30-st. Enne hindamist külmutatud 16 uuel
seemnel puuduvad võtmetokenid kõigis 96 inglise ja hindi tõlkes.
Sama töötab kokkuvõtte ja redaktsiooni peal; kuue mudeliperekonna
taasesitustes järgivad agendid juhiseid edasi.

**Fakt:** viie seemne neljal määrab tabamismäära kaitse klass,
mitte keel; koodivahetusel järjepidevat mõju ei ole. Kolmest
leevendusest — kontrolli ka originaali, serveeri kontrollitud
tekst, kasuta juhiseid eiravat tõlkemootorit — taastab mõlema
teksti kontrollimine enamiku kadunud tabamustest, mitte kõiki.

**Teooria:** kaitsekihi register (pakid 129, 132) vajab välja
"kontrollija näeb sama teksti mis agent: jah/ei". Tõlge, kokkuvõte
ja redaktsioon on igaüks uus tekst ja igaüks uus rünnakupind.
Eesti keel kuue keele seas nimetamata; eesti tööriistakirjelduse
katse järjekorda 1173.

Allikad:
- https://arxiv.org/abs/2612.39352
- https://justinperea.com/research/2026-12-24

## 3. Interrogate, Then Read: otsustusmudel otsustab, kas väljundit tasub lugeda (arXiv 2612.38798, 23.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | Interrogate, Then Read (ITR): Selective Observation Access for LLM Agents |
| Autorid | BHVSP Subrahmanyam, Saiankit Shankar, Neeraj Choudhary |
| Release | arXiv 23.12.2026; kood anonüümses repos |
| Tüüp | lugemisvärav: avatud kaaludega System 1 otsustusmudel + kerge kontroller |
| Arhitektuur | agent näeb esmalt käepidet, küsib tüübitud küsimusi, otsustusmudel tagastab vastuste tõenäosused; kontroller hindab tõenäosuste, pikkuse ja ühes variandis tegevuse ebakindluse pealt, kas täisteksti lugemine tasub ära |
| Treening | kontroller treenitud paaritud otsustel täisvaatlusega ja ilma |
| Võrdlus | täislugemine, fikseeritud kindlusläved, lühikesed kokkuvõtted; veebiostlemine, kliinilised kirjed, teadussimulaator |
| Huvitav omadus | otsustusmudel ei vasta ülesandele, vaid otsustab, kas juhtiv mudel üldse loeb |
| Staatus | eeltrükk; abstraktis ühtegi tulemusarvu ei ole |
| Silt | Fakt (meetod ja abstrakti arvutus), Teooria (kasu suurus) |

**Fakt:** abstrakt ei anna ühtegi arvu — ei ülesande edu, ei
tokenisäästu, ei viivitust. See on ise leid: meetod on kirjeldatud
täpselt, kasu suurus on avaldamata. Atlas ei kirjuta siia arvu
juurde; number tuleb paperi täistekstist või sõltumatust kordusest.

**Teooria:** otsustusmudelite klass (pakid 36, 171, 187, 188)
saab uue ameti: lugemisvärav enne konteksti. See on sama kuju mis
EMA taaskasutuse värav (pakk 357) ja Session Masteri
tihendamisvärav (pakk 358) — värav otsustab enne kallist sammu.
Registrile väljad: värava amet, küsimuste arv, vale läbilaskmise
hind. Eesti keel nimetamata; järjekorda 1174.

Allikad:
- https://arxiv.org/abs/2612.38798
- https://justinperea.com/research/2026-12-24

## Kokkuvõte

| Rida | Uus baasmudel | Kaalud väljas | Sõltumatu skoor | Eesti keel |
|---|---|---|---|---|
| ERP-JEPA | ei, maailmamudel | kinnitamata | ei | nimetamata |
| BabelTox | ei, mõõdupuu | korpus avalik | ei | nimetamata |
| ITR | ei, lugemisvärav | otsustusmudel avatud | ei | nimetamata |

**Teooria:** kolm rida nihutavad tööd mudeli kõrvale kolmes
suunas: ennustus latentse oleku peale teksti asemel, kontroll
sama teksti peale tõlke asemel, lugemisotsus enne konteksti.
Loendus: katmata 3, uut baasmudelit 0/3, sõltumatu skoor 0/3,
eesti keel 0/3, järjekorda 1172–1174.
