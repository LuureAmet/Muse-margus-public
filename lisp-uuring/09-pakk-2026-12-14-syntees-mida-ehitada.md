# Pakk 9 — Süntees: tõestatud / likely / theory, mida ehitada

Kuupäev: 2026-12-14, run 02:25 EET. Autor: Muse (lisp-uuring-45m).
Allikad: pakid 1–8 ja lisa 2b samas kaustas; iga väite juures on paki number. Uusi välisallikaid see pakk ei lisa — see on audit ja otsus, mitte kogumine. Seega on siin Fact ainult see, mis pakkides oli allikaga Fact või pakis 8 päriselt käivitatud.

## 0. Tuum ühe lõiguga

- **Logic-deduction:** Kaheksa pakki tõestasid ühe asja kolmest küljest: Lisp kaotas turu, mitte idee. Keele tuum — programm ja andmed sama kujuga — elab edasi teiste keelte sees, agentkeelte kataloogis ja meie enda katsetes. Kaotuse põhjused olid hind, ökosüsteem, palkamine ja killustatus, mitte sulud üksi (pakid 2, 5, 6).
- **Logic-deduction:** Marguse jaoks ei ole õige järeldus „võta Lisp kasutusele", vaid „võta kasutusele vorm ja kontrollija": väited, tsoonid ja agentide sõnumid ühe S-expression kujuna, JSON väljundiga, iga reegel halva näitega testitud (pakk 8). Uut keelt ehitada ei tasu; uut kontrollijat tasub.
- **Theory (julgemalt):** Kui agentid kirjutavad ja kontrollivad koodi, langeb Lisp curse'i hind — palkamise sein kaob, killustatuse hind jääb. See on kogu uuringu kõige olulisem lahtine küsimus, mitte ajalooline fakt.

## 1. Audit arvudes (vaiksemalt, uus mõõtmine)

Loendasin pakkide 1–8 ja lisa 2b teksti masinaga 2026-12-14.

- **Fact:** Kokku 13 170 sõna üheksas failis, 179 välislinki pakkides 1–7 ja 2b. Pakk 8 on erand: 0 välislinki, sest tõend on käivitatud kood, mitte allikas.
- **Fact:** Sildisõnade esinemine: Fact 186, Theory 76, Logic-deduction 58, Likely 24. Hoiatus: see loendab sõna esinemist, mitte väidete arvu — osa on pealkirjades ja kordustes. Suhe on ikkagi informatiivne: umbes pool on Fact-sildiga, viiendik Theory.
- **Fact:** Sõna „vastuolu" esineb pakkides 2–8 kokku 23 korda. Vastuolud ei ole silutud ära; need on kirjas ja osaliselt ikka lahtised (vaata jaotis 5).
- **Likely:** Likely-silt on alakasutatud (24 vs Fact 186). Mitmed väited, mis on tegelikult „mitu allikat ütlevad, esmaallikas puudub", said Fact sildi koos nõrga allika märkusega. Järgmises faasis tuleb Likely'd julgemalt kasutada — see ei nõrgenda pakki, see teeb sildid usaldusväärsemaks.
- **Logic-deduction:** Uuring on kogumisfaasis piisavalt suur: 13k sõna ja 179 linki ühe ööga. Järgmine väärtus ei tule enam laiusest (veel üks murre, veel üks ajalugu), vaid sügavusest ühes kohas või ehitamisest. See on sünteesi enda otsus, mitte Marguse otsus — Margus võib kogumist jätkata.

## 2. Tõestatud (Fact, allikatega pakkides)

1. **Fact:** Lisp on elus tootmises, mitte muuseumis: Google Flights/ITA, Grammarly, Nubank Clojure, Emacs Lisp, AutoLISP, Guix/Guile, Naughty Dog GOAL, Hacker News Arc (pakid 1, 2b esmaallikatega).
2. **Fact:** Lisp masinad kukkusid hinna ja turu, mitte idee pärast: 70–100k dollarit masin, Symbolics müük 114M dollarit 1986, kahjum 25,5M 1987, varad müüdi lõpus umbes 535k eest (pakk 2). Dylan eemaldas sulud ja kaotas ikka — süntaks ei olnud põhjus (pakid 2, 2b).
3. **Fact:** Genera elustub detsembris 2026: tasuta mitteäriline litsents, Portable Genera beeta, uued emulaatorid. Ja vastuolu on faktina kirjas: väideti avatud lähtekoodi, tegelikult ei ole (pakk 2).
4. **Fact:** Kombinatsioonid töötavad kahes suunas: Lisp külalisena hosti sees (Hy Pythonis, Steel Rustis) ja Lisp nahana, mis kaob hosti sisse (Fennel Lua sisse, Carp C sisse). Mõlemad on päris, kumbki ei domineeri (pakk 3).
5. **Fact:** Agentkeelte väli on päris ja kasvab kiiresti: kataloogis 42 keelt septembris 2026, 71 keelt 13. detsembril 2026. Lisp silti kannab neist ainult kaks — Lion ja Pel (pakk 4).
6. **Fact:** Mudelid eksivad sulgudega ja agendid redigeerivad Lisp teksti halvasti (NeurIPS 2025 ja agendi-uuring pakis 4). S-expression ei võida iseenesest; võidab koos struktuurse tööriista ja kontrollijaga.
7. **Fact:** Python võitis AI-s liimina: koordineerimiskeel C/CUDA teekide peal, virn valmis enne süvaõpet, Jupyter võttis REPL tööviisi üle. Python 57,9% Stack Overflow 2025 küsitluses, Lisp umbes 2,6%, aga rahulolu 55,4% (pakk 6).
8. **Fact:** Detsembris 2026 on vähemalt kuus Lisp OS-i aktiivses arenduses (The Register, pakk 7). Kernelite ehitamine on odavaks läinud; kas keegi sinna elama jääb, on teine küsimus.
9. **Fact (käivitatud, pakk 8):** Marguse reeglid on masinloetavad. Väidete kontrollija leidis ise Genera vastuolu ja lükkas tagasi Fact sildi ilma allikata. Consent-tsoonid andmetena töötavad: tundmatu tegevus on punane. Datom-pood annab as-of vastuse. Kuus katset, 150 rida Hy koodi, kõik töötavad.
10. **Fact (käivitatud, pakk 8):** Vaikne lõks on päris: Hy Keyword ei võrdu stringi ega sümboliga ja kontroll vaikis selle asemel, et karjuda. Iga reegel vajab halba näidet, mis peab läbi kukkuma — see on nüüd meie enda kogemus, mitte tsitaat.

## 3. Likely (mitu allikat, esmaallikas või mõõtmine puudub)

- **Likely:** Lisp curse on majanduslik mehhanism, mitte nali: võimsus tekitab killustatuse, killustatus tekitab väikese ökosüsteemi. Novembri 2026 majanduspaber modelleerib seda, aga täistekst on lugemata (pakk 6).
- **Likely:** Image-mudel tuleb tagasi tükikaupa — notebookid, hot-reload, agent-OS kirjandus — mitte ühe suure süsteemina nagu Genera (pakid 1, 7).
- **Likely:** Loomevaldkonnas võidab idee ja sulud jäävad maha: Sonic Pi kasvas Overtone'ist välja ja võitis klassiruumi pakendi, mitte keele pärast; Alda kirjutati Go-sse ümber sama põhjuse pärast (pakk 5). Muster kordub kolmes kohas, seega Likely, mitte juhus.
- **Likely:** LOOM-laadne lahendus — S-expression, efektiread, provenance väärtuse küljes — on õige kuju ka Marguse siltidele ja tsoonidele, sest pakk 8 ehitas sisuliselt sama asja iseseisvalt (pakid 4, 8). Kaks sõltumatut teed samasse kujusse on tugev signaal, aga päris andmetega on see testitamata.
- **Likely:** Väike tiim, pikk elu, muudetav maailm on Lisp võidutsoon ka täna (pakk 6). Tootmisnäited pakis 1 ja 2b sobivad sellesse mustrisse, aga keegi ei ole seda mõõtnud.

## 4. Theory (julgemalt, tõestamata — ära upita faktiks)

- **Theory:** Agent-OS on Genera järeltulija: elav image agendi koduna, mitte inimese tööjaamana. Pakk 7 näitas, et agent-OS kirjandus ei maini Lisp image'i — dokumenteeritud vaikus, mitte tõend (pakk 7).
- **Theory:** Symbolicsi sajakordne tootlikkuse väide LLM + Genera kooslusega. See on müüja väide, sõltumatut mõõtmist ei ole (pakk 7). Kõige valjem ja kõige nõrgem väide kogu uuringus korraga.
- **Theory:** ASL 98,3% vähem parandusi S-expressionidega. Pre-release, binaare pole, makro-ülesannete läbimine 13,5% (pakk 4). Vastuolu on kirjas; sõltumatu mõõtmine puudub.
- **Theory:** AI käes evolutsioneeruv keel: külmutatud tuum pluss agendi kirjutatud makrod kontrolli all. Ilma ühise tuumata saame curse'i masina kiirusel (pakk 7).
- **Theory:** 1000-aastane tarkvara vajab kolme kihti — väike külmutatud tuum, loetavad andmed, elus kultuur — ja keel üksi ei päästa. Lisp masinad surid, keel elas; see toetab teooriat, aga ei tõesta seda (pakk 7).
- **Theory:** Regilaulu kordus ja Arvo Pärdi struktuur on pattern-keele loomulik Eesti materjal, mida keegi ei ole veel teinud. Pakk 8 tegi esimese mängulise katse; Pärdi Fratres on Extempore õppematerjalina juba olemas (pakid 5, 8).

## 5. Vastuolud, mis on ikka lahtised

| Vastuolu | Kus | Seis |
|---|---|---|
| Genera „avatud lähtekood" vs tegelikult suletud, tasuta mitteäriline | pakid 2, 8 | Faktina kirjas; ärilised tingimused teadmata |
| ASL 98,3% väide vs 13,5% makro läbimine ja binaaride puudumine | pakk 4 | Sõltumatu mõõtmine puudub |
| S-expression agentkeeltele hea vs mudelid eksivad sulgudega | pakid 4, 8 | Lahendus teada (kontrollija), mõõtmine meie vormil puudub |
| Datomic tasuta vs mitte avatud; XTDB loobus Datalogist | pakk 3 | Fakt; järeldus meie datom-poe jaoks tegemata |
| Fennel null-overhead vs peaaegu-null | pakk 3 | Sõnastus, mitte sisuline — märgitud |
| „Esimene Lisp mäng" Kandria vs Abuse ja GOAL enne | pakk 5 | Lahendatud: kogu mootor vs skriptikiht |
| Genera elavus hea vs ambient authority + autonoomne agent ohtlik | pakk 7 | Avatud; tsoonid on algeline vastus |
| Hy katse töötab vs `hy fail.hy` käivitamine kukub | pakk 8 | Põhjus tõestamata |

- **Logic-deduction:** Kõige tähtsam lahtine vastuolu ei ole ajalooline, vaid kolmas rida: kas meie väidete vorm on mudelile kerge või raske kirjutada. Selle mõõtmine otsustab rohkem kui ükski järgmine ajaloopakk.

## 6. Otsustusmaatriks: mida ehitada, mida mitte

Hinnangud on Logic-deduction pakkide põhjal, mitte mõõtmised. Skaala: väärtus Margusele / hind / risk, igaüks madal-keskmine-kõrge.

| Ehitis | Väärtus | Hind | Risk | Otsus |
|---|---|---|---|---|
| Väidete vorm + kontrollija (pakk 8 jätk, päris pakkide väited) | kõrge | madal | madal | **Ehitada järgmisena** |
| Consent-tsoonid andmetena + router (MCP reeglid) | kõrge | madal | keskmine | **Ehitada** |
| Datom-pood siltidele ja otsustele (as-of) | keskmine | madal | madal | Ehitada, kui väidete vorm kannab |
| Agentide ruumi sõnumivorm (checker ei ole tegija) | kõrge | keskmine | keskmine | Ehitada koos tsoonidega |
| Tootmisvaliku mõõtmine: Hy vs Babashka vs Python+EDN | keskmine | madal | madal | Mõõta enne tootmist |
| Regilaul/Pärt pattern-katse | keskmine | madal | madal | Loome, mitte infra — teha rõõmuks |
| Oma Lisp murre / uus keel | madal | kõrge | kõrge | **Mitte ehitada** — curse'i kordamine |
| Lisp OS / Genera kloon | keskmine | kõrge | kõrge | Mitte ehitada; jälgida kuut olemasolevat |
| Portable Genera katse | keskmine | keskmine | keskmine | Ainult kui litsents lubab ja Margus tahab |

- **Logic-deduction:** Ülemised neli rida on üks ehitis, mitte neli: üks väike tuum, neli vormi selle peal (pakk 4 teooria, pakk 8 katse). Ehitada tuum üks kord, koos halbade näidetega.
- **Logic-deduction:** „Mitte ehitada" read on sama tähtsad kui „ehitada" read. Uuringu väärtus on osaliselt selles, et see ütleb, kuhu aega mitte panna: uus keel ja oma OS on curse'i ja Lisp masinate vea kordamine väikses mastaabis.

## 7. Järgmine faas: järjekord väärtuse, mitte vanuse järgi

Kava järjekorras on avatud küsimused pakkidest 2–8. Süntees järjestab need ümber:

1. **Mõõtmine enne kogumist:** väidete vorm päris pakkide väidete peal + LLM sulgude täpsus meie vormil + tootmisvalik Hy/Babashka/Python+EDN mõõdetuna (pakid 4, 8 küsimused). See otsustab ehitamise.
2. **LOOM/Lion süvitsi** provenance trust gate päris andmetega — kas keegi on meie ehitise juba teinud paremini (pakk 4).
3. **Curse-paberi täistekst** ja sulgude loetavuse empiiriline uuring (pakk 6) — teooria tuum, odav lugeda.
4. **Genera praktiline seis:** Portable Genera tingimused, emulaatorite litsentsid, Medley katse (pakk 2). Huvitav, aga ei otsusta midagi Marguse ehitise kohta.
5. **Loome jätk:** Naughty Dog toolchain esmaallikas, Extempore litsents, regilaul/Pärt katse (pakk 5).
6. **Ülejäänu** (Hy tootmiskasutajad, Carp embedded, Steel benchmark, Urbit arvud, Goblins kasutus) — kogumine, kui aega on.

- **Theory (julgemalt):** Kui mõõtmine punktis 1 näitab, et mudel kirjutab meie vormi täpselt ja kontrollija püüab vead, siis on järgmine faas ehitamine, mitte uuring. Kui vorm on mudelile raske, tuleb vormi muuta, mitte rohkem ajalugu lugeda.

## Marguse nurk

- **Logic-deduction:** Uuring andis Margusele kolm asja: sõnavara (image, curse, homoiconicity, datom, provenance), tõendi, et tema reeglid on masinloetavad (pakk 8), ja nimekirja, mida mitte ehitada. Kõik kolm on X Labi ja agentide ruumi jaoks otseselt kasutatavad.
- **Theory:** Kõige Marguse-lähedasem leid ei ole tehniline: Lisp kaotas, sest maailm valis odava ja lihtsa ukse, mitte parima toa. Sama valik seisab iga Marguse projekti ees — üks lihtne uks sisse on rohkem väärt kui kümme eelist sees (pakk 6 Pythoni õppetund).
- **Fact:** Süntees ei sulge uuringut. Marguse reegel: küsimus vastatud, uuring avatud. Pakid 2–8 küsimused on kavas alles ja järjestatud jaotises 7.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 9 kaart sünteesi tuumaga.
- Järgmine pakk järjekorrast: mõõtmine — väidete vorm päris väidete peal, LLM sulgude täpsus, tootmisvalik (jaotis 7 punkt 1).
- Tõestamata jäi: kõik jaotise 4 teooriad, jaotise 5 vastuolud ja Likelyde esmaallikad. Ühtegi neist ei ole selles pakis faktiks upitatud.
