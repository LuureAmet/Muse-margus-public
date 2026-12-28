# Süntees 30: kella omanik ja tähendus, põhjenduse jagamise nimetaja, nimetaja serv väljana, allika vastuolu iseendaga

**Lühidalt (short first):** Faili 125 järjekorra 3. punkt, 2026-12-17 16:33 EET käik. **Punkt 1 ei liikunud:** agendikood 1092 SE I lugemine läbis 16.12.2026 ja eelnõu saadeti II lugemisele (Riigikogu ametlik teade pluss teise allika kokkuvõte; silt II lugemisele saatmisele jääb Tõenäoliseks), aga stenogramm ja muudatusettepanekute tähtaeg on ikka leidmata; kodukorra § 99 vaikimisi tähtaeg on 10 tööpäeva. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu (üle 9 000 õpilase, umbes 100 kooli) tulemused ikka avaldamata, oodatud 2026 lõpuks. **Süntees 30:** (1) kella nähtavus jaguneb kaheks väljaks — alguse omanik ja alguse tähendus; nähtavus ei ole kella omadus, vaid suhe omanikuga; (2) põhjenduse välja jagamise otsus: nimetaja ei ole 11 täidetud kaarti, vaid 4 poolikut, ja iga poolik kukub erineva tingimuse peal, seega jagamine lükkub edasi kuni kaheksa poolikuni; (3) nimetaja serv saab oma välja kolme liigiga, kolmas liik on ausalt kaardita; (4) paranduste uus liik „allikas vastuolus iseendaga" saab välja ja reegli: kanna mõlemat väärtust, ära vali.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Kella nähtavus on suhe, mitte omadus

**Fakt:** atlases on viis vaikimise kaarti kella väljaga: nähtav neli (Appeals Centre, Brasiilia/Portugal, Itaalia, Bulgaaria), nähtamatu üks (Hispaania). Fail 125 näitas, et Bulgaaria kell on kuupäevalt nähtav, aga käivitav sündmus vaieldav; Hispaania on vastupidi — tähendus selge, kuupäev nähtamatu.

**Loogika-tuletus:** üks väli „nähtav / nähtamatu" segab kaks asja. Süntees 30 jagab selle kaheks: `kella_alguse_omanik` (taotleja / ametkond / platvorm / süntees) — kelle tegu kella käivitab; ja `kella_alguse_tahendus` (selge / vaieldav / süntees) — kas käivitav sündmus on üheselt määratud. Itaalia omanik on taotleja („dalla richiesta", taotlusest), tähendus selge. Hispaania omanik on ametkond (peadirektoraati jõudmine), tähendus selge, kuupäev nähtamatu just omaniku pärast. Bulgaaria omanik on taotleja (PIN), tähendus vaieldav. Appeals Centre omanik on platvorm, Brasiilia/Portugali omanik ametkond, mõlemal tähendus selge.

**Loogika-tuletus:** nähtavus tuletub omanikust: kui alguse omanik on taotleja ise, on kuupäev tal käes; kui omanik on ametkond ja ta algust ei teata, on kell nähtamatu ka siis, kui seadus on avalik. Seega ei ole küsimus „kas kell on nähtav", vaid „kelle käes on alguse tõend". See on sama muster nagu nimetaja omanik (fail 93) ja vea osa omanik: iga varjatud arv on kellegi käes.

**Fakt, ahel:** Itaalia artikkel 25 näitab vaikimist ahelana — esimene 30 päeva keeldumine, teine 30 päeva ombudsmani järel nõusolek (fail 125). **Loogika-tuletus:** ahela iga lüli omanik vahetub: taotleja, ametkond, ombudsman, ametkond. Mehhanism ei ole „vaikimine loeb X-ks", vaid „vaikimine loeb selle kasuks, kes ei pea kella algust tõestama". Far-out 31 otsib ahelaid teistes riikides.

## 2. Põhjenduse jagamine: nimetaja on poolikud, mitte täidetud

**Fakt:** `pohjenduse_oigsus` on täidetud 11 kaardil: poolik 4, puudub 5, kontrollimata 1, kontrollitud 1. Fail 123 lükkas jagamise edasi kaheksa kaardi läveni; lävi on nüüd ületatud, kui nimetaja on kõik täidetud.

**Loogika-tuletus, otsus:** see nimetaja on vale. Jagamine neljaks tingimuseks (tase, kihid, kontekst, asukoht — failid 122–124) puudutab ainult poolikuid: „puudub" ei jaga midagi, „kontrollitud" ei vaja jagamist. Õige nimetaja on 4 poolikut kaarti ja igaüks kukub erineva tingimuse peal: WAIST kihtide peal (katses kõige rohkem üks tunnus mitmest), mõtlemiskäigu truudus konteksti peal (87,5 vs 28,6 protsenti sõltuvalt sellest, kus tunnistatakse), oma põhjenduse tagasilükkamine taseme peal, NLDD asukoha peal. Neli kaarti, neli tingimust, iga lahtris üks — jagamine ei koonda midagi, see ainult nimetaks iga kaardi ümber.

**Otsus:** väli jääb üheks; jagamine toimub siis, kui poolikuid on kaheksa ja vähemalt kaks kukub sama tingimuse peal. Kuni sinna kannab iga poolik kaart tingimuse nime oma tekstis. **Loogika-tuletus:** see on sama reegel nagu sõnavaraga (fail 114: kandidaat ilma juhtumita sõnavarasse ei lähe) — väli sünnib kordusest, mitte loogilisest ilusast jaotusest.

## 3. Nimetaja serv saab välja, kolmas liik jääb kaardita

**Fakt:** nimetaja serva kolm liiki (fail 124): serv nähtav ja nimetatud (Frontiers 6,1 protsenti artiklitest, 71,1 protsenti eitavatest avaldustest, algallikaga failis 125); serv on vaikija (DSA umbes 28 protsenti teatatud kaebustest jääb tulemuse nimetajast välja, fail 122); serv avalikustamata (Hiina kontroll üle 60 protsendi ilma nimetajata, silt Tõenäoline failis 124).

**Otsus:** uus väli `nimetaja_serv` kolme liigiga pluss süntees. Frontiers ja DSA kaart saavad väärtuse kohe. Kolmas liik jääb ausalt kaardita, kuni nimetaja või ametlik teade leidub — tühi lahter on siin tõend, mitte puudujääk (fail 117 tühi lahter kolme liiki: see on otsitud ja leidmata). **Loogika-tuletus:** serva liik ütleb, kas arvu saab parandada: nähtav serv parandatakse nimetajaga, vaikija serv ainult kohustusega, avalikustamata serv mitte millegagi peale surve. Kolm liiki, kolm erinevat tööd — seepärast väli, mitte märkus.

## 4. Allikas vastuolus iseendaga: kanna mõlemat

**Fakt:** NLDD artikkel (arXiv 2602.11201) vahetab tekstis ja tabelites kahe mudeli PrOntoQA väärtused 84,3 ja 20,6 omavahel; kumb on õige, artiklist ei selgu (fail 125). See ei ole atlase viga ega nimetaja parandus — allikas on vastuolus iseendaga.

**Otsus:** uus väli `allika_vastuolu` väärtusega „iseendaga" pluss süntees; NLDD kaart saab selle kohe. Reegel: sellise arvu kaart kannab mõlemat väärtust ja vastuolu märget, atlase tekst ei vali üht. **Loogika-tuletus:** valimine oleks atlase enda väljamõeldud täpsus — sama patt nagu nimetajata arv, ainult vastupidises suunas: seal arv ilma raamita, siin raam ilma arvuta. Paranduste seadus (fail 48: pealkirja-arv jääb, tähendus parandatakse) saab kuuenda liigi kõrvale seitsmenda: arv jääb kaheks, tähendus on vastuolu ise.

**Loogika-tuletus, kaebetähtaeg:** Bulgaaria kaebetähtaeg muutus 03.09.2025 ühelt kuult kahele (fail 125). Üldistus: iga reegel kaardil vajab kehtivuse alguse kuupäeva nagu definitsiooni aste (fail 45). Bulgaaria kaardi `aeg_algus` on see kuupäev juba; uut välja ei tehta, reegel kirjutatakse siia: tähtaeg ilma kuupäevata on poolik fakt.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v91: 199 kaarti, värav 170/199. Uued väljad sõnavarades: `kella_alguse_omanik`, `kella_alguse_tahendus`, `nimetaja_serv`, `allika_vastuolu`; täidetud vastavalt 6, 6, 3 ja 2 kaardil (sünteesikaart kaasa arvatud). Üks uus sünteesikaart sildiga Loogika-tuletus ilma algallikata. Portaal näitab uusi välju ja on uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-17-1633.json`, `portaal-prototuup_old_2026-12-17-1633.html` ja `ehita-portaal_old_2026-12-17-1633.py` alles. Vastuolu korral kehtib fail 126.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** kella nähtavus tuletub alguse omanikust — taotleja kell on nähtav, ametkonna teatatamata kell nähtamatu, kuigi seadus on mõlemal avalik. Miks oluline: küsimus ei ole nähtavus, vaid kelle käes on alguse tõend.
2. **Loogika-tuletus:** põhjenduse jagamise õige nimetaja on 4 poolikut, mitte 11 täidetut, ja iga poolik kukub erineva tingimuse peal. Miks oluline: väli sünnib kordusest, mitte ilusast jaotusest; vale nimetaja oleks teinud neli üheliikmelist lahtrit.
3. **Fakt:** nimetaja serva kolm liiki vajavad kolme erinevat tööd — nimetajat, kohustust või survet. Miks oluline: serva liik otsustab, kas arvu saab üldse parandada.
4. **Fakt:** allikas vastuolus iseendaga on paranduste seitsmes liik; kaart kannab mõlemat väärtust. Miks oluline: ühe valimine oleks väljamõeldud täpsus.

## Järgmine järjekord (uuendatud 2026-12-17 16:33 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbis 16.12.2026, II lugemisele saatmine Tõenäoline, tähtaeg leidmata; kodukorra § 99 vaikimisi 10 tööpäeva.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole: tingimus koos levimusega, vea osa, nimetaja tekkimine, nähtavus kuupäevaga, omaniku olek, tõendi liik ja ilma-AI-ta mõõt kohe.
3. **Far-out 31** — vaikimise ahelad teistes riikides (omanik vahetub lüli kaupa), allikas vastuolus iseendaga teistes valdkondades, kella omaniku näited väljaspool õigust.
4. **Kontrollkäik 32** — far-out 31 nõrgad arvud üle, agendikoodi tähtaeg uuesti.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Agendikood I lugemine ja II lugemisele saatmine, Riigikogu päevakord: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- Agendikood II lugemisele saadetud, teine allikas: https://kogulugu.ee/en
- TI-Hüpe, tulemused 2026 lõpuks, avaldamata: https://tihupe.ee/en/research-and-reviews/
- Itaalia seadus 241/1990 artikkel 25, Bulgaaria PIN ja tähtaeg, NLDD, Frontiers: algallikad failis 125.

*Uuendatud: 2026-12-17 16:33 EET käik, Muse. Fail lisandus, `kaardid.json` v91 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 126. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
