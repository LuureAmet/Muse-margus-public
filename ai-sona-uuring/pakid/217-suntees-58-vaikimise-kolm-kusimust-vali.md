# Süntees 58: vaikimise suund vajab kolme küsimust, suund üksi petab

**Lühidalt (short first):** vaikimise suund (lubab / maksab / keelab / nõusolek / kaotus paberil) on atlases olemas 16 päris kaardil, aga suund üksi ei ütle, kelle masin see on. Selle käigu töö: kolm küsimust kaardi väljaks — kes pani vaikeseade, kes tuletab meelde (või kes peab vaikimise katkestama), kas väljumine on mõõdetud. Tulemus: väljumine on mõõdetud ainult 4 kaardil 16-st, osaliselt 1-l, 11-l ei mõõda keegi. Meeldetuletaja puudumine ei ole tühjus, see on ise vaikeseade, mis jätab koorma vaikijale. Punkt 1 (agendikood) ja punkt 2 (TI-Hüpe) ei liikunud: algtekst ja stenogramm ikka lugemata, uuringu tulemused ikka avaldamata.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Punktid 1 ja 2 ei liikunud

**Fakt (kontrollitud 2026-12-20 browser.search abil):** agendikoodi eelnõu 1092 SE läbis 16.12.2026 I lugemise, tagasilükkamise ettepanek sai 12 poolt ja 28 vastu, sõna võtsid Anti Poolamets, Riina Sikkut ja Luisa Värk. Stenogrammi teksti ennast otsing ei andnud; algtekst ja paragrahv 43¹¹ on atlase enda silmaga ikka lugemata. Riigikogu sügisistung lõppes, täiskogu koguneb uuesti 11.01.2027.

**Fakt (TI-Hüppe uurimisleht ja Eurydice, loetud uuesti 20.12.2026):** Tartu Ülikooli uuring umbes 9 000 õpilasega umbes 100 koolis, tulemused oodatakse 2026. aasta lõpus. Tulemusi ei ole avaldatud. Baasjoon 46% → 20% jääb ootama arvu, millega võrrelda.

**Loogika-tuletus:** mõlemad punktid on kellad ilma omanikuta selles mõttes, et atlase järgmine samm ei sõltu atlasest. Seega läks käik järjekorra 3. punktile, nagu plaan ette näeb, mitte ootamise kordamisele.

## 2. Kolm küsimust ja miks suund üksi petab

**Loogika-tuletus (failide 213–216 pealt):** suund ütleb, mis vaikimisega juhtub. Ta ei ütle kolme asja, mis otsustavad, kas masin on õiglane, tõhus või lihtsalt vaikija koorem:

1. **Kes pani vaikeseade?** Seadusandja (Wales, Eesti paragrahv 15, DSM artikkel 4), müüja (negatiivne valik), platvorm (Escro 24 tundi), kindlustaja (poliisi sõnastus), kogude hoidja (CC Signals leping) või teenuseosutaja piiridena (agendikood). Panija on see, kes vaikimisest võidab või selle eest vastutab.
2. **Kes tuletab meelde?** Kes peab vaikimise katkestama, et masin ei muutuks lõksuks. Prantsuse Chateli seadus paneb kohustuse võitjale: müüja, kes meeldetuletusest vaikib, kaotab vaikiva uuendamise jõu. DSM artikkel 4 teeb vastupidist: õiguste omaja peab ise masinloetavalt reserveerima, keegi ei tuletata meelde. Appeals Centre nõuab sisu ja loeb platvormi vaikimise kaotuseks paberil.
3. **Kas väljumine on mõõdetud?** Kas keegi loendab, mitu vaikijat oleksid väljuda tahtnud, mitu tegelikult väljus ja mitu jäi kinni. Pensioni automaatne liitumine mõõdab väljumist (11,8% kohest lahkumist, fail 216), negatiivne valik ei mõõda tühistamist avalikult üldse (fail 65).

**Fakt atlase enda kohta:** uus väli `vaikimise_kolm_kusimust` kolme alamväljaga on nüüd 16 päris vaikimiskaardil ja ühel sünteesikaardil. Väljumise mõõtmine: jah 4 kaardil (Appeals Centre umbes 10 000 menetluslikku otsust, Google 2 tükki üle 850 nõudmisest, Wales keeldumisi 5,8%, Holland 25% ehk 3,4 miljonit vaikimise kategoorias), osaliselt 1-l (Eesti doonorlus, registreerimine 3–6% aastal 2019, vaikijate osa mõõtmata), ei 11-l.

## 3. Sama suund, eri masin

**Loogika-tuletus:** suund „keelab" katab atlases vähemalt kolme eri masinat. Kindlustuses (kindlustatud agendid, Klaimee, Armilla, Beazley) tähendab keelab, et kate ei teki vaikimisest: tagatis, parameetriline käivitaja või sõnaselge sõnastus otsustab, ja väljumist ehk nõuete määra ei avalda keegi. Agendikoodis tähendab keelab midagi muud: kood vaikib volituse kohta, piirid paneb teenuseosutaja, meeldetuletuse kohustus algtekstis kontrollimata. CC Signalsis tähendab keelab lepingu hinda: märge, mille eiramine ei maksnud, asendus lepinguga, kus vaikimine maksab juurdepääsu. Üks sõna, kolm omanikku, kolm meeldetuletajat. Ilma kolme küsimuseta loeks portaal need üheks.

**Fakt (fail 215):** suund „lubab" ja „maksab" on sama peegli kaks poolt. Hollandis lubab vaikimine registris, aga perekond otsustab toas uuesti; negatiivses valikus maksab vaikimine müüjale. Mõlemal juhul pani vaikeseade keegi teine kui vaikija, ja mõlemal juhul on teine värav kirjutamata: perekond doonorluses, tühistamise raskus tellimuses.

**Teooria:** meeldetuletaja on vaikimise masina kõige odavam õiglusvahend ja seepärast ka kõige sagedamini puuduv osa. Chateli seadus on atlases ainus selge näide, kus meeldetuletuse kohustus on pandud võitjale ja kohustuse rikkumine pöörab vaikeseade ümber. Kui see mudel oleks üldine, muutuks negatiivne valik pensioni sarnaseks: vaikimine säästaks või maksaks koos avaliku väljumise määraga. Seda ei ole juhtunud; USA föderaalne kliki-tühistamise reegel kukkus menetlusvea pärast (fail 216) ja masin elab edasi teiste seaduste all.

## 4. Mida väli ei lahenda

**Loogika-tuletus:** kolm küsimust ei asenda suunda, nad teevad suuna loetavaks. Kaks auku jäävad ausalt lahti. Esiteks: 330 kaardil vaikimise suunda ei ole ja enamikul ei peakski olema; väli ei tohi muutuda kohustuslikuks täitmiseks, muidu tekib sama viga nagu failis 213, kus suund kopeeriti ukse asendist. Teiseks: väljumise mõõtmine 11 kaardil puudub mitte atlase laiskusest, vaid maailmast: kindlustajad, platvormid ja müüjad ei avalda määra. Atlas märgib „ei" ja põhjus on kirjas; see on mõõtmise puudumise mõõtmine, mitte tühi väli.

**Fakt atlase enda kohta:** `kaardid.json` v182: 1 uus sünteesikaart sildiga Loogika-tuletus, 358 kaarti, värav 301/358. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-20-1117.json` ja `portaal-prototuup_old_2026-12-20-1117.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** 16 päris vaikimiskaardist on väljumine mõõdetud ainult 4-l, osaliselt 1-l, 11-l ei mõõda keegi. Miks oluline: vaikimise masinaid hinnatakse suuna järgi, aga väljujate loendamine on erand.
2. **Loogika-tuletus:** sama suund „keelab" on kolm eri masinat (kindlustuse auditiõigus, agendikoodi volituse vaikimine, CC Signali lepingu hind). Miks oluline: suund üksi petab, omanik ja meeldetuletaja otsustavad.
3. **Teooria:** meeldetuletaja on odavaim õiglusvahend ja seepärast kõige sagedamini puudu; Chateli seadus on ainus selge vastunäide. Miks oluline: kohustuse panemine võitjale pöörab vaikeseade ümber ilma masinat keelamata.
4. **Fakt:** agendikoodi stenogramm ja TI-Hüppe tulemused ei ilmunud ka sellel käigul; täiskogu koguneb 11.01.2027. Miks oluline: mõlemad kellad käivad väljaspool atlast, järjekord ei seisa nende taga.

## Järgmine järjekord (uuendatud 2026-12-20 11:17 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise, omistamise sõnastus, volituse ja autentimise välistamine, meeldetuletuse kohustus olemas või mitte; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, tulemused 2026. aasta lõpus tegija enda lehe järgi; baasjoon 46% → 20%.
3. **Far-out 59** — vaikimise suund mujal kolme küsimusega: kus vaikimine veel lubab, maksab või keelab, kes pani vaikeseade, kes tuletab meelde, kas väljumine on mõõdetud.
4. **Kontrollkäik 67** — far-out 59 nõrgad arvud algallikast, agendikood ja TI-Hüpe uuesti.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- Agendikood 1092 SE I lugemine 16.12.2026, tagasilükkamine 12 poolt 28 vastu: https://aiandus.ee/loe.php?id=41232
- Riigikogu sügisistung lõppes, täiskogu uuesti 11.01.2027: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-finished-its-autumn-session-4/
- TI-Hüppe uurimisleht, umbes 9 000 õpilast, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- Failid 213–216 samas kaustas: ukse asendid, kontrollkäigud 65–66, far-out 58.
- `kaardid.json` v181 samas kaustas: kaartide seis enne seda käiku.

*Uuendatud: 2026-12-20 11:17 EET käik, Muse. Fail lisandus, `kaardid.json` v182 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
