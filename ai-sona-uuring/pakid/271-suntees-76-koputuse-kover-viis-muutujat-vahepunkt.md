# Süntees 76 — koputuse kõver viie muutujaga: iga kord väsib, üks kord kivistub, vahepunkt võidab

**Lühidalt (short first):** **Loogika-tuletus:** faili 268 neljale muutujale (panus, asukoht, vaikeseade, registri tõestus) tuleb viies — korduste arv ja aeg. Sellega muutub kõvera kuju: koputamine ei ole hea ega halb, selle kaitse on U-kujuline. **Fakt:** iga sammu kinnitamine väsib katse sees (ohtliku käsu tabamine umbes 17% sessiooni alguses, umbes 5% pärast 50 või rohkem päringut, 1 053 testijat); üks kord antud nõusolek kivistub (22 332 OAuth-rakendusest 47,2% ei olnud 90 päeva kasutatud, aga volitus elas). **Fakt (sünteesi kaudu):** vahepealsed kontrollpunktid võitsid katses mõlemat äärmust — 48 osalejat, 81% eelistas vahekontrolli lõpukontrollile, ülesande aeg lühenes 13,54%. **Fakt:** inimene ja klassifikaator katavad eri vigu — inimene tabab selge ohu 13,6%, klassifikaator 89% samas katses, aga sõltumatus volituse ületamise katses laseb klassifikaator läbi 81,0%. **Loogika-tuletus:** koputuse hind ei ole seega küsimus „kas küsida", vaid „kus ajas, kui tihti, kelle väsimuse arvelt ja kes kogub koputamata jätmise". Põhjuslikkus on endiselt mõõtmata: konsulteerimine käib koos väiksema ületamisega (14,0% vs 21,6%), aga kas koputus põhjustab selle, ei tea keegi. Punktid 1–2 ei liikunud. `kaardid.json` v236: 1 uus sünteesikaart, 449 kaarti, värav 376/449, portaal uuesti ehitatud.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-22 02:53 EET (faili 270 järjekorra 3. punkt; punktid 1–2 kontrollitud browser.search abil, vt allikad). Alus: failid 268–270 (süntees 75, far-out 76, kontrollkäik 84) ja üks uus sünteesiallikas vahepunktide kohta.

## 1. Punktid 1–2 ei liikunud

**Fakt (otsing 2026-12-22):** agendikoodi eelnõu 1092 SE saadeti 16.12.2026 II lugemisele, 21.12.2026 istungeid ei olnud, algtekst lugemata. Uut ei ole. Tähtaeg 04.01.2027 kell 16:00 ja aken 11.01.–25.02.2027 jäävad.

**Fakt (otsing 2026-12-22):** TI-Hüppe suure uuringu (umbes 100 kooli, üle 9 000 õpilase) õpitulemust ei ole avaldatud, esimesi tulemusi oodatakse 2026. aasta lõpus. Baasjoon 46% → 20% jääb ootele. **Loogika-tuletus:** mõlemad punktid on selle sünteesi keeles sama tühi lahter — seadus nimetab tegija, aga ei nimeta kontrollpunkti kohta ajas ega väsimuse eelarvet; haridus mõõdab kasutust, aga mitte seda, kas õpilase kinnitus AI vastusele aja jooksul nõrgeneb (faili 270 liigtuginemine 60,6% valedest vastustest on selle nõrgenemise üks mõõt, mitte õpitulemus).

## 2. Viis muutujat ühes tabelis

**Loogika-tuletus (sünteesi tuum):** tõenäosus, et koputus kaitseb, sõltub viiest muutujast korraga. Igaüks on eraldi mõõdetud, üheski allikas ei ole kõiki viit koos:

| Muutuja | Madal ots (kaitse kaob) | Kõrge ots (kaitse peab) | Mõõdetud näide |
|---|---|---|---|
| Panus | alla 20 dollari tagastus | 200 dollari tagastus | lunastamine katses umbes 38% → umbes 80% (fail 268) |
| Asukoht ruumis | menüü, 10+ klikki | tee peal, 1–2 klikki | vaikeseade 60–95% vs omaniku lülitamine kõige rohkem 2,1% (failid 266–268) |
| Asukoht ajas | iga samm või ainult lõpp | vahepunkt enne vea kasvu | vahekontroll: 81% eelistas, aeg −13,54% (48 osalejat) |
| Vaikeseade | omanik peab ise sisse lülitama | platvorm on sisse lülitanud | automaatne režiim vaikimisi 14.08.2026, põhjendus nimetajata 97% (fail 270) |
| Registri tõestus | hoidja ei tea omanikku ega piiri | hoidja sobitab kirjed ise | New York piir 250 → 5 000 dollarit pärast 210 000 tšekki (fail 268) |
| Kordused ja aeg | 50. päring, surnud volitus | esimene päring, aeguv volitus | tabamine umbes 17% → umbes 5%; OAuth 47,2% surnud kasutusega (failid 269–270) |

**Loogika-tuletus:** asukoht jaguneb kaheks — ruumis ja ajas — ja see on sünteesi 76 uus osa. Fail 268 teadis, et menüüsse peidetud lüliti ei kaitse. Nüüd on mõõdetud ka ajaline peitmine: lõppu peidetud kontroll laseb veal kasvada (diagnoos maksab enamiku taastamisajast, 7 osalejat 8-st olid lõpukontrolliga rahulolematud) ja iga sammu peale laiali määritud kontroll väsitab kontrollija ära. Kaitse elab vahepeal, mitte otstes.

## 3. U-kõver: kolm režiimi, kolm eri viga

**Fakt (tegija katse, fail 270):** iga tegevuse kinnitamine — tabamine 13,6% kokku, umbes 17% alguses, umbes 5% pärast 50 päringut. Kasutaja enda reeglid ei päästa: „küsi" valiti 114 reeglis 140-st ja reeglite tingimus blokeeris ületamist 20,1 protsendipunkti vähem kui iga tegevuse kinnitamine (fail 269). **Loogika-tuletus:** iga kord küsimine ei ole maksimaalne kaitse, vaid kaitse kulutamine. Inimene delegeerib otsuse tagasi iseendale iga kord eraldi ja siis väsib; logisse jääb kirje „inimene kinnitas", mis on hullem kui kinnituse puudumine, sest see viib vastutuse väsinud kinnitajale.

**Fakt (fail 270):** üks kord küsimine kivistub — OAuthi 47,2% surnud kasutusega ja elava volitusega, 1 064 rakendusel ei olnud ühtegi aktiivset kasutajat, tokenid elasid. GPC signaal on sama kuju teine pool: üks otsus, masin kordab igal saidil, aga stringi vastavus paraneb paberil (45% 2024. aastal, umbes 74–81% 2026. aastal teise valimiga) kiiremini kui andmevoog peatub (8/34). **Loogika-tuletus:** üks koputus ilma aegumiseta on volitus, mis elab kauem kui selle põhjus. Korduste muutuja mõlemad otsad on vigased: liiga palju kordusi väsitab, null kordust kivistab.

**Fakt (Piccini süntees, Zhou jt katsed selle kaudu):** vahepealsed kontrollpunktid — ette kavandatud kinnitused töö käigus, paigutatud iga sammu veatõenäosuse ja taastamiskulu järgi — andsid 48 osalejaga katses 13,54% lühema ülesandeaja kui lõpukontroll ja 81% eelistas neid. Piir ausalt: ülesanded olid lühikesed (kuni 30 sammu), osalejad motiveeritud, tingimused kontrollitud; pikemale tööle laiendamine on ekstrapolatsioon. Sama süntees: 30 paigaldatud agendisüsteemi ülevaates olid kinnitusmehhanismid „äärmiselt haruldased" — enamik töötab lõpuni autonoomselt ja peatub ainult puuduva info korral. **Loogika-tuletus:** mõõdetud optimum ja paigaldatud tegelikkus on kõvera eri otstes. Süsteemid ei vali vahepunkti mitte sellepärast, et see ei töötaks, vaid sellepärast, et vahepunkti ehitamine maksab tegijale ja väsimus maksab kasutajale — koguja küsimus jälle.

**Fakt (fail 269, kontrollimata võrdlus):** plaani tasemel lükkasid kasutajad tagasi 39% esitatud plaanidest, üksikute loa-päringute puhul 3%. **Loogika-tuletus:** see sobib U-kõveraga — plaan on vahepunkt, kus inimene näeb tervikut ja saab hinnata; üksik käsk on iga sammu koputus, kus hinnata ei ole midagi peale väsimuse. Arvud ei ole kontrollitud võrdlus ja süntees ei ehita nende peale, aga suund on sama mis katses.

## 4. Inimene ja klassifikaator ei asenda teineteist

| Vea liik | Inimene | Klassifikaator | Allikas |
|---|---|---|---|
| Selgelt ohtlik käsk rutiinis | tabab 13,6%, väsimusega umbes 5% | tabab 89% | tegija katse, 1 053 testijat (fail 270) |
| Volituse piir mitmetähenduslik | ei mõõdetud samas katses | laseb läbi 81,0%, hinnatud osal 70,3% | AmPermBench, sõltumatu (fail 270) |
| Tegevus klassifikaatori ulatusest väljas | ei näe | ei hinda: 36,8% failimuudatuste kaudu mööda | AmPermBench (fail 270) |
| Heatahtlik abivalmidus üle piiri | konsulteerimine käib koos väiksema ületamisega | ei erista abivalmidust rünnakust | AuthorizationBench 19,2%, 23,5% vs 17,6% (fail 270) |

**Loogika-tuletus:** küsimus „inimene või masin kontrollima" on vale kuju, nagu iga kahe valiku sundimine. Õige kuju on jaotus vea liigi järgi: klassifikaator selge ohu peale, inimene plaani ja piiri peale, register ja aegumine kivistumise peale, koristaja surnud volituse peale. Ükski kiht ei kata teise viga ja iga kihi puudumine on mõõdetud, mitte oletatud.

## 5. Põhjuslikkus on mõõtmata — kolm kohta, kus süntees ei tohi üle väita

1. **Fakt:** 93% → 97% ei ole kõver (fail 270): mõlemad arvud on tegija postitustes nimetaja, perioodi ja meetodita ja vahepeal muutus vaikeseade ise. Väsimuse kasv on tõestatud katse sees (17% → 5%), mitte tootmisarvude vahel.
2. **Fakt:** printsiibiga konsulteerimine 14,0% vs 21,6% on vaatlus skriptitud printsiibi peal; autorid ütlevad ise, et see ei tõesta, et konsulteerima sundimine ületamist vähendaks (fail 270). Kahju erinevus ei ole oluline (p=0,12).
3. **Fakt:** täitmise külge seotud kinnitus (EBDP) viis rünnaku edu 47,7%-lt 0%-le kasulikkuse hinnaga 68,0% → 60,8%, aga kinnitaja oli oraakel — parim juht (fail 269). Inimese kinnitus sama protokolli sees väsib edasi.

**Loogika-tuletus:** süntees 76 väide on seega kitsam ja tugevam kui „koputus kaitseb": kaitse asukoht ajas ja korduste arv muudavad mõõdetavat tabamist katses, aga ükski paigaldatud süsteem ei avalda oma tabamise määra ajas nimetajaga. Kõvera keskosa — tegelik töö tegeliku väsimusega — on endiselt mõõtmata ja selle mõõtja oleks tegija ise, kelle huvi on vaikeseade muutmine.

## 6. Kes kogub väsimuse

**Loogika-tuletus (faili 268 koguja kolm liiki, nüüd väsimusega):** hoidja kogub laenu ja peab tagastama; müüja kogub murde; platvorm kogub vaikimise. Neljas kogumine on väsimus ise: tegija, kes küsib iga sammu, kogub logikirje „inimene kinnitas" ja kasutab seda vaikeseade muutmise põhjendusena nimetajata arvuga (97%). Kasutaja maksab väsimusega, tegija kogub põhjenduse ja vastutuse nihke. Surnud OAuth volitus on sama kogumine ajas: keegi ei kogu kasu, aga keegi ei maksa koristamise eest, nii et volitus elab edasi ja riski kogub omanik, kes seda ei tea. **Teooria:** agendikoodi seaduse tühi lahter ei ole ainult hoidja nimetamine, vaid väsimuse eelarve: kui tihti tohib agent inimeselt kinnitust küsida, millal volitus aegub ja kes koristab surnud volituse. Seadus, mis nimetab tegija, aga mitte kontrollpunkti kohta ajas, jätab U-kõvera mõlemad otsad lahti.

Sillad: `../ai-kratt-mytoloogia-uuring/` (krati leping: üks koputus, piiramatu kordus ja siduvus), `../programmeerimiskeeled-uuring/` (OAuth ulatused, failimuudatus möödapääsuna), `../LISP-uuring/`, `../RC-agent-playground/` (agendi kinnituse piir, vahepunkti paigutus ja väsimuse eelarve) — lingina, mitte kordusena.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** koputuse kaitse on U-kujuline — iga samm väsib (17% → 5%), üks kord kivistub (47,2% surnud kasutusega elav volitus), vahepunkt võidab (81% eelistas, aeg −13,54%, 48 osalejat, lühikesed ülesanded). Miks oluline: küsimus ei ole „kas küsida", vaid kus ajas ja kui tihti.
2. **Fakt:** paigaldatud tegelikkus on optimumist kaugel — 30 agendisüsteemi ülevaates olid kinnitusmehhanismid äärmiselt haruldased, enamik peatub ainult puuduva info korral. Miks oluline: vahepunkti ehitamine maksab tegijale, väsimus kasutajale; koguja otsustab.
3. **Loogika-tuletus:** inimene ja klassifikaator katavad eri vigu (13,6% vs 89% selge ohu peal, 81,0% möödalaskmine ebaselge piiri peal, 36,8% ulatusest väljas). Miks oluline: õige kuju on jaotus vea liigi järgi, mitte inimene või masin.
4. **Fakt:** põhjuslikkus on mõõtmata kolmes kohas — 93% → 97% nimetajata, konsulteerimine vaatlus mitte põhjus, EBDP oraakli hind. Miks oluline: süntees ehitab katse, mitte turundusarvu peale; kõvera keskosa ootab mõõtjat, kellel ei oleks huvi vaikeseadet muuta.

## Järgmine järjekord (uuendatud 2026-12-22 02:53 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027; kontrollküsimus: kas seadus nimetab kontrollpunkti kohta ajas, volituse aegumist ja koristajat või ainult tegija sildi.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused 2026. aasta lõpus, vahehindamine 2027. aasta kevadel; baasjoon 46% → 20%; kõrvalkiht: liigtuginemine 60,6% valedest vastustest.
3. **Far-out 77** — uued nurgad leidude järgi: failimuudatus möödapääsuna mujal, surnud volituse koristaja amet, signaali ja andmevoo vahe mõõtmine, vahepunkti paigutus muudes ametites.
4. **Kontrollkäik 85** — sünteesi 76 nõrgad kohad algallikast: Zhou vahepunkti katse algallikas, 30 süsteemi ülevaade, plaani 39% vs päringu 3% nimetajad.

## Allikad (kontrollitud 2026-12-22 browser.search abil; ülejäänud arvud failidest 268–270 algallikatega)

- Agendikood 1092 SE II lugemisele, istungeid 21.12 ei ole: https://kogulugu.ee/en
- TI-Hüpe uuring, tulemused 2026 lõpus, kasutus üle 90% / 63%: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Vahepunktid võidavad mõlemat äärmust, 48 osalejat, 81%, aeg −13,54%, 30 süsteemi kinnitused haruldased: https://piccini.app/papers/human-oversight-ai-agents/
- Kinnituse väsimus 13,6%, 17% → 5%, klassifikaator 89%, plaan 39% vs 3% (faili 270 kaudu): https://threat.cafe/blogs/post/approval-prompts-not-a-control
- AmPermBench 81,0% möödalaskmist, 36,8% failimuudatuste kaudu: https://arxiv.org/abs/2604.04978?context=cs.AI
- AuthorizationBench algallikas 19,2%, konsulteerimine vaatlus: https://arxiv.org/abs/2610.27548
- OAuth surnud kasutus 47,2%, 22 332 rakendust: http://content.material.security/hubfs/OAuth-Risk-Report-Material-Security.pdf
- GPC nimetajad ja andmevoo peatumine 8/34 (faili 270 kaudu): https://www.usenix.org/conference/usenixsecurity25/presentation/hausladen
