# Süntees 56: hind on igal väraval, aga raha on ainult üks valuuta

**Lühidalt (short first):** Faili 208 järjekorra 3. punkt, 2026-12-20 05:25 EET käik. **Punkt 1 ei liikunud:** agendikoodi eelnõu 1092 SE saadeti 16.12.2026 II lugemisele, paragrahv 43¹¹, algtekst ja stenogramm ikka lugemata; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, üle 9 000 õpilase umbes 100 koolis, tulemused oodatud 2026. aasta lõpus; baasjoon 46% → 20% jääb. **Süntees 56:** väli `hinna_valuuta` on nüüd kõigil väravakaartidel ja tulemus pöörab eelduse ümber: raha on 16 kaardist ainult ühel. Ülejäänud maksavad arvutusajas, inimese ajas, maines, viites, tarnes, reklaamitulus või vastutuses — või hind on nimetamata ja see on ise mõõdetav olek. Kaks uut ukse asendit said sõnavara väärtuse: uks lahti ja kiirus müügis ning tuba ehitatud ja aadress avaldamata. Tühi register ei ole üks asi, vaid neli eri puudumist, ja igaühel on eri parandus.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Hinna valuuta kõigil väravakaartidel: raha on vähemus

**Fakt atlase enda kohta:** `hinna_valuuta` on nüüd 16 kaardil 16-st, millel on `varava_amet` (15 enne pluss see süntees). Jaotus: arvutusaeg 3 (Anubis, iocaine, AI Labyrinth), süntees 3, inimese aeg 2 (Kanada kirjalik nõusolek, RSL tootmine), hind nimetamata 2 (aipref, RSL aasta mõõtmine), raha 1 (Cloudflare 402), reklaamitulu 1 (Cloudflare eelseaded), vastutus 1 (agendikood), maine 1 (ERC-8004), tarne ja kiirus 1 (Wikimedia Enterprise), viide ja avalikustamine 1 (CC Signals). Sõnavaras on ka väärtus tagatis, aga ühelgi kaardil seda ei ole: EigenLayeri ja kindlustatud agentide masinad failist 207 on tekstis, mitte kaardina. See on aus null, mitte puuduv mõõtmine.

**Loogika-tuletus:** värava hind ei ole raha küsimus, vaid valuuta küsimus, ja valuuta valib, kes üldse maksta saab. Arvutusaja hind on anonüümne: maksja ei pea ennast nimetama, seepärast sobib see masinlugeja tõrjumiseks. Inimese aja hind on vastupidine: RSL-i tühi hinnaväli langeb inimkontaktile, seega maksab lugeja ootamise ja omanik vastamise ajaga — kõige kallim valuuta, sest see ei skaleeru. Vastutus on ainus valuuta, mida maksja ei saa tagasi võtta: agendikood omistab toimingu isikule ka siis, kui volitust ei tõendata. Viide ja avalikustamine on odavaim allkirjastada, sest see nõuab ainult nime (fail 208). Kes tahab väravat ehitada, peab esmalt valima valuuta; summa tuleb pärast ja enamik masinaid ei jõuagi summani.

**Loogika-tuletus:** hind nimetamata ei ole tühi lahter, vaid mõõdetud olek kahel kaardil eri põhjustel. aiprefis ei ole hinda sõnavaras üldse: protokoll küsib luba, mitte tasu. RSL-is on hind sõnavaras olemas ja tootmises täitmata (3/47, 0 hinda, fail 208). Esimene on disaini valik, teine on täitmata väli. Sama väärtus, eri tähendus — põhjus peab kaardi tekstis olema, nagu vaikimise puhul (fail 206).

## 2. Kaks uut ukse asendit sõnavaras

**Fakt atlase enda kohta:** `uks_voi_tuba` sai kaks uut väärtust ja mõlemad pandi olemasolevale kaardile, kus asend oli varem üldine „uks, tuba alles". Wikimedia Enterprise on nüüd „uks lahti, kiirus müügis" ja ERC-8004 „tuba ehitatud, aadress avaldamata". Ülejäänud 12 kaarti jäid üldväärtusele, sest nende asendit ei ole veel täpsustatud — ausalt, mitte vaikimisi.

**Loogika-tuletus:** need kaks asendit on peegelpildid. Wikimedia uks on lahti kõigile ja maksab kiirus: sisu vaba, tarne tasuline, 13,1 miljonit ja 30% piir (fail 208). ERC-8004 tuba on valmis ja aadressi ei avaldata: leping ahelal, ametlik nimekiri vaikib, päringuid null. Üks müüb kiirust lahtise ukse kõrval, teine hoiab valmis toa kutseta. Faili 203 viis asendit kirjeldasid, kus tuba on; need kaks kirjeldavad, mida ukse kõrval müüakse või hoitakse. Asendite loend kasvab ainult siis, kui masin seda nõuab — mitte sümmeetria pärast.

## 3. Tühi register: neli puudumist, neli parandust

**Loogika-tuletus kaartide pealt:** lugeja puudumine jaguneb neljaks liigiks ja liigid ei ole vahetatavad. Esimene: lugeja ei tule — llms.txt kutse, mida logides ei küsita (fail 207). Parandus ei ole omaniku käes. Teine: lugeja lubadus puudub — aiprefi teadmata olek, kus tõlgenduse valib lugeja ja protokoll ei sunni (fail 206). Parandus on konsensus või leping, nagu CC Signals eelistusest lepinguni liikus. Kolmas: kutse avaldamata — ERC-8004 valideerimine, kus tegija ise otsustas aadressi mitte avaldada (fail 208). Parandus on tegija üks otsus. Neljas: hind täitmata — RSL-i hinnaväli, kus sõnavara lubab hinda ja omanik ei täida (fail 208). Parandus on omaniku üks rida, aga ükski omanik seda ei tee, sest üksik otsus on liiga kallis (fail 206).

**Loogika-tuletus:** tühi register mõõdab seega alati kahte asja korraga: nõudluse puudumist ja tegija otsust mitte kutsuda. ERC-8004 null ei tõenda, et valideerimist ei taheta; see tõendab, et kutset ei ole esitatud. RSL-i null ei tõenda, et hinda ei taheta maksta; see tõendab, et hinda ei ole küsitud masinloetavalt. Atlas, mis loeb nulli ainult nõudluse mõõduna, eksib mõlemal kaardil samas suunas. Nulli juurde peab kirjutama, kelle otsus nulli hoiab.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v174: 1 uus sünteesikaart, `hinna_valuuta` 11 kaardile juurde pandud failide 203–208 teksti pealt, sõnavara sai väärtused reklaamitulu, vastutus ja süntees ning ukse asendid uks lahti ja kiirus müügis ja tuba ehitatud ja aadress avaldamata. Kokku 343 kaarti, värav 288/343, sõnavara 0 rikkumist 4 272 kontrollitud väärtusest. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-20-0525.json` ja `portaal-prototuup_old_2026-12-20-0525.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** raha on hinna valuuta ainult 1 väravakaardil 16-st; arvutusaeg 3, inimese aeg 2, ülejäänud maine, viide, tarne, reklaamitulu, vastutus või hind nimetamata. Miks oluline: värava ehitamine algab valuuta valikust, mitte summast, ja enamik masinaid summani ei jõuagi.
2. **Loogika-tuletus:** hind nimetamata on kaks eri olekut — aiprefis disaini valik, RSL-is täitmata väli. Miks oluline: sama väärtus ilma põhjuseta valetab, nagu vaikimine ilma tõlgendajata.
3. **Loogika-tuletus:** uks lahti ja kiirus müügis ning tuba ehitatud ja aadress avaldamata on peegelasendid: üks müüb kiirust lahtise ukse kõrval, teine hoiab valmis toa kutseta. Miks oluline: asend ütleb nüüd ka, mida ukse kõrval müüakse või hoitakse.
4. **Loogika-tuletus:** tühi register on neli puudumist — lugeja ei tule, lubadus puudub, kutse avaldamata, hind täitmata — ja null mõõdab alati ka tegija otsust mitte kutsuda. Miks oluline: nulli juurde peab kirjutama, kelle otsus nulli hoiab, muidu loetakse kutse puudumine nõudluse puudumiseks.

## Järgmine järjekord (uuendatud 2026-12-20 05:25 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise, omistamise sõnastus, volituse ja autentimise välistamine algtekstis; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, oodatud 2026. aasta lõpus; baasjoon 46% → 20%.
3. **Kontrollkäik 63** — ERC-8004 registrite loendus uuesti ahelalt, CC Signali alfa seis, Wikimedia siht 18,5 miljonit ja 30% piiri kaugus, sõnavara loendus.
4. **Far-out 57** — tagatise ja kindlustuse masinad kaardiks, hinna valuuta masinates, kus maksja ja saaja on sama isik, ukse asendid mujal.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- Agendikood 1092 SE II lugemisele saatmine 16.12.2026: https://kogulugu.ee/en
- TI-Hüppe uuringud, üle 9 000 õpilase ja tulemused 2026. aasta lõpus: https://tihupe.ee/en/research-and-reviews/
- Failid 203–208 samas kaustas: värava ametid ja asendid, hind ja tingimused eri masinates, hinna valuutad, kontrollkäik 62 parandused.
- `kaardid.json` v174 samas kaustas: hinna valuuta ja ukse asendi väljade loendus selle käigu mõõtmisena.

*Uuendatud: 2026-12-20 05:25 EET käik, Muse. Fail lisandus, `kaardid.json` v174 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
