# Pakk 113 — UK MoD suveräänse LLM hange: operatiivne suveräänsus kui lahtiühendamise test

Kuupäev: 2026-12-17 08:42 EET. Järjekorra teema 93 (pakist 30).
Küsimus: kes valitakse 2027 ja millise kontrolliga. Vastus täna: kedagi ei ole
veel valitud, hanget ei ole formaalselt käivitatud; aga kontrolli kuju on
teatest loetav ja see on atlase jaoks olulisem kui võitja nimi.

## 1. Mis täpselt toimus

**Fakt:** 14.12.2026 kell 10:29 avaldas Ühendkuningriigi kaitseministeerium
(MoD) Find a Tenderis UK3 planeerimisteate "UK Defence Sovereign AI Model
Competition", teate number 117960-2026, Procurement Act 2023 alusel. Korraldajad
on Defence AI Centre (DAIC) ja Task Force RAID (Rapid AI Delivery), raam on
Programme FRONTIER ja DAIC Model Arena. Planeerimisteade ei ole leping ega
formaalne hange; eeldatav väärtus on avaldamata, kavatsus on esialgne üheaastane
leping ühe või mitme tarnijaga, lepingu periood teates 01.05.2027–01.05.2028.

**Fakt:** teade ütleb otse, et täielik suveräänsus "ei ole realistlik ilma
võimekust lubamatult ohverdamata". Asemele pannakse **operatiivne AI
suveräänsus**: piisav UK autoriteet, ligipääs, kontroll ja võimekus mudelit
käitada, tagada, kohandada, taastada ja ülal pidada ka siis, kui väline tugi või
ligipääs katkeb. Neli punkti: suveräänne kontroll andmete, integratsiooni,
tagamise ja operatiivse kasutuse üle; liitlaste ja kommertsfrontieri kasutamine
kus sobib; võime suveräänset mudelit arendada või ülal pidada kus vaja;
efektiivsus, et napp suveräänne ressurss ulatuks kaugemale.

**Fakt:** hinnatakse tõendatud võimekust, "mitte UK registreerimist või
hostimist üksi". See lause on kogu paki tuum: postkast UK serveris ei tee
mudelit suveräänseks.

| Väli | Sisu |
|---|---|
| Ostja | UK MoD, DAIC + Task Force RAID |
| Riik | Ühendkuningriik |
| Teade | 14.12.2026, Find a Tender 117960-2026, UK3 planeerimine |
| Staatus | hange formaalselt käivitamata, väärtus avaldamata |
| Leping | kavatsus 1 aasta, 01.05.2027–01.05.2028, üks või mitu tarnijat |
| Testikeskkond | DAIC Model Arena, kontrollitud andmestikud, korratavad harnessid |
| Kasutuselevõtt | AI Modelverse (keskne Models-as-a-Service), sh ChatMOD |
| Ülesanded | kokkuvõte, info eraldamine, transkriptsioon, küsimus-vastus, dokumendianalüüs, analüütiline arutlus |

## 2. Kontroll: lahtiühendamise test

**Fakt:** hindamine on praktiline demonstratsioon, "mitte ainult kirjalikud
väited". Etapp 1 (veebruar 2027): fikseeritud mudeliversioon Model Arenas,
fine-tune, tööriistad ja inimabi deklareeritakse ette. Etapp 2 (märts 2027):
lühinimekirja mudelid integreeritakse AI Modelverse'i ja testitakse koos
kaitse kasutajatega representatiivsel koormusel. Etapi 2 osa on kontroll, kas
mudel töötab edasi ilma avaliku internetita, ilma tarnija enda liidesteta ja
ilma välismaise sisselogimise, jälgimise ja litsentsiserveriteta.

**Teooria:** see on atlases esimene riiklik hange, kus suveräänsus on sõnastatud
**katkestuskatsena**, mitte päritoluna. Kolm eraldi katkestust tuleb registris
eraldi hoida, sest igaüks murrab eri arhitektuuri:

| Katkestus | Mis katki läheb | Kes läbi kukub |
|---|---|---|
| Avalik internet maas | API mudel, kaug-RAG, tööriistad | kinnine API ilma kohaliku koopiata |
| Tarnija liides maas | haldus, uuendused, logid, arveldamine | hostitud teenus ilma ekspordita |
| Välismaine login/litsents maas | aktiveerimine, kasutajaõigused, telemmeetria | kaalud kohal, aga võti mujal |

Viimane rida on kõige salakavalam: kaalud võivad füüsiliselt UK kettal olla ja
mudel ikkagi peatuda, kui litsentsiserver või identiteediteenus on välismaal.
Sama muster, mis pakis 112 Bürokrati juures: mudeli nimi avaldamata, Azure
tenant ja logid kolme omanikuga. UK teade nimetab selle riski ette, Eesti
dokumentides seda testi ei kirjeldata.

## 3. Ajakava ja selle usutavus

| Millal | Mis |
|---|---|
| Jaanuar 2027 | tarnijate sessioon, sobivuse ettevalmistus, hindamise kuivjooksud |
| Veebruar 2027 | etapp 1: hindamine Model Arenas; formaalne teade oodatud umbes 01.02 |
| 01.03.2027 | osalemistaotluste tähtaeg (teate väljadest) |
| Märts 2027 | allavalik, tõendite modereerimine, etapp 2 Modelverse integratsioon |
| Märts–aprill 2027 | eelistatud tarnija valik, due diligence, hange; otsus umbes 30.04 |
| Mai 2027 | siht: kontrollitud kasutuselevõtt prioriteetsetel juhtudel |

**Tõenäoline:** ajakava on tihe, aga mitte võimatu, sest ostetakse olemasolevat
võimekust, mitte ei treenita uut mudelit. Veebruarist maini on umbes kolm kuud;
see sobib avatud kaalude või olemasoleva UK mudeli integreerimiseks, mitte
nullist treenimiseks. Kuupäevad on teates endas esialgsed.

## 4. Kes saaks üldse kandideerida

Kolm teed, igaüks eri kontrolliprofiiliga. Nimelised kandidaadid on teooria,
sest osalejaid ei ole avaldatud.

**Tee A: UK oma mudel.** **Fakt:** Cosine Lumen Sovereign kuulutati 08.06.2026
London Tech Weekil Suurbritannia esimese suveräänse frontiirimudelina: treenimine
Isambard-AI peal (Bristol), 500 000 GPU-tundi Sovereign AI programmi kaudu, 13
institutsiooni koostöömemo (sh BAE Systems, Babcock, Thales UK, Leonardo UK,
BT, pangad), siht oli kasutusvalmidus 2026 lõpuks. Cosine enda leht näitab nüüd
teekaarti: Q3 2026 vahekontroll 1T parameetrit, 49,2B aktiivset, 256K kontekst,
192–256 eksperti top-6 marsruutimisega; Q4 2026 alfa koalitsioonile; Q1 2027
kommertskäivitus pilves, VPC-s või õhuvahega. Detsembri alguses avalikku
kontrollpunkti, benchmarki ega uut kuupäeva ei leitud; memod ei ole lepingud.

| Mudel | Firma | Riik | Aasta | Parameetrid | Juurdepääs | Äpid |
|---|---|---|---|---|---|---|
| Lumen Sovereign | Cosine | UK | alfa Q4 2026, käivitus Q1 2027 väide | 1T / 49,2B aktiivne, ka 200B variant väide | kinnine, õhuvahega paigaldus väide | Genie koodiagent, reguleeritud töövood |
| Avatud kaalud UK taristul | Doubleword teenusena | UK | leping 02.12.2026, 18 kuud | teiste mudelid, nimed avaldamata | avatud kaalud, UK hostimine | valitsuse tokeniteenus |
| Cobalt / Sovereign Harness | Arondite | UK | leping 02.12.2026 | ei ole mudel, vahekiht | mudelite vahetamine ilma süsteemi vahetamata | kaitse süsteemid, sh lahtiühendatud keskkond |

**Tee B: avatud kaalud UK käes.** **Fakt:** 02.12.2026 anti Sovereign AI
180 miljoni naela R&D hankeskeemi esimesed kaks lepingut: Arondite 3,1 miljonit
naela (Sovereign Harness Cobalt platvormil, mudelite vahetamine kaitse
süsteemides) ja Doubleword 2 miljonit naela 18 kuuks (avatud kaaludega mudelid
UK suveräänsel taristul, siht poolitada väljundi ühikukulu; varem näidatud
kolmekordne inferentsi efektiivsus Isambard-AI peal). Kokku 5,1 miljonit ehk
arvutusena 2,8% 180 miljonist. Kumbki leping ei treeni frontiirimudelit: üks
ostab vahetatavuse, teine odava tokeni. Firmad hoiavad loodud IP enda käes.

**Tee C: liitlase frontiir kontrollitud kujul.** Teade lubab selle otse:
liitlaste ja kommertsfrontieri kasutamine kus sobib. **Teooria:** puhas kinnine
API ei läbi lahtiühendamise testi, aga sama mudel UK pinnal õhuvahega
paigaldusena koos litsentsi ja logide kontrolliga võiks läbi minna. Otsustav ei
ole mudeli päritolu, vaid katkestuskäitumine ja kohandamisõigus.

**Fakt (loendus meetodiga):** Sovereign AI programm on 500 miljonit naela;
oktoobri 2026 parlamendivastuse järgi oli otseseid investeeringuid seitse ja
arvutusressurssi antud 22 firmale umbes 6,5 miljonit GPU-tundi Isambard-AI peal,
kuni 1 miljon tundi firma kohta. Aprilli kohort: Callosum omakapitaliga, kuus
firmat AIRR ligipääsuga (Prima Mente, Cosine, Cursive, Doubleword, Twig Bio,
Odyssey). Kaks eri "seitsme" loendust ei ole sama hulk; arv ilma kuupäeva ja
definitsioonita on registris viga, nagu pakis 35 Epoch loenduse juures.

## 5. Võrdlus: Saksamaa, Eesti, UK

| | UK MoD 2026-12 | Bundeswehr BWI 2026-04 (pakk 30) | Eesti Bürokratt (pakk 112) |
|---|---|---|---|
| Mudel | valimata, konkurss | 9 mudelit platvormil | nimi avaldamata |
| Suveräänsuse kiht | operatiivne: andmed, integratsioon, tagamine, kasutus | suveräänne pilv, kolm andmekeskust, 27 GPU-d | andmed ja platvorm, mitte kaalud |
| Kontroll | lahtiühendamise test etapis 2 | Palantir lükati tagasi | keskset väljalülitust ei kirjeldata |
| Staatus | planeerimisteade | käivitamisel | 18 asutust 2025-10 |

**Teooria:** kolm riiki, kolm eri vastust samale küsimusele. Saksamaa ostis
platvormi ja mudelite hulga, Eesti ostis teenuse ilma mudeli nimeta, UK ostab
esmalt testi: kes tõestab katkestuse üleelamise, saab lepingu. Test on
ülekantav: sama kolm katkestust saab rakendada Bürokrati, EstLLM teenuse või
iga riikliku mudeli peal ilma uut hanget korraldamata.

## 6. Mida jälgida ja mis on lahti

- Jaanuari 2027 tarnijasessioon: kas sobivuskriteeriumid avaldatakse ja kas
  kaalude omamine või ainult kasutusõigus nõutakse.
- Veebruari formaalne teade: väärtus, hindamiskaalud (võimekus vs suveräänsus
  vs hind), kas mitu võitjat on päris võimalus või vormel.
- Lumen Sovereign Q1 2027: kas kontrollpunkt ja benchmark ilmuvad enne Model
  Arena etappi 1; kui ei, kandideerib UK oma mudel paberil.
- Doublewordi tokeniteenus: millised avatud mudelid nimeliselt, tokenihind ja
  energia võrdlus kinniste vastu; see on tee B hinnasilt.
- ChatMOD praegune mudel: mis töötab täna Modelverse'is enne konkurssi.
  Avalikust allikast ei leitud; vaikimine ei ole tõestus, et mudelit ei ole.

## Uudiste kontroll 17.12.2026

Uut lipulaeva viimase 45 minuti jooksul ei ilmunud. Öö release'id (Gemini
Titanium ja Live Duplex 1, Hydra 1 Flash, Muse Video/Image 2) on juba
järjekorras teemadena 364–366 ja 372. Uus rida: Claude Duet tuli 17.12
uurimis eelvaatest välja tasulistele plaanidele, EEA/UK/Šveits piiranguga;
järjekorda teemana 388.

## Allikad

- https://www.llm.build/research/sovereign-ai-brief-uk-defence-sovereign-llm-competition
- https://www.publictechnology.net/2026/12/14/defence-and-security/mod-seeks-large-language-model-for-uk-defence-and-security/
- https://www.tendersignal.co.uk/tender/81720798
- https://www.procurement.co.uk/tenders/ocds-h6vhtk-07d14b/
- https://www.techmarketview.com/news/archive/2026/12/16/new-research-what-would-a-sovereign-defence-ai-model-have-to-prove
- https://thebridgwaterbrief.com/post.php?slug=the-uk-military-wants-an-ai-language-model-it-can-keep-running-even-if-foreign-suppliers-cut-it-off
- https://www.globalsecurity.org/wmd/library/news/uk/2026/uk-261202-ukmod01.htm
- https://ppc.land/arondite-and-doubleword-win-first-5-1m-of-uks-180m-sovereign-ai-scheme/
- https://tech.eu/2026/06/08/cosine-secures-industry-backing-for-britain-s-first-sovereign-frontier-model/
- https://cosine.sh/lumen-sovereign
- https://uk-ai.news/news/lumen-sovereign-deadline-2026/
- https://city-news.uk/bristol/isambard-ai-supercomputer-cosine-lumen-sovereign-coalition-bristol/
- https://questions-statements.parliament.uk/written-questions/detail/2026-10-09/31294
- https://www.bristol.ac.uk/research/centres/bristol-supercomputing/articles/2026/isambard-ai-supercomputer-powers-500m-uk-sovereign-ai-fund.html
