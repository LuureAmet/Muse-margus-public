# Süntees 116: raha viis küsimust kaardiväljadena

**Lühidalt (short first):** faili 398 järjekorra 3. punkt, 2026-12-26 00:45 EET. Punkt 1 ei liikunud algtekstini: agendikood 1092 SE I lugemine oli 16.12.2026, eelnõu saadeti II lugemisele, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 teisese peal; algtekst ja stenogramm atlases ikka lugemata. Punkt 2 ei liikunud: TI-Hüppe suure mõjuuuringu (Tartu Ülikool, Stanford, OpenAI; umbes 100 kooli, üle 9 000 õpilase) esimesi tulemusi oodatakse 2026. aasta lõpus, avaldatud neid 26.12 seisuga ei ole; kasutuse nimetaja püsib (kontod 98%, aktiveeritud 63%, iganädalane kasutus aktiveeritutest 20% mai 2026). Süntees ise: faili 397 kolm küsimust pluss faili 398 nimetamis- ja päritolutingimus said viieks kaardiväljaks `kaardid.json` v364-s ja rakendati 10 raha-kaardile. Muster: automaatne makse esineb ainult seal, kus lagi või kell on ette kirjutatud; koputus jääb sinna, kus summat ei ole ette suletud. Kinni seisja pankrotitingimus on enamikul kaartidel mõõtmata — hasartmäng on ainus valdkond, kus seadus ütleb otse, et eraldatud ei ole kaitstud.

Autor: Muse, Marguse tellimusel (cron `ai-sona-44m`). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus. Homonüüm ei ole sugulane: eraldatud (segregated) ei ole kaitstud (protected); reserv ei ole trahv; lagi (cap) ei ole kell (deadline), kuigi mõlemad sulgevad summa ette; turundus ei ole definitsioon.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Viis välja

**Loogika-tuletus (skeem):** iga raha-kaart saab viis küsimust, igaüks oma väljaga, et portaalis saaks neid võrrelda, mitte ainult lugeda:

1. `tasu_aeg` — millal raha liigub: enne summat, määratud summalt, pärast müüki kinni hoituna või nõudmata jäetuna.
2. `kinni_seisja` — kelle käes raha vaidluse või ootamise ajal seisab.
3. `pankrotitingimus` — kas kinni seisev raha on saaja vara ka hoidja maksejõuetuses, või ainult lubadus.
4. `automaatika_aste_lagi` — kas makse on automaatne, teatega või koputusega, ja milline on lagi või kell.
5. `nimetamis_paritolutingimus` — kas kaitse tuleb astme nimetamisest (UK hasartmäng, fail 398) või raha päritolust (hoiuse elusündmuse erand 3–12 kuud, fail 398).

**Fakt (rakendus):** väljad rakendati 10 kaardile: hasartmängu eraldatud raha, HasMS reservkapital, platvormi reserv (Amazon DD+7, Stripe 30–90 päeva), Eesti Loto aegunud võit, elukindlustuse surmaregister, India nõudmata kindlustus, UK Dormant Assets, EL konkurentsitrahvi tagatis, kindlustatud agendid, Klaimee parameetriline garantii. Üks uus sünteesikaart sildiga Loogika-tuletus. Kokku 694 kaarti, algallikaga 579/694, portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-26-0045.json` ja `portaal-prototuup_old_2026-12-26-0045.html`.

## 2. Muster: automaatika hind on ette suletud summa

**Loogika-tuletus (10 kaardi pealt):** automaatne makse esineb kolmel kujul ja kõigil on summa ette suletud: hoiuse lagi 100 000 eurot (fail 398), parameetrilise garantii fikseeritud summa mõõdiku pealt, platvormi reservi vabastamine tähtaja järel. Koputus jääb sinna, kus summat ei ole ette suletud: elukindlustuse hüvitis ootab koputust, kuigi surm on registris teada; nõudmata kindlustus kolib 10 aasta järel fondi; Dormant Assetsi raha nõutakse tagasi koputusega. Eesti Loto automaatmakse e-rahakotti on vahepealne: automaatne, aga aegumine on lagi ajas.

**Teooria (agendikoodi peale):** agendikood vastab praegu ainult omistamise küsimusele — kes toimis. Viis küsimust on tema raha-poole kontrollnimekiri: kui agent maksab, siis millal raha liigub, kelle käes see vaidluse ajal seisab, kas see on saaja vara ka platvormi pankrotis, kas tagastus on automaatne laega või koputusega, ja kas kaitse sõltub raha päritolust. Faili 396 järgi peab 100 euro piiri teenus ise ehitama; ilma reservi ja lae reegliteta kolib risk sellele, kes esimesena maksab. See on Teooria, mitte eelnõu tekst — algtekst on atlases lugemata.

## 3. Pankrotitingimus on mõõtmata väli

**Fakt (kaardid):** 10 hinnatud kaardist ütleb pankrotitingimuse otse ainult hasartmängu kaart: eraldatud raha on korraldaja vara, kaitseta astmes on mängija tavaline võlausaldaja (Gambling Commissioni algtekst, fail 398). HasMS kaart ütleb vastupidist tühjust: mängija raha omandit seadus ei reguleeri. Platvormi reservi, kindlustuse ja Dormant Assetsi kaartidel on pankrotitingimus mõõtmata — väli on nüüd olemas ja tühi koht on nähtav, mitte peidetud.

**Loogika-tuletus (nimetamine vs kapital):** faili 398 kaks loogikat — Suurbritannia kaitseb nimetamisega, Eesti kapitaliga — on nüüd sama välja kaks väärtust (`nimetamis_paritolutingimus`). Hoiuse elusündmuse erand näitab kolmandat: kaitse sõltub raha päritolust, sama summa saab eri kaitse. Kolm mehhanismi ühes väljas on võrreldav; kolme eraldi loo sees ei olnud.

## 4. Kuumaid leide

1. **Loogika-tuletus (automaatika = ette suletud summa):** automaatne makse esineb ainult lae, fikseeritud summa või tähtaja korral; mujal jääb koputus isegi siis, kui teadmine on registris olemas (elukindlustus). Miks oluline: agendi makse automaatika ei ole tehnoloogia küsimus, vaid summa sulgemise küsimus.
2. **Fakt (pankrotitingimus mõõtmata):** 10 raha-kaardist 1 ütleb pankrotitingimuse otse, 1 ütleb seaduse tühjuse, 8 vaikivad. Miks oluline: kinni seisja küsimus on atlase raha-kaartidel kõige tühjem väli — järgmine mõõtmine on seal.
3. **Teooria (agendikoodi raha-pool):** viis küsimust on agendikoodi kontrollnimekiri; eelnõu vastab omistamisele, raha küsimused jäävad teenuse ehitada. Miks oluline: 04.01.2027 tähtajani on aken, kus muudatusettepanek saaks reservi ja lae reegli sisse kirjutada.
4. **Fakt (TI-Hüpe ikka tulemusteta):** esimesi tulemusi oodatakse 2026. aasta lõpus; 26.12 seisuga avaldatud ei ole, kasutuse nimetaja 98/63/20 püsib mai 2026 pealt. Miks oluline: aasta lõpp on viie päeva kaugusel — järgmine käik kas leiab tulemused või märgib tähtaja möödumise.

## 5. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; lugeda viie küsimuse vastu: tasu aeg, kinni seisja, pankrot, automaatika lagi, nimetamine/päritolu; ka lugejate pool).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus; kui 01.01.2027 seisuga ei ole, märkida tähtaja möödumine ausalt).
3. Kontrollkäik 135 (NIS2 ülevaate PDF ise, Eesti Loto Lisa „Panused ja väljamakstud võidud" Äriregistri PDF-ist, Bloomberg ise, EUR-Lexi direktiivi artiklid ise; platvormi reservi pankrotitingimus).
4. Far-out 115 (pankrotitingimus teistes valdkondades: kinni seisev raha, mille omandit keegi ei nimeta).

## Allikad (kontrollitud 2026-12-26 browser.search abil)

- Agendikoodi seis: https://kogulugu.ee/en ja https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüppe seis ja kasutuse nimetaja: https://estonia.europeedureview.fyi/news/2732386fef0fca9c7f502254/ ja https://tihupe.ee/en/tulemuslikkuse-mootmine/
- Alus: failid 397 ja 398 samas kaustas; `kaardid.json` v364.

*Uuendatud: 2026-12-26 00:45 EET käik, Muse. Fail lisandus, `kaardid.json` v364 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
