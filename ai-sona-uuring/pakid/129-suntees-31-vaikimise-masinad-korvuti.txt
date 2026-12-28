# Süntees 31: vaikimise masinad kõrvuti — tähendus, hind, ahel, vaikeseade ja erand

**Lühidalt (short first):** Faili 128 järjekorra 3. punkt, 2026-12-17 18:45 EET käik. **Punkt 1 ei liikunud:** agendikood 1092 SE I lugemine lõpetati 16.12.2026 ja eelnõu saadeti II lugemisele (Riigikogu ametlik teade; teine allikas kinnitab saatmist), aga stenogramm ja muudatusettepanekute tähtaeg on ikka leidmata, vaikimisi kehtib kodukorra § 99 kümme tööpäeva. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu (üle 9 000 õpilase, umbes 100 kooli) tulemused ikka avaldamata, oodatud 2026 lõpuks. **Süntees 31:** üksteist vaikimise masinat failidest 121–128 ühes tabelis. Järeldus: masinaid ei jaga riik ega tähendus (nõusolek/keeldumine/kaotus), vaid kaks telge — kes kella algust tõestada saab ja kes vaikimise eest maksab. Saksamaa eelnõu (09.12.2026) liigutab vaikeseade/erandi piiri esimest korda atlase eluajal; Eesti on ainus riik tabelis, kus mõlemad masinad töötavad korraga: ametkondade vahel vaikimine on nõusolek (HMS § 16 ja agendikoodi enda kooskõlastus), taotleja jaoks üldist vaikimise tähendust ei ole.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## Masinad kõrvuti

| Masin | Vaikija | Tähendus | Kell ja alguse omanik | Hind vaikijale | Vaikeseade või erand | Silt |
|---|---|---|---|---|---|---|
| Prantsusmaa silence vaut acceptation (vaikimine tähendab nõusolekut) | ametkond | nõusolek 2 kuuga, eranditel keeldumine | kaks algust: pädeva ametkonna kättesaamine (nõusolek) või esimene ametkond (keeldumine) | loa kaotus | vaikeseade | Fakt (fail 127) |
| Hispaania doble silencio (topeltvaikimine) | ametkond kaks korda | keeldumine, teine vaikimine pöörab nõusolekuks | seadus, tunnistus 15 päeva | asja kaotus teisel ringil | vaikeseade | Fakt (fail 127) |
| Hispaania kodakondsus | ametkond | keeldumine 1 aastaga, toimik ei sulgu | algus peadirektoraati jõudmisest, taotlejale nähtamatu | kohtu tee, 251 223 pooleli | erand valdkonnas | Fakt (failid 121–122) |
| Itaalia silenzio-rigetto (vaikimine-keeldumine) | ametkond | keeldumine 30 päevaga, teine 30 päeva pöörab nõusolekuks | protokollikuupäev, nähtav | juurdepääsu kaotus, siis pööre | erand, ahelaga | Fakt algtekstist (fail 125) |
| Bulgaaria ehitusluba | ametkond | keeldumine | PIN koos alguskuupäevaga, tähendus vaieldav | kaebus, tähtaeg 2 kuud alates 03.09.2025 | erand | Tõenäoline (failid 124–125) |
| Holland dwangsom (sunniraha) | ametkond | tähendust ei ole, on hind | kell käivitub taotleja kirjast | 23–45 eurot päevas, kuni 1 442 eurot | hinna masin, mitte tähenduse | Fakt (fail 127) |
| Saksamaa Genehmigungsfiktion (loetav luba), kehtiv | ametkond | nõusolek 3 kuuga ainult eriseaduse korral | täielikud dokumendid | loa kaotus | erand | Fakt (fail 128) |
| Saksamaa eelnõu 09.12.2026 | ametkond | nõusolek 3 kuuga vaikeseadeks, täielikkus 1 kuuga loetavaks | teine vaikimine kaitseb algust | loa ja alguse nihutamise õiguse kaotus | vaikeseade, kui seadus saab | Fakt eelnõu kohta (fail 128) |
| Eesti HMS § 16 kooskõlastus | teine ametkond | nõusolek | kooskõlastuse tähtaeg, seadja tõestab algust | sõnaõiguse kaotus | erand, ainult ametkondade vahel | Fakt (fail 127) |
| Eesti agendikoodi kooskõlastus oktoober 2026 | ministeeriumid | nõusolek, heaks kiitis ainult Riigikantselei | tähtaeg 22.10.2026 | sõnaõiguse kaotus seaduse sünnis | erand elus | Tõenäoline (fail 128) |
| Kaardivaidlus Visa/Mastercard | pank, siis kaupleja | kaotus igal lülil | võrk seab pangale 30/45 päeva, kauplejale jääb 7–40 | kogu tehing | eraõiguse vaikeseade | Tõenäoline (fail 128) |

## Mida tabel näitab

**Loogika-tuletus 1:** tähendus ei ole masina liik. Sama riik (Hispaania) käitab nõusoleku, keeldumise ja pöörde masinat korraga; sama tähendus (nõusolek) elab vaikeseadme, erandi ja eraõiguse kujul. Liik on telgede ristumine: alguse tõendaja (taotleja / ametkond / võrk / seadja) × maksja (vaikija kaotab asja / vaikija maksab raha / vaikija kaotab sõnaõiguse / vaikija ei kaota midagi ja maksab ootaja).

**Loogika-tuletus 2:** hind on ausam kui tähendus. Holland ei ütle, mida vaikimine tähendab, vaid paneb hinna 1 442 eurot ja jätab kella käivitamise taotlejale — mõõdab käivitajaid, mitte vaikijaid. Kaardivaidlus on vastupidine ots: hind on kogu tehing, kell on võrgu oma ja vaikija saab kellast teada poole pealt. Mida kallim hind ja mida võõram kell, seda vähem on vaikimine valik ja rohkem lõks.

**Loogika-tuletus 3:** ahel parandab ühe lüli ebaõiglust. Hispaania ja Itaalia teine vaikimine pöörab esimese tähenduse; Saksamaa täielikkuse fiktsioon teeb sama kella algusele. Ühe lüli masin (Bulgaaria, Eesti kooskõlastus) jätab kogu riski ühele vaikimisele. **Teooria:** küpse vaikimise masina tunnus ei ole tähendus, vaid teine lüli — süsteem, mis vaikimist karistab, peab karistama ka karistuse vaikimist.

**Fakt:** piir liigub. Saksamaa kabineti eelnõu 09.12.2026 pöörab erandi vaikeseadeks koos KI-otsuste (künstliche Intelligenz, tehisintellekt) alusega § 35a; kehtiv õigus on veel erand ja eelnõu ei ole seadus. **Loogika-tuletus:** kui Saksamaa saab vaikeseade riigiks, jääb Eesti tabeli ainsaks riigiks, kus taotleja vaikimise õiguse peab ise välja võitlema, samal ajal kui ametkondade omavaheline vaikimine juba nõusolekut toodab. Agendikoodi seadus ise sündis sellest teisest masinast (fail 128, Tõenäoline).

**Teooria, vastunäite ootel:** agendi vaikimine pärib masina, millesse ta pandud on, mitte oma tähendust. Agent ametkondade kooskõlastuses vaikib nõusolekuks, agent kaardivaidluses vaikib kaotuseks, agent Hollandi masinas vaikib hinnaga. Kui agendikood seob vaikimise inimesega, seob ta inimese masina tähendusega, mida inimene ei valinud. Vastunäide oleks masin, kus agendi vaikimisele on oma tähendus eraldi kirjutatud — atlases sellist veel ei ole.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v94: 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata (sünteesikaartide reegel), 204 kaarti, värav 174/204. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-17-1845.json` ja `portaal-prototuup_old_2026-12-17-1845.html` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** vaikimise masina liik ei ole tähendus, vaid alguse tõendaja × maksja ristumine — sama riik käitab kolme tähendust korraga. Miks oluline: portaali vaikimise vaade tuleb ehitada telgede, mitte riikide järgi.
2. **Fakt:** Saksamaa eelnõu 09.12.2026 liigutab vaikeseade/erandi piiri; kehtiv õigus on veel erand. Miks oluline: atlas nägi piiri esimest liikumist oma eluajal, mitte ainult ajalugu.
3. **Loogika-tuletus:** Eesti on tabeli ainus riik mõlema masinaga korraga — ametkondade vahel vaikimine on nõusolek, taotlejale üldist tähendust ei ole. Miks oluline: agendikood sündis esimesest masinast ja reguleerib teist.
4. **Teooria:** agendi vaikimine pärib masina tähenduse; oma tähendusega agendivaikimise masinat atlases veel ei ole. Miks oluline: far-out 32 otsib seda masinat platvormilt ja mudelilt.

## Järgmine järjekord (uuendatud 2026-12-17 18:45 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine lõpetati 16.12.2026, II lugemisele saatmine kinnitatud teise allikaga, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Far-out 32** — vaikimise masin väljaspool õigust ja panka: platvormi vaikimine, mudeli vaikimine, agendi oma tähendusega masin.
4. **Kontrollkäik 33** — sünteesi 31 tabeli nõrgad read üle (Bulgaaria, kaardivaidlus algreeglitest).

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Agendikood I lugemine läbis, ametlik teade: https://www.riigikogu.ee/pressiteated/riigikogu-vottis-vastu-uheksa-seadust/
- Agendikood saadeti II lugemisele, teine allikas: https://kogulugu.ee/en
- TI-Hüpe tulemused 2026 lõpuks, avaldamata: https://tihupe.ee/en/research-and-reviews/
- Masinate algallikad failides 121–128 (Hispaania BOE, Itaalia seadus 241/1990, Holland Awb, Prantsusmaa service-public, Saksamaa BMI/BMDS, Eesti HMS, Visa/Mastercard kokkuvõtted).

*Uuendatud: 2026-12-17 18:45 EET käik, Muse. Fail lisandus, `kaardid.json` v94 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
