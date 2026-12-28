# Süntees 40: marsruudi telg kaartidel — neli välja, üks uks ei ole tõukamine

**Lühidalt (short first):** Faili 157 järjekorra 3. punkt, 2026-12-18 16:01 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg ikka leidmata; kogulugu.ee kinnitab II lugemisele saatmist 16.12.2026 ja 18.12 istungeid ei ole, sügisistungjärk lõppes 17.12.2026 ja tavalised istungid jätkuvad 11.01.2027 teisese allika järgi. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata; umbes 100 kooli ja üle 9 000 õpilase, esimesed tulemused oodatud 2026. aasta lõpus. **Süntees 40** paneb faili 154 marsruudi telje kaartidele nelja väljana — uks, suund, saajad, valija — kõigil 27 mitte-sünteesikaardil, kus `paranduse_levik` oli hinnatud, pluss neli sünteesikaarti. Kolm leidu. Esiteks: üks uks ja tõukamine on eri asjad — 13 kaardist ühe uksega tõukab puhtalt ainult kolm, neli ühe ukse kaarti (California DROP, Tell Us Once, Death Notification Service, SSA vale surm) tõugavad teate või vea ja tõmbavad täitmise või paranduse, kuus tõmbab puhtalt. Teiseks: tõmbamine on vaikeseade ka pärast ukse parandamist — suund on tõmbamine 13 kaardil, tõukamine 6 kaardil, mõlemad eri pooltel 6 kaardil, kumbki mitte 2 kaardil. Kolmandaks: klassifikatsioon on valija kolmel kaardil (Chrome'i pahavara vs poliitika, OTA sõnastus, Facebooki tõend memorialiseerimise ja kustutamise vahel) ja kaks ust muudavad õigust kahel kaardil (FCRA, Chrome). Uks puudub kahel kaardil: avatud kaalud ja Texase hiljem tekkinud teovõimetus — üks tehniline, teine seaduse enda valik.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtivad failid 154, 156 ja 157 selle sünteesi ees, sest süntees ei paranda algallikat.

## 1. Neli välja ja nende sõnavarad

**Loogika-tuletus:** fail 154 nimetas marsruudi neli küsimust — kelle uks, uued või vanad saajad, tõukamine või tõmbamine, milline nimekiri. Failid 156–157 lisasid viienda: kes või mis valib marsruudi, sest klassifikatsioon valib ukse Chrome'is, sõnastus valib marsruudi OTA loenduses ja tõendi liik valib ukse Facebookis. Nimekirja küsimus läks saajate välja väärtuseks „nimekirja sees", sest nimekiri on saajate hulga piir, mitte eraldi tee. Väljad `kaardid.json` v123-s:

| Väli | Väärtused | Jaotus 27 mitte-sünteesikaardil |
|---|---|---|
| `marsruudi_uks` | üks uks / iga masin oma uks / kaks ust, valik muudab õigust / uks puudub | 13 / 10 / 2 / 2 |
| `marsruudi_suund` | tõukamine / tõmbamine / mõlemad eri pooltel / kumbki mitte | 6 / 13 / 6 / 2 |
| `marsruudi_saajad` | uued ja vanad / ainult uued / ainult vanad / nimekirja sees | 6 / 4 / 11 / 6 |
| `marsruudi_valija` | seadus / klassifikatsioon / platvorm / ametkond / inimene | 14 / 3 / 6 / 2 / 2 |

**Fakt:** portaal näitab marsruuti iga kaardi juures ühe märgendina ja suund on filter. Hindamata kaarte on 226 — marsruut on hinnatud ainult seal, kus paranduse levik oli hinnatud; tühi väli tähendab hindamata, mitte marsruudita, sama aususe reegel nagu failides 150 ja 154.

## 2. Üks uks ei ole tõukamine

**Loogika-tuletus:** ukse ja suuna risttabel on sünteesi peamine arv. Ühe uksega 13 kaardist tõukab puhtalt kolm: Eesti surmaregister, Texase vangla teade ja autode OTA. Neli ühe ukse kaarti on mõlemad eri pooltel: DROP tõugab taotluse ühe ukse kaudu üle 600 maaklerile, aga täitmine on maakleri tõmbamine iga 45 päeva tagant (fail 156); Tell Us Once ja Death Notification Service tõugavad teate nimekirjale, aga parandus käib iga organisatsiooni juurde inimese jalgadel (failid 149–151). Ülejäänud kuus ühe ukse kaarti tõmbavad puhtalt: SSA paranduse dokumenteerimatus, ASRS-i õppimine, tagasivõetud artikli register, PyPI yank, SaneCite register, Facebooki taotlus. SSA vale surm on neljas mõlemad-kaart: viga tõugati Death Master File'i kaudu laiali, parandus käib inimese jalgadel.

**Loogika-tuletus:** sellest järeldub agendikoodi lause täpsustus. Üks uks — agendikoodi register — lahendab tuvastamise poole nagu DROP lahendas taotluse poole. Peatamise poole suund on eraldi otsus: kas peatamine tõugatakse igale masinale, kus agent töötab, või tõmbab iga masin ise registrist ja millise kellaga. Atlase näited ütlevad, et kui suunda ei nimetata, jääb tõmbamine ja kell täitja kätte.

## 3. Saajad: vanad on vaikeseade, uued on valik

**Loogika-tuletus:** saajad on ainult vanad 11 kaardil — konto, õigus, volitus, käsundus, pangakonto: parandus või peatamine puudutab olemasolevat kirjet ja uut saajat ei ole. Ainult uued on neli kaarti ja kõik neli on teadmise marsruudid: ASRS-i õppimine, tagasivõetud artikkel, yank, SaneCite — parandus jõuab ainult järgmise lugeja või järgmise lahenduseni, vana koopia jääb vea peale. Uued ja vanad korraga on kuus kaarti ja neist kolm on seaduse kohustusega (GDPR, FCRA) või klassi jõuga (Chrome pahavara). Nimekirja sees on kuus kaarti: teade levib täpselt nii kaugele, kui nimekiri ulatub, ja nimekirja piir on leviku piir ka siis, kui teenuse nimi lubab ühe korraga kõigile.

**Loogika-tuletus:** peatamisreegel peab ütlema, kas see on ainult uute agentide reegel (yank'i kuju: olemasolev agent töötab edasi) või ka vanade oma (Chrome pahavara kuju: installitud koopia keelatakse kõikjal). Atlases on mõlemad kujud olemas ja valik nende vahel on klassifikatsiooni, mitte tehnika küsimus.

## 4. Valija: seadus 14, klassifikatsioon 3, inimene 2

**Loogika-tuletus:** valija on seadus 14 kaardil 27-st — marsruut on enamasti õiguslik otsus, mitte inseneri oma. Platvorm valib kuuel kaardil (Microsoft, DNS, yank, sertifikaat, tagasivõtmine, SaneCite) ja platvormi valik on tõmbamine või poolik levik, ainus erand on DNS, kus teade tõugatakse ja parandus tõmmatakse. Klassifikatsioon valib kolmel kaardil ja need kolm on atlase teravaimad: Chrome'is otsustab silt pahavara vs poliitika, kas installitud koopiad keelatakse kõikjal või töötavad nädalateks edasi (fail 157); OTA loenduses otsustab parandusteksti sõnastus, kas tarkvara on marsruudilt tõukamine või esindusse sõitmine (fail 157); Facebookis otsustab tõendi liik, kas uks on kõigile lahti või ainult volitatule (fail 157). Inimene valib kahel kaardil ja mõlemad on ukse puudumise või eelvaliku kaardid: avatud kaalude väljaandja loobub marsruudist teadlikult (NTIA 2024, fail 157) ja surnud mehe lüliti omanik valib päästiku ette.

**Fakt:** kaks ust muudavad õigust kahel kaardil. FCRA: büroo uks annab kitsa leviku nõudeõigusega, andja uks laia leviku ilma eraisiku nõudeõiguseta (15 U.S.C. § 1681s-2, fail 153). Chrome: poe uks sulgeb uued installimised, brauseri uks keelab vanad koopiad, ja klassifikatsioon otsustab, kumb uks avatakse (fail 157). Krediidikülmutuse kolm ust ja pettusehoiatuse üks uks (fail 156) kaarti veel ei ole — see on järjekorra töö, sest kaart vajab algallikat FTC juhendist.

## 5. Paranduse leviku sõnavara kolm parandust

**Fakt:** marsruudi väljade panemine näitas kolm `paranduse_levik` väärtust valena ja need on parandatud nähtavalt, vana koopia alles. NTIA avatud kaalud kandis väärtust „register ilma lugemiskohustuseta" — õige on „levikut ei ole", sest registrit ei ole, koopiad elavad ilma tagasiteeta. Autode OTA kandis väärtust „levib seaduse kohustusega" — õige on uus väärtus „levib tõukamisega", sest levitajaks on tootja uuendus, mitte seaduse kohustus büroodele. Chrome kandis sama seaduse väärtust — õige on uus väärtus „levib klassi järgi". Kohustusega levik jääb kolmele kaardile: GDPR artikkel 19, FCRA ja California DROP.

**Loogika-tuletus:** see on faili 154 sõnavara võla teine pool. Esimene pool maksti failis 155 (strateegiate 3–5 väärtused). Nüüd on sõnavaras 12 väärtust ja igaüks nimetab mehhanismi, mitte hinnangut. Jääk: „parandus aeglasem kui viga" kahel SSA kaardil on ikka hinnang, mitte mehhanism — mehhanism on üks masin korraga pluss dokumenteerimatus, aga kaardi muutmine vajab algallika uuesti lugemist, seega läheb kontrollkäiku.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v123: marsruudi neli välja 31 kaardil (27 mitte-süntees + 4 süntees), sõnavaradesse lisandus neli marsruudi välja ja kaks `paranduse_levik` väärtust, kolm kaarti parandatud, 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata, kokku 257 kaarti, värav 218/257. Portaal uuesti ehitatud marsruudi märgendi ja suuna filtriga, vanad koopiad `kaardid_old_2026-12-18-1601.json`, `portaal-prototuup_old_2026-12-18-1601.html` ja `ehita-portaal_old_2026-12-18-1601.py` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** üks uks ei ole tõukamine — 13 ühe ukse kaardist tõukab puhtalt kolm ja neli (DROP, Tell Us Once, DNS, SSA vale surm) tõugavad teate või vea, aga tõmbavad täitmise või paranduse. Miks oluline: agendikoodi register lahendab tuvastamise, peatamise suund ja kell on eraldi otsus, vaikeseade on tõmbamine täitja kellaga.
2. **Loogika-tuletus:** tõmbamine 13, tõukamine 6, mõlemad 6, kumbki mitte 2 — ja platvormi valitud marsruut on tõmbamine või poolik, DNS erandina. Miks oluline: tõukamine tuleb seadusest või klassist, mitte platvormi heast tahtest.
3. **Loogika-tuletus:** ainult uued saajad on neli kaarti ja kõik teadmise marsruudid (ASRS, tagasivõtmine, yank, SaneCite); vanade koopiate peatamine nõuab klassi nagu Chrome pahavara. Miks oluline: peatamisreegel peab ütlema, kas see on yank või pahavara kuju.
4. **Fakt:** punktid 1–2 ei liikunud: agendikoodi stenogramm ja tähtaeg leidmata, 18.12 istungeid ei ole; TI-Hüppe tulemused avaldamata, oodatud 2026 lõpus. Miks oluline: mõlemad on sündmuse, mitte kalendri taga.

## Järgmine järjekord (uuendatud 2026-12-18 16:01 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbitud 16.12.2026, II lugemisele saadetud, tähtaeg leidmata, istungid jätkuvad jaanuaris.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused oodatud 2026. aasta lõpus.
3. **Kontrollkäik 44** — Meta vorm otse brauseris, DNS tingimuste tekst, SaneCite eelretsensioon, Chrome'i dokument developer.chrome.com domeenilt, krediidikülmutuse ja pettusehoiatuse kaart FTC algallikast, SSA kaartide „parandus aeglasem kui viga" mehhanismiks.
4. **Far-out 41** — marsruudi valija uutes kohtades: kus klassifikatsioon või sõnastus valib tee.

## Allikad (kontrollitud 2026-12-18 browser.search abil; süntees failide 148–157 pealt)

- Agendikood 1092 SE II lugemisele, 18.12 istungeid ei ole: https://kogulugu.ee/en
- Riigikogu sügisistungjärk lõppes 17.12.2026, istungid jätkuvad 11.01.2027: https://news.milovanov.ee/en/article/mn-20261218-estonia-riigikogu-autumn-session
- TI-Hüpe uuring, üle 9 000 õpilase, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- NTIA avatud kaalude aruanne, tagasivõtmatus: https://www.ntia.gov/programs-and-initiatives/artificial-intelligence/open-model-weights-report/background
- Chrome'i veebipoe ülevaateprotsess, kaks ust: https://chrome.jscn.org/docs/webstore/review-process/
- California DROP, üks uks ja tõmbamine: https://privacy.ca.gov/drop-for-data-brokers
- FCRA § 623 algtekst, kaks ust: https://www.govinfo.gov/content/pkg/USCODE-2017-title15/html/USCODE-2017-title15-chap41-subchapIII-sec1681s-2.htm

*Uuendatud: 2026-12-18 16:01 EET käik, Muse. Fail lisandus, `kaardid.json` v123 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
