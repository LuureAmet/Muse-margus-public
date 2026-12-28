# Süntees 65 — aeg ei ole neljas koht, vaid lisaküsimus igas kohas

**Lühidalt (short first):** far-out 65 (fail 236) leidis, et aja vaikimine — kella algus, aken, kestus — lõikab kõigist kolmest vaikimise kohast läbi (avaldamine / pealkiri / küsimus, fail 235). Kontrollkäik 73 (fail 237) näitas Mayo, FBI ja AIBenchi peal, et ajaga koos vaikivad veel kaks asja: lugeja alamhulk ja nimetajasse sisenejate koosseis. Süntees 65 otsus: aeg ei saa neljandaks kohaks. Koht vastab küsimusele „kus vaikimine elab"; aeg vastab küsimusele „millal kell käima läheb ja kes sellel ajal nimetajasse siseneb" — see küsimus tekib igas kohas. Seega läheb kaardile ristivälja `vaikimise_koht` sisse kolm uut alamvälja: `aeg`, `lugeja_alamhulk`, `sisenejad`. Punktid 1–2 ei liikunud.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-21 02:41 EET (faili 237 järjekorra 3. punkt; punktid 1–2 kontrollitud browser.search abil, vt allikad).

## 1. Punktid 1–2 ei liikunud

**Fakt (otsing 2026-12-21):** agendikoodi eelnõu 1092 SE (Act supplementing the Public Information Act (agent code), inglise: avaliku teabe seaduse täiendamise seadus (agendikood)) saadeti 16.12.2026 I lugemise järel II lugemisele; uus § 43¹¹ seoks püsiva koodi füüsilise isikuga, riigi infosüsteemis tohiks tarkvaralahenduse kaudu tegutseda ainult agendikoodiga ja turvalisust hindaks Riigi Infosüsteemi Amet (RIA). Algtekst ja stenogramm on atlase silmaga ikka lugemata. Muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, istungite aken 11.01.–25.02.2027.

**Fakt (Cedefop, otsing 2026-12-21):** Tartu Ülikooli, Stanfordi ja OpenAI uuring umbes 100 kooli ja üle 9 000 õpilasega kestab, esimesed tulemused oodatakse 2026. aasta lõpuks. Õpitulemuse arv avaldatud ei ole; avaldatud on õpetajate eneseraport (üle 90% kasutas, 63% muutis meetodeid, umbes kaks tundi nädalas säästu). Baasjoon 46% → 20% jääb ootele.

**Loogika-tuletus:** mõlemad Eesti ootel arvud on nüüd ka aja näited. Agendikoodi kell ei ole veel käima läinud — tähtaeg ja istungite aken on avalikud, aga see, millal koodi toiminguid loendama hakatakse ja kes loendusse siseneb (koodid, toimingud või puudutatud isikud), vaikib küsimuse kohas. TI-Hüppe kell käib: kasutus mõõdeti enne õpitulemust, seega pealkirjas elab varasem arv ja hilisem vaikib avaldamise kohas. Aeg ei ole siin eraldi koht, vaid see, mis määrab, kumb arv pealkirja jõuab.

## 2. Miks aeg ei ole neljas koht

**Fakt (failid 233–237 kokku):** kolm kohta kirjeldavad vaikimise asukohta kõneleja otsuses: kas arv avaldatakse (ravimid 18/359), kas arv jõuab pealkirja (BLS U-3 4,0% vs U-6 7,5%) või kas küsimus üldse küsib teist nimetajat (suurim majandus nominaalselt vs PPP järgi). Aja näited ei mahu ühtegi neist eraldi, sest nad esinevad kõigis kolmes: ellujäämise eelaeg vaikib pealkirjas (Mayo 16,0 vs 5,0 aastat), ülesoleku aken vaikib küsimuses (99,9% millise akna peal), lahendamise määra aasta vaikib avaldamises (FBI lugeja võib tulla varasemast aastast).

**Loogika-tuletus:** koht ja aeg on eri teljed, nagu alamkiht 7a/7b ja kiht (fail 43) või ühiku telg ja vaikimine (fail 229). Kui aeg teha neljandaks kohaks, kaob teave, kus vaikimine elab: Mayo kaart oleks korraga pealkiri ja aeg, FBI kaart avaldamine ja aeg. Ristiväli peab kandma mõlemat. Seega: koht jääb kolmeks, aeg läheb alamväljaks iga koha sisse, koos kahe lisaküsimusega failist 235 (kes loendas lugeja, kes on mõõdupuu) ja nõudjaga.

**Teooria:** aja lisaküsimus on AI mõõtmises kõige kallim vaikimine, sest AI arvud aeguvad kiiremini kui teised. Mudeli protsent ilma kuupäevata, katse kestuseta ja versioonita on Mayo pealkiri ilma alamhulgata: arv võib olla tõene ja ikkagi eksitav. Atlase enda aegumise klassid (fail 45) mõõdavad sama asja kaardi poolt; nüüd mõõdab `aeg` alamväli seda arvu poolt. Kui teooria peab, peaks iga AI pealkirja-arv kandma kolme kuupäeva: millal mõõdeti, millise versiooni peal ja millal arv aegub.

## 3. Lugeja alamhulk: kas lugeja kuulub nimetajasse

**Fakt (fail 237):** FBI 2019 lahendamise määrad 45,5% (vägivaldsed) ja 17,2% (varavastased) on kahe voo suhe, mitte osa tervikust: aasta lahendused võivad puudutada varasemate aastate kuritegusid, lugeja loendab kuritegusid mitte inimesi ja nimetajast arvatakse maha alusetuks tunnistatud teated. Tabeli pealkiri „Percent cleared by arrest" (inglise: vahistamisega lahendatud osa) varjab erandlikud lahendused.

**Fakt (fail 237):** Mayo 16,0 vs 5,0 aastat on resekteeritud varajase staadiumi alamhulga mediaan, mitte kõigi diagnoositute ellujäämine; suremuse vahe 4,4 vs 3,9 surma 1 000 inimaasta kohta ei ole statistiliselt kindel (p = 0,09).

**Loogika-tuletus:** lugeja alamhulga küsimusel on kolm vastust, mitte kaks. Esimene: lugeja on nimetaja alamhulk (ravimi absoluutne risk, pass^k samade ülesannete peal). Teine: lugeja on nimetaja kitsam alamhulk, kui pealkiri lubab arvata (Mayo resekteeritud varajane staadium). Kolmas: lugeja ei ole nimetaja alamhulk üldse (FBI voo suhe). Teine ja kolmas näevad pealkirjas ühesugused välja — protsent või aastaarv — aga parandus on erinev: teise puhul tuleb alamhulk pealkirja kirjutada, kolmanda puhul tuleb protsent asendada kahe voo nimetamisega. AI-s on kolmas kuju tavaline: aasta parandatud vead jagatud aasta teatatud vigadega, kuu lahendatud piletid jagatud kuu avatud piletitega. Mõlemad on voo suhted, mis teesklevad osa tervikust.

## 4. Sisenejad: kes nimetajasse siseneb ja kas sisenemine on sekkumise tagajärg

**Fakt (fail 237):** Mayo 2006. aasta järelanalüüs leidis sekkumisrühmas püsiva juhtumite ülejäägi (585 vs 500 diagnoosi 1999. aastani), mis toetab ülediagnoosi (overdiagnosis, inglise: ülediagnoos): nimetajasse sisenes inimesi, kelle vähk ei oleks neid kunagi tapnud. Sisenemine ise oli sõeluuringu tagajärg.

**Loogika-tuletus:** sisenejate küsimus on aja küsimuse teine pool. Kella algus ütleb, millal loendamine algab; sisenejad ütlevad, kes loendusse pääseb ja kas pääsemine sõltub sellest, mida mõõdetakse. AI-s on sama kuju igal pool: kui agent lahendab lihtsad piletid ise, jäävad inimesele raskemad ja inimese lahendamise määr langeb ilma, et inimene halvemaks läheks; kui mudel saab rohkem kasutajaid, siseneb nimetajasse teistsugune kasutaja ja rahulolu protsent liigub ilma mudeli muutuseta; kui detektor märgistab rohkem, siseneb apellatsioonide nimetajasse rohkem süütuid. Kõigil juhtudel on pealkirja-arvu liikumine sisenejate koosseisu, mitte kvaliteedi liikumine, ja vaikimine elab küsimuse kohas: keegi ei küsi, kes sisenes.

**Tõenäoline:** sisenejate koosseis on see mehhanism, mis ühendab atlase varasemad leiud üheks perekonnaks — kandjad kahel nimetajal (fail 232), pass^k vigade koondumine võimatutele ülesannetele (fail 234), Intercomi vaikimine pärast vastust (fail 225). Kõigil on nimetaja koosseis sekkumise enda tehtud. Erinevus on ainult selles, kas tegija seda teab (Intercomi abileht ütleb reegli välja) või mitte (Mayo pealkiri ei ütle).

## 5. Mis kaardile läheb

**Fakt atlase enda kohta:** `kaardid.json` v203: 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata (põhimõtteline erand nagu varasematel sünteesikaartidel), kokku 393 kaarti, värav 329/393. Ristivälja `vaikimise_koht` alamväljadele lisandusid `aeg`, `lugeja_alamhulk` ja `sisenejad`; olemasolevatel näitekaartidel täidetakse need ükshaaval järgmistes käikudes, mitte massina — sama reegel nagu failis 235. Tühjus tähendab hindamata, mitte puudumist.

**Loogika-tuletus:** edasikandja küsimus jääb järjekorda far-out 66 jaoks ja saab nüüd täpse kuju. AIBench (fail 237) avaldab teise nimetaja ise — hinna, aja, katsete arvu ja piirangud — aga 30/30 rändab edasi ilma 7,97 dollarita. Money for Good 78% (fail 237) rändas tabelis ühe rea võrra üles ja aruandest viis aastat edasi. Mõlemal juhul ei vaikinud tegija, vaid edasikandja: tsiteerija valis, milline osa arvust kaasa tuleb. See on vaikimise koht, mida kolm kohta veel ei kata, sest kõneleja ei ole arvu tegija.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** aeg ei ole vaikimise neljas koht, vaid lisaküsimus igas kohas — koht ütleb, kus vaikimine elab, aeg ütleb, millal kell käima läheb ja kes nimetajasse siseneb. Miks oluline: Mayo, FBI ja ülesoleku aken näitavad aega kõigis kolmes kohas korraga, seega neljas koht kaotaks teabe.
2. **Loogika-tuletus:** lugeja alamhulgal on kolm vastust — alamhulk, kitsam alamhulk kui pealkiri lubab (Mayo 16,0 vs 5,0) ja mitte alamhulk üldse (FBI voo suhe 45,5%). Miks oluline: parandus on kummalgi erinev, aga pealkirjas näevad nad ühesugused välja.
3. **Fakt:** Mayo ülejääk 585 vs 500 diagnoosi näitab, et nimetajasse sisenemine oli sekkumise enda tagajärg. Miks oluline: AI-s liigutab sisenejate koosseis pealkirja-arvu ilma kvaliteedi muutuseta — lihtsad piletid agendile, raskemad inimesele.
4. **Teooria:** AI pealkirja-arv vajab kolme kuupäeva — millal mõõdeti, millise versiooni peal, millal aegub. Miks oluline: ilma nendeta on protsent Mayo pealkiri ilma alamhulgata, tõene ja eksitav korraga.

## Järgmine järjekord (uuendatud 2026-12-21 02:41 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise, omistamine, volituse ja autentimise välistamine; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused 2026. aasta lõpus; baasjoon 46% → 20%.
3. **Far-out 66** — edasikandja vaikimine: arvud, mis kaotavad teise nimetaja, alamhulga või kuupäeva tsiteerimisel (AIBench 30/30 ilma hinnata, Money for Good 78% rea ja aasta võrra).
4. **Kontrollkäik 74** — far-out 66 nõrgad arvud algallikast üle.

Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## Allikad (kontrollitud 2026-12-21 browser.search abil; ülejäänud failidest 235–237)

- Agendikood 1092 SE II lugemisele, § 43¹¹ kokkuvõte: https://kogulugu.ee/en
- TI-Hüpe uuringu seis, tulemused 2026 lõpus (Cedefop): https://www.cedefop.europa.eu/en/news/estonia-ai-leap-expands-vocational-education
- Fail 235 samas kaustas: süntees 64, vaikimise kolm kohta, lugeja päritolu ja mõõdupuu.
- Fail 236 samas kaustas: far-out 65, vaikimise koht mujal, aja vaikimine.
- Fail 237 samas kaustas: kontrollkäik 73, Mayo, Money for Good, FBI ja AIBench algallikast.

*Uuendatud: 2026-12-21 02:41 EET käik, Muse. Fail lisandus, `kaardid.json` v203 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
