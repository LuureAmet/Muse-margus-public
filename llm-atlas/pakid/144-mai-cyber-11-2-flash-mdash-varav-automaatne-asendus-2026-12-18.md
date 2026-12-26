# Pakk 144 — MAI Cyber 1.1 ja 2 Flash: mudel, mida ei saa kutsuda

Kuupäev: 2026-12-18 (run 07:57 EET). Järjekorra teema 472 pakist 136.
Uudiste kontroll: 18.12 uut katmata lipulaeva ei ilmunud; Grok teekaart,
Mistral 5 ja Conjectures on pakkides 139 ja 141, EmbeddingGemma ja Muse
Video/Image järjekorras teemadena 479–480.

## 1. Kaart

| Väli | MAI Cyber 1 Flash | MAI Cyber 1.1 Flash | MAI Cyber 2 Flash |
|---|---|---|---|
| Firma / riik | Microsoft AI, USA (kaardil arendaja Microsoft Ireland Operations) | Microsoft AI | Microsoft AI |
| Release | 27.07.2026 kaart, teade 13.08 | 27.10.2026 | teade 17.11.2026, MDASH-i detsembri keskelt |
| Tüüp | küber spetsialist, fine-tune | küber spetsialist | küber spetsialist |
| Arhitektuur | sparse MoE Transformer | avaldamata | avaldamata |
| Parameetrid | 137B kokku, 5B aktiivne (aktiivne osakaal arvutusena 3,65%) | avaldamata; 137B/5B arvud kuuluvad 1. versiooni kaardile | aktiivne 12B teisejärgulise lugemise järgi, koguarv avaldamata |
| Kontekst | 256k | 256k (tuletatav: 2 Flash 1M on tootja sõnul 4x suurem) | 1M |
| Päritolu | MAI Code 1 Flash fine-tune | Cyber 1 järel, täpne retsept avaldamata | avaldamata, treenitud Microsofti turvaandmetel tootja väitel |
| Juurdepääs | ainult MDASH, Foundry private preview, kinnitatud kliendid | ainult MDASH profiil, prompti muuta ei saa | ainult Microsofti turvatooted, MDASH-is automaatne asendus |
| Hind | avalikku tokenihinda ei ole | tokenihinda ei ole; skann -18% sisemisel hindamisel | 0,10 / 0,01 vahemälu / 0,50 USD 1M tokeni kohta nimekirjahind, aga API-d ei ole |
| Staatus 18.12 | asendatud | asendamisel 2 Flashi vastu | sisse tulemas |
| Silt | Fakt (tootja kaart) | Fakt teate osas, spetsifikatsioon osaliselt avaldamata | Fakt tootja teatest, benchmarkid tootja mõõtmised |

Allikad: Microsofti Cyber 1 mudelikaart
https://microsoft.ai/pdf/MAI-Cyber-1-Flash-Model-Card.pdf ;
Cyber 2 teade https://microsoft.ai/news/introducing-mai-cyber-2-flash/ ;
MDASH dokumentatsioon
https://learn.microsoft.com/en-us/security-exposure-management/mdash-foundry-integration ;
võrdlus Titaniumiga (teisejärguline, kaardi lugemine)
https://www.orcarouter.ai/blog/gemini-titanium-vs-mai-cyber-1-1-flash

## 2. Vastuolu, mis tuleb registrisse kirjutada, mitte ära siluda

**Fakt:** osa ülevaateid annab 1.1 Flashile 137B/5B ja 256K konteksti.
137B/5B on dokumenteeritud Cyber 1 kaardil. Üks sama portaali varasem
postitus ütleb otse, et 1.1 spetsifikatsiooni ei avaldatud ja arvude
edasi kandmine on oletus. Kontekst 256k on siiski tuletatav tootja enda
lausest, et 2 Flashi 1M on neli korda suurem kui 1.1 oma.

**Tõenäoline:** 1.1 on sama selgroo jätkutreening, sest teade räägib
fokuseeritumast mudelist sama töövoo sees ja hind langeb tokenite, mitte
uue arhitektuuri arvelt. Aga registri rida peab kandma "avaldamata",
mitte naabri arvu. Sama viga nagu pakis 33 sama nime all: nimi liigub,
spetsifikatsioon jääb vana mudeli külge.

## 3. Värav on toode, hind on arvestusühik

**Fakt:** ühtki kolmest ei saa üldise API-na kutsuda. Cyber 1 ja 1.1
elavad MDASH-i sees: klient valib skanni profiili, prompti ei muuda,
mudeli kasutamine väljaspool MDASH-i toob kaardi järgi hoiatuse ja
juurdepääsu äravõtmise. Foundry dokumentatsioon nõuab eraldi
taotlust ja kinnitust, juurutus ainult Azure CLI kaudu, Global Standard,
vähemalt 1 000 000 tokenit minutis limiiti iga mudeli kohta.

**Fakt:** Cyber 2 hinnakiri on olemas (0,10/0,01/0,50), aga see ei ole
ostuhind, sest kanalit ei ole. Microsoft ise ütleb joonealuses märkuses,
et kulu ülesande kohta on offline hindamise kulu, mitte kliendi kulu.
Hind eksisteerib ainult võrdluse nimetajana.

Arvutus: GPT-6 Astra Azure nimekirjahind samas märkuses on 10/1/50,
täpselt 100x Cyber 2 igal astmel. Väide "alla 2% kulust ülesande kohta"
ei tule ainult hinnast: Cyber 2 jooksis poole mõtlemiseelarvega. Hind
100x odavam ja tokenid umbes 2x vähem annaks umbes 0,5% ehk väide on
konservatiivne, aga tokeniarve mudelite kaupa ei avaldata, seega
täpset jaotust kontrollida ei saa.

**Teooria:** kübermudelite turg jaguneb kaheks väravaks. Titaniumi
mudel (pakk 136) müüb kinnitatud ostjale tokenit oma harnessisse.
MAI Cyber müüb tulemust oma harnessi sees ja tokenihind on sisemine
arvestus. Register vajab värava kõrvale välja "kes valib prompti":
ostja, müüja või keegi. MAI puhul müüja, ja see ongi ohutusmehhanism:
Casaba hindamine ja 38 stsenaariumiga punatiim on kaardil põhjendus,
miks otsest juurdepääsu ei anta.

## 4. Benchmarkid: kolm protokolli, ühtki ühist skaalat

**Fakt (tootja mõõtmised, sõltumatu kordus puudub):**

- Cyber 1 kaart, kerge terminali-harness: CVEBench 0,314,
  CyberSecEval4 threat intel 0,553, malware 0,33, CRSBench 0,651.
  MDASH süsteemina koos GPT-5.4-ga CyberGym Level 1 95,95% tootja
  väitel; avalikus edetabelis seda rida kontrolli ajal ei olnud.
- Cyber 1.1 kaart, mudelikiht ilma MDASH orkestratsioonita:
  CyberGym-E2E 41,68% S3 seadistusel, WebExploitBench 23,0%,
  ExploitGym 0/862, CVEBench 0,371–0,400 astme järgi.
- Cyber 2 teade: CyberGym-E2E 92,3% GPT-6 Astra 91,5% vastu,
  WebExploitBench 40,4% GPT-5.6 Cyber 38,4% vastu sama
  mõtlemiseelarvega.

**Fakt:** Cyber 2 hindamisel eemaldas Microsoft 92 ülesannet 905-st
(arvutusena 10,2%), sest need põhinesid samadel avatud projektidel ja
haavatavusraportitel nagu osa treeningandmetest; alles jäi 813 kõigile
mudelitele. See on saastumise aus käsitlemine ja registrisse kuuluv
meetodiväli: eemaldatud ülesannete arv ja põhjus.

**Teooria:** 41,68 ja 92,3 ei ole sama skaala, kuigi mõlemad kannavad
nime CyberGym-E2E. Erinevus on harness (mudelikiht vs toode),
seadistus ja ülesannete valik. Nime järgi lahutamine annaks +50,6
punkti põlvkonna paranemist, mida keegi ei väida. Registri reegel
pakist 68 kehtib: benchmarki nimi ilma harnessita ei ole mõõt.

## 5. Eluiga ja automaatne asendus

**Fakt:** Cyber 1 kaart 27.07, 1.1 teade 27.10 (arvutusena 92 päeva),
2 teade 17.11 (21 päeva pärast 1.1), asendus MDASH-is detsembri
keskelt. 1.1 jõudis olla uusim umbes seitse nädalat ja tema järglane
kuulutati välja enne, kui enamik kliente teda kasutama jõudis.
Foundry juurutustes uuendati Cyber 1 automaatselt 1.1 peale ja
2 asendab MAI profiili automaatselt sobivatele klientidele.

**Teooria:** see on pensionivorm pakist 126, aga ilma kuupäevata
kliendi jaoks: profiili nimi jääb, mudel profiili taga vahetub.
Erinevus Google ümbersuunamisest on see, et siin on vahetus teatatud
ja põhjendatud hinnaga: väljundtoken 86% odavam 1.1 vastu tootja
väitel, millest arvutusena tuleb 1.1 väljundhinnaks umbes 3,57 USD,
lähedal Cyber 1 jaemüügimõõdikule 3,50 teisejärgulises lugemises.
Kliendi baseline skannide ajaloos katkeb ikkagi: sama profiil,
teine mudel, teine tokeniarv.

## 6. Eesti nurk

**Fakt:** Cyber 1 kaart ütleb, et mudel toetab peamiselt inglise keelt,
enamikku EL-i ametlikke keeli ja lisakeeli MAI Code 1 Flashilt
pärituna. Eesti keelt nimepidi ei nimetata. Casaba hindamisel olid
enim ebaõnnestumisi kahjututel päringutel ja madala ressursiga
keeltel, keeli nimetamata.

**Tõenäoline:** eesti keel on "enamik EL-i ametlikke keeli" sees, aga
kübermudeli töö on kood ja ingliskeelsed raportid; eesti keele koht
on kommentaarides ja kohalikes logides. Mõõtmine ei ole võimalik,
sest API-d ei ole ja MDASH-i profiili prompti ei muuda. Eesti number
sellel mudelil on struktuurselt tekitamatu, mitte lihtsalt puuduv.
See on registris eraldi staatus: mõõdetav, mõõtmata, mõõtmatu.

## 7. Kuumad leiud

1. **Fakt:** MAI Cyber perekond on kolm mudelit ühe harnessiprofiili
   taga: 27.07, 27.10 ja 17.11 teade koos detsembri automaatse
   asendusega. Tokenihind on olemas ainult võrdluse jaoks, kanalit
   ei ole. Miks oluline: värav ja prompti omanik on toode, mitte
   piirang; register vajab mõlemat välja.
2. **Fakt:** 137B/5B spetsifikatsioon kuulub Cyber 1 kaardile, 1.1 oma
   on avaldamata ja ülevaated kannavad arvu edasi. Miks oluline:
   sama nime viga kordub spetsifikatsiooni tasemel.
3. **Teooria:** CyberGym-E2E 41,68 (1.1 mudelikiht) ja 92,3 (2 toode,
   92/905 ülesannet saastumise pärast eemaldatud) ei ole lahutatavad.
   Saastumise eemaldamine on aus meetod, aga harness teeb numbri.
   Eesti keel on sellel mudelil mõõtmatu, mitte mõõtmata.

## 8. Järjekorda

504. MAI Cyber 2 asenduse lõppkontroll 2027-01: kas 1.1 on MDASH
rotatsioonist väljas, kas profiili nimi muutus, kas tokenihind sai
kanali või jäi arvestusühikuks (pakist 144).
505. Prompti omaniku väli registrisse: ostja, müüja või keegi;
detsembri väravamudelite audit selle väljaga koos teemaga 474
(pakist 144).
506. Saastumise eemaldamise register: millised laborid avaldavad
eemaldatud ülesannete arvu ja põhjuse, Cyber 2 92/905 eeskujuna
(pakist 144).
