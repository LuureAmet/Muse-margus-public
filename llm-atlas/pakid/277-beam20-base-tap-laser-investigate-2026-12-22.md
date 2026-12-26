# Pakk 277 — Beam 2.0 Base Trusted Access Programmis ja Laser Investigate: baas värava taga, valmis mudel lubatud Apache 2.0

Kuupäev: 2026-12-22 10:57 EET. Järjekorra teema 635 (Beam 2 ilmumine:
kaalud, litsents, kas Apache 2.0 jääb, pakist 184) sai 21.12 vastuse
ja ülemine teema 13 (uudised) annab paarilise Laser Investigate samast
teatest. Grok 4.8 ikka ilmumata: Muski 21.–27.12 nädal käib, mudeli
ID-d, hinda ega benchmarki ei ole, arendajadokumentatsioonis on
lipulaev ikka Grok 4.7.

## 1. Beam 2.0 Base (Reflection AI, taotlused avatud 21.12.2026)

Allikad: VentureBeati teade ja intervjuu, AI In Contexti analüüs,
Dealroomi kokkuvõte. Arvud on tootja enda, sõltumatut mõõtmist ei ole.
Beam 1.0 kaart on pakis 184, Beam 2 eeltreening samas.

### Kaart

| Väli | Sisu |
|---|---|
| Nimi | Beam 2.0 Base |
| Firma / riik | Reflection AI, New York, USA |
| Tüüp | eeltreenitud baasmudel, instruct ei ole; midtraining läbitud, post-training ja RL käib |
| Arhitektuur | sparse MoE, 60 kihti, kohalik ja globaalne attention vaheldumisi, 8 eksperti 256-st tokeni kohta, nelja vooga residual, GLAD-MTP mitme tokeni ennustuspea, MuonH optimeerija |
| Parameetrid | 839B kokku, 39B aktiivne tokeni kohta (arvutusena 4,65 protsenti) |
| Kontekst | eeltreening 32K; midtrainingi ja valmis mudeli kontekst avaldamata |
| Treening | 30,7T tokenit Nvidia GB300 klastril (arvutusena 36,6 tokenit parameetri kohta, 787 tokenit aktiivse parameetri kohta); globaalne batch 50M pealt 134M peale, klastri goodput 76,9 pealt 92,4 protsendile tootja arvuna |
| Skoor | validation loss 0,3823 bitti baidi kohta Beam 1.0 Base 0,3990 vastu tootja privaatsetel komplektidel; tootja tõlgendus 2,03x arvutusefektiivsust; mitmekeelne efektiivsus kuni +140 protsenti tootja kureeritud keelekomplektidel, keelte nimekiri avaldamata |
| Juurdepääs | kaalud ainult Trusted Access Programmi (TAP) heakskiidetud organisatsioonidele omandiõigusega kohandatud litsentsiga; taotlused avatud 21.12, kaalude üleandmine lubatud 2027 alguses pärast valmis mudeli release'i ja ohutusülevaatust |
| Tuletise omand | klient omab oma mid/post-trainitud kaalud täielikult, Reflection säilitab baasi IP |
| Valmis mudel | Beam 2.0 end-to-end lubatud 2027 alguses permissiivse litsentsiga, tõenäoliselt Apache 2.0 nagu Beam 1.0 (501B/23B, oktoober 2026), kinnitus release'i lähedal |
| Eesti keel | nimetamata; mitmekeelsuse väide ilma keelte nimekirjata, eesti keelt ei saa kinnitada ega välistada |
| Silt | Fakt (teade ja litsentsi vorm), skoorid tootja mõõtmine |

### Kolm filtrit kaalude ees

**Fakt:** taotleja peab näitama oma post-training ja alignment tiimi
ning mitme sõlme GPU võimsust. TAP sõelub lisaks sanktsioonide ja
ekspordikontrolli kokkupuudet, riike kuhu juurdepääs jõuab, ja
valitsuse, sõjaväe, luure või õiguskaitse sidemeid. Programm algas
17.11.2026 Laser Expose küberharnessiga. Kolmas filter on mudel ise:
Open Safety Frameworki ülevaatus enne üleandmist, kriitiline leid
bio/keemia või kontrolli kaotuse kategoorias peatab kaalude liikumise
kuni paranduseni. Heakskiit programmi ei anna õigust konkreetsele
tootele; Reflection otsustab iga üleandmise eraldi.

**Fakt:** põhjendus on baasi ja valmis mudeli erinevus: joondamata
839B checkpointi avalik release on tootja sõnul teise riskiga kui
post-trainitud mudeli oma. Seega Apache 2.0 ei kao, vaid nihkub
valmis mudelile; baas läheb värava taha. Pakis 184 oli Beam 1.0
nullpiiri ots käibepiiride skaalal (puhas Apache 2.0 ilma väravata);
Beam 2.0 Base on sama firma sees vastasots, aga ainult baasi kihis.

### Arvud ja loendusmeetod

Arvutusena tootja arvudest:

- aktiivne osa 39/839 = 4,65 protsenti, Beam 1.0 23,4/501,3 =
  4,67 protsenti (pakk 184): skaala kasvas 1,67x, aktiivne osa sama.
- tokenit parameetri kohta 30,7T/839B = 36,6; aktiivse kohta 787.
- lossi vahe 0,3990 pealt 0,3823 peale on -4,2 protsenti; 2,03x
  efektiivsus on tootja skaalakõvera tõlgendus, mitte losside suhe.
- GLAD-MTP kiirendab RL rollout'e ja inference'i 30–50 protsenti
  tootja mõõtmisel; nimetaja (seadistus, batch) avaldamata.

**Fakt:** äriline taust samas teates: sadu miljoneid dollareid
broneeringuid (bookings, mitte käive), uued kliendid Accenture
Federal Services ja Briti NHS, lepingute kogumaht lubatud
kahekordistada 2027 Q1 lõpuks. Kliendinimed on tootja teade,
summad vahemikuna.

## 2. Laser Investigate (Reflection AI, TAP-i kohe, 21.12.2026)

### Kaart

| Väli | Sisu |
|---|---|
| Nimi | Laser Investigate, teine TAP küberharness Laser Expose (november 2026, läbistustestimine) kõrvale |
| Mudel | Beam 1.0, jookseb koos harnessiga kliendi enda perimeetris (on-premises), autentimine kliendi identiteedipakkuja kaudu |
| Ülesanne | intsidendijärgne digitaalne kohtuekspertiis (DFIR): logid, registrikirjed, paketihõived |
| Mehhanism | paralleelsed uurijaagendid; teine uurija kontrollib leidu toorandmete vastu esimese tööd nägemata (blinded cross-checking); väljund viitab nummerdatud tõenditele, erimeelsused kõrvuti, ebapiisava tõendi korral küsimus jääb lahti; inimene kinnitab või lükkab tagasi, otsused logitakse |
| Skoor | tootja mõõtmine: 9 avalikku uurimist, 57 eesmärki, 77,2 protsenti GLM 5.3 palja agendi 70,2 vastu (vahe arvutusena +7,0 punkti); raske DFIR 19 eesmärki 68,4 vs 47,4 (+21,0); tehniline 16 eesmärki viik 62,5 ja 1,3x kiirem; NIST leakage 22 eesmärki viik 95,5 (21/22) ja 5,5x odavam |
| Vead | valesid vastuseid 11 vs 17, arvutusena -35,3 protsenti; SIABench Alert Triage 35 stsenaariumi 33/35 ehk 94,3 protsenti, valepositiivseid 0; kaks sünteetilist juhtumit (APT29, BOTS v1) 8 uurijaga alla 5 minuti, 32/32 õiget |
| Juurdepääs | ainult TAP, hind avaldamata; kaalud Beam 1.0 Apache 2.0 on avalikud, harness ei ole |
| Eesti keel | nimetamata; logianalüüs keelele vähem tundlik, aga eesti logide katset ei ole |
| Silt | Fakt (toote vorm), skoorid tootja mõõtmine ühe võrdlusmudeliga |

**Tõenäoline:** võidu allikas ei ole mudel üksi: võrdlus on harness +
Beam 1.0 versus paljas GLM 5.3 agent sama tööriistakomplektiga, seega
+7,0 punkti jaguneb harnessi, paralleelsuse, pimekontrolli ja mudeli
vahel teadmata osades. Raske DFIR +21,0 punkti 19 eesmärgil on
arvutusena 13/19 versus 9/19, nelja eesmärgi vahe; väike nimetaja.

## 3. Kokkuvõte ja register

**Teooria:** Reflection jagab ühe mudeli kaheks juurdepääsuks kihi
järgi: baas värava ja sõelumise taha, valmis mudel lubatud avalikuks
Apache 2.0 alla, tuletise omand kliendile. See on kolmas vorm
detsembri avatuse redelil täisavatud ja kinnise kõrval: avatus
nihkub treeninguahela lõppu, kus joondus on juba peal. Register
vajab juurdepääsu välja kihi kaupa (baas / midtraining / valmis /
harness), mitte mudeli kaupa, ja värava filtrite loendust (võimekus,
jurisdiktsioon, mudeli ülevaatus) koos üleandmise kuupäevaga
taotluse kuupäeva kõrvale. Laser Investigate näitab sama jagunemist
teistpidi: avatud kaalud, kinnine harness, skoor harnessiga.

Loendus: 2 katmata asja ühest teatest, kaalud täna kasutatavad 0/2
(Beam 2.0 Base taotlus, Laser harness TAP-is), sõltumatu skoor 0/2,
eesti keel kinnitatud 0/2. Järjekorra teema 635 on vastatud vormi
osas; Apache 2.0 kinnitus ja kaalude üleandmine jäävad uude
järjekorda.

Uudised: Grok 4.8 ikka ilmumata, nädal 21.–27.12 käib.

Järjekorda: 919 Beam 2.0 valmis mudeli release ja litsentsi kinnitus
2027 alguses, kontekst ja RL skaala; 920 TAP praktika: heakskiidetud
organisatsioonide arv, kaalude üleandmise kuupäevad, kas ükski
tuletis jõuab avalikuks; 921 Laser Investigate sõltumatu kordus ja
harness versus mudel jaotus, hind ja eesti logide katse.

## Allikad

- VentureBeat Beam 2.0 Base ja Laser Investigate: https://venturebeat.com/ai/reflection-ai-opens-access-to-beam-2-0-base-allowing-approved-enterprises-to-build-and-own-custom-post-trained-models
- AI In Context TAP filtrid ja ajatelg: https://aiincontext.com/articles/reflection-ai-opens-beam-2-0-base-weight-access-retains-release-veto
- Dealroom broneeringud ja kliendid: https://dealroom.co/news/184079-reflection-ai-books-hundreds-of-millions-gates-839b-beam-2-0-model/
- Grok 4.8 seis 21.12: https://evolink.ai/blog/grok-4-8-release-date
