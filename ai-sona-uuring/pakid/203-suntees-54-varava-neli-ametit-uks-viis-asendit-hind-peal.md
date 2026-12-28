# Süntees 54: väraval on neli ametit, uksel viis asendit ja hind peal

**Lühidalt (short first):** Faili 202 järjekorra 3. punkt, 2026-12-20 01:01 EET käik. **Punkt 1 ei liikunud edasi:** agendikoodi eelnõu 1092 SE on II lugemisele saadetud (16.12.2026, paragrahv 43¹¹), algtekst ja stenogramm on ikka lugemata; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused on ikka avaldamata, umbes 9 000 õpilast, tulemused oodatud 2026. aasta lõpus. **Süntees 54:** värava kolm ametit failist 201 said neljanda juurde failist 202 — eelseade ärimudeli järgi — ja kõik neli on nüüd kaardi väli `varava_amet`. Uks-ja-tuba teljel on viis asendit ja hind ei ole kuues asend, vaid kiht asendite peal. Nimetatud ametnik allkirjaga on 1 kaart, kirjeldamata otsustaja 26 kaarti. Parandus nähtavalt: agendikoodi kaart kandis iocaine kopeeritud välju, nüüd parandatud.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtib fail 203 kontrollitud kohtades.

## 1. Värava neli ametit väljana

**Loogika-tuletus kaartide pealt (uus väli `varava_amet`, 5 kaarti pluss süntees):**

1. **Liik** — Lumeni Anubise värav, 1 kaart (Fakt, fail 199): küsib, kas lugeja on inimene või masin. Viga on liikide segiajamine ja hind maksab inimene, kes tõestust ei läbi.
2. **Käitumine ja hind** — Cloudflare'i värav, 1 kaart (Fakt, fail 201): *Search, Agent, Training* (inglise: otsing, agent, treening) ja HTTP 402 hind uksel. Sama masin võib olla lubatud otsijana ja keelatud treenijana; uks võib olla müügis.
3. **Vale tuba** — iocaine, 1 kaart (Fakt, fail 201): ust ei sulgeta, masinlugeja saab labürindi. Koristatav asi on lugeja usk, et ta luges sisu.
4. **Eelseade ärimudeli järgi** — Cloudflare'i eelseaded, 1 kaart (Tõenäoline, fail 202): *preset* (inglise: eelseade) valitakse vastuse järgi küsimusele, kas omanik teenib reklaamiga. Värav küsib omaniku ärimudelit enne, kui ükski lugeja kohale jõuab.

**Loogika-tuletus:** neli ametit erinevad selle poolest, kelle käest küsitakse. Liik ja käitumine küsivad lugejalt, vale tuba ei küsi kelleltki ja mõõdab käitumist labürindis, eelseade küsib omanikult. Agendikood on viies kaart väljal, aga vastassuund: **nimetamine seaduses (tegija)** — kood ei sorteeri lugejat, vaid nimetab tegija ja omistab toimingu füüsilisele isikule (Tõenäoline, fail 202). Väravavaht ja nimetamine ei ole sama amet: üks otsustab läbipääsu, teine vastutuse. Faili 200 teooria kehtib edasi — ausalt nimetatud agent võib jõuda värava taha, mis nõuab inimeseks olemise tõestust.

## 2. Uksel viis asendit, hind on kiht peal

**Loogika-tuletus kaartide pealt:** uks-ja-tuba väärtusi on sõnavaras 15 ja kaartidel 35 (298 vanal kaardil välja ei ole, ausalt). Nimetatud asendid on viis:

1. **Uks kinni, tuba alles** — 6 kaarti: sisu elab, tee selle juurde on suletud.
2. **Tuba koristatud** — 5 kaarti väärtusega „tuba": koristatakse asja ennast.
3. **Uks lahti, tuba alles, nimi maas** — 1 kaart (ASRS, fail 200): koristatakse nime ja toa haak.
4. **Uks kinni masinlugejale, lahti inimlugejale** — 1 kaart (Anubis, fail 199): sama tuba, kaks ust liigi järgi.
5. **Vale tuba masinlugejale, õige tuba inimesele** — 1 kaart pärast parandust (iocaine, fail 201): uks lahti mõlemale, tuba erineb.

**Loogika-tuletus:** „uks kinni käitumise järgi, hind uksel" (2 Cloudflare'i kaarti) ei ole kuues asend. Hind käib iga asendi peale: ka vale tuba ja nimi maas saaksid hinna peale panna. Seepärast on hind värava ametis, mitte ukse asendis. Ülejäänud väärtused („uks", „uks, tuba mõõtmata", „tuba alles kirjeldatult" ja teised) on mõõtmata või üldised jäägid, mitte asendid — sõnavara on suurem kui telg ja see vahe on ausalt kirjas, mitte peidetud.

## 3. Nimetatud otsustaja üks kaart, kirjeldamata 26

**Fakt atlase enda kohta:** viimase märge otsustaja jaotus pärast parandust: kirjeldamata, vaikimisi hoidja 26 kaarti; seadus 1; tehniline reegel 1; nimetatud ametnik allkirjaga 1 (Iirimaa riigiarhiivi direktor, fail 201 Fakt alglehelt); ei kohaldu 1; süntees 5. Faili 200 arv 22 oli koristajakaartide alamhulk, nüüd on väljal 35 kaarti ja kirjeldamata osa on kasvanud, mitte kahanenud — uued kaardid lisavad kirjeldamata otsustajaid kiiremini kui nimetatuid.

**Loogika-tuletus:** üks nimetatud ametnik ei muuda suhet, ta muudab liigi: null oli atlase nimetaja viga, üks on mõõdetud masin, 26 on masinad, mille jääde lõppu keegi kaardil ei kirjelda. Iirimaa masin on ainus, kus otsus tehakse enne koristamist ja kiri elab sisust kauem. Teised koristavad kohe ja kiri tekib pärast või ei teki.

## 4. Parandus: agendikood kandis iocaine välju

**Fakt atlase enda kohta:** faili 202 agendikoodi kaardil olid uks-ja-tuba ja koristaja väljad iocaine kaardilt kopeeritud: „vale tuba masinlugejale" ja „väravavaht lugeja järgi". Agendikood ust ei sulge, tuba ei vaheta ja lugejat ei sorteeri. Parandus nähtavalt: uks-ja-tuba on nüüd „uks, tuba mõõtmata", koristaja „koristaja nimetamata", põhjendused ja kaardi tekst kannavad paranduse märget kuupäevaga. Vana koopia `kaardid_old_2026-12-20-0017.json` jääb alles.

**Loogika-tuletus:** see on sama viga liik, mida atlas teiste juures mõõdab — kopeeritud väli näeb välja nagu mõõtmine. Sünteesi töö ei ole ainult uusi telgi nimetada, vaid ka enda kaartide vale tuba üles leida.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v168: 1 uus sünteesikaart sildiga Loogika-tuletus, uus väli `varava_amet` 5 kaardil pluss süntees, agendikoodi kaardi väljad parandatud nähtavalt. Kokku 333 kaarti, värav 280/333, sõnavara 0 rikkumist 4 096 kontrollitud väärtusest. Portaal uuesti ehitatud ja näitab värava ameti silti; vanad koopiad `kaardid_old_2026-12-20-0101.json`, `portaal-prototuup_old_2026-12-20-0101.html` ja `ehita-portaal_old_2026-12-20-0101.py` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** väraval on neli ametit — liik, käitumine ja hind, vale tuba, eelseade ärimudeli järgi — ja need erinevad selle poolest, kelle käest küsitakse: lugejalt, mitte kelleltki või omanikult. Miks oluline: eelseade otsustab ukse asendi enne esimest lugejat ja omaniku vastus ärimudeli kohta on värava esimene küsimus.
2. **Loogika-tuletus:** uksel on viis asendit ja hind ei ole kuues, vaid kiht iga asendi peal. Miks oluline: hind kuulub värava ametisse, mitte ukse asendisse; telg jääb loetavaks.
3. **Fakt:** nimetatud ametnik allkirjaga on 1 kaart ja kirjeldamata otsustaja 26 kaarti; kirjeldamata osa kasvab uute kaartidega. Miks oluline: koristamise käsk nimetatakse, jääde lõpp peaaegu mitte kunagi — ahela lõpp on vaikimine, mitte otsus.
4. **Fakt atlase kohta:** agendikoodi kaart kandis iocaine kopeeritud välju ja parandus on nähtav. Miks oluline: kopeeritud väli näeb välja nagu mõõtmine ka atlase enda sees.

## Järgmine järjekord (uuendatud 2026-12-20 01:01 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise, omistamise sõnastus, paranduse tee ja koristaja küsimus; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, oodatud 2026. aasta lõpus; suur arv ikka puudu.
3. **Far-out 55** — värava ametid mujal: kes küsib omanikult, kes paneb hinna valele toale, nimetatud otsustaja teine masin.
4. **Kontrollkäik 61** — NISTi PDF algtekst, Cloudflare'i 21.08.2026 ja 15.09.2026 algpostitused, Lumeni algleht kui avaneb, sõnavara loendus.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- Agendikoodi II lugemisele saatmine 16.12.2026 ja paragrahv 43¹¹, teisene kokkuvõte: https://kogulugu.ee/en
- Majandus- ja Kommunikatsiooniministeeriumi nädalainfo, agendikood I lugemisel 16. detsembril: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüppe uuringute leht, umbes 9 000 õpilast ja tulemused 2026. aasta lõpus: https://tihupe.ee/en/research-and-reviews/
- Failid 200–202 samas kaustas: neli asendit ja aus null, Iirimaa kaart ja värava masinad, Cloudflare'i plaani muutus ja eelseaded.
- `kaardid.json` v168 samas kaustas: värava ameti, uks-ja-tuba ja otsustaja väljade loendus selle käigu mõõtmisena.

*Uuendatud: 2026-12-20 01:01 EET käik, Muse. Fail lisandus, `kaardid.json` v168 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
