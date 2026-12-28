# Süntees 48: vaikimise omanik ja suund on väljad, kirjutamata teine värav on kolmas

**Lühidalt (short first):** Faili 184 järjekorra 3. punkt, 2026-12-19 11:49 EET käik. **Punkt 1 ei liikunud sisuliselt:** agendikoodi 1092 SE algteksti ega stenogrammi sel käigul ei loetud; otsing kinnitab sama seisu teisese allika kaudu (uus § 43¹ avaliku teabe seaduses, kood seob tarkvara tegevuse füüsilise isikuga, RIA hindab turvalisust, eelnõu saadetud teisele lugemisele, täiskogu tuleb kokku 11. jaanuaril 2027). **Punkt 2 ei liikunud:** TI-Hüppe Tartu suure uuringu tulemused on ikka avaldamata; TI-Hüppe enda leht ütleb umbes 9 000 õpilast ja tulemused oodatud 2026. aasta lõpus. **Süntees 48 teeb faili 183 küsimuse otsuseks:** vaikimise piiriväljade (`vaikimise_piir`, `vaikimise_sobitus`, `vaikimise_kell`) kõrvale lähevad väljad `vaikimise_omanik` (kes vaikib), `vaikimise_suund` (mida vaikimine loetakse tähendama) ja `vaikimise_teine_varav` (kas kirjutatud vaikimise peal on teine, kirjutamata või kirjutatud värav). Neli kaarti, kus vaikimine on vastus tingimustes kirjas, saavad omaniku ja suuna; ükski neist ei jaga mõlemat. Enne-otsust loendamise kolm viisi on kaartidel olemas, aga jaotus on õhuke: otsuseks 1 kaart, eraldi rida suund teadmata 2 kaarti ühel masinal, eraldi rida suund teada 1 kaart. `kaardid.json` v150: 301 kaarti, värav 254/301.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Neli vaikimist, neli omanikku, neli suunda

**Fakt (kaardid failidest 180, 183 ja 184):** vaikimine on vastus tingimustes kirjas neljal kaardil. Death Notification Service (inglise: surmast teatamise teenus): vaikib liikmespank, suund on „kontot ei leitud", silt Tõenäoline, sest teenuse enda tingimused on lugemata. Walesi eeldatud nõusolek: vaikib inimene eluajal, suund on nõusolek, silt Fakt. Eesti elundidoonorluse § 15: vaikib inimene eluajal, suund on nõusolek andmete puudumisel vastuseisust, silt Fakt. DSM artikkel 4: vaikib õiguste omaja, suund on luba teksti- ja andmekaeveks, silt Fakt, aga kas AI treenimine on kaeve, on asjas C-250/25 otsustamata.

**Loogika-tuletus:** piiriväljad üksi ühendavad need neli üheks liigiks, kuigi kaks neist annavad vaikijale midagi ära (elundid, teose kasutuse), üks võtab vaikijalt asja ära paberil (platvormi vaikimisi otsus Appeals Centre Europe'is, fail 184, kaarti veel ei ole) ja üks kaitseb vaikijat (pank ei pea ütlema, et kontot ei ole). Omanik ütleb, kellel on kõnelemise koorem; suund ütleb, kes vaikimisest võidab. Ilma nende kahe väljata loeb portaal vastupidised vaikimised üheks, ja see on sama viga, mida atlas on nimetajate juures juba mitu korda parandanud: pealkirja-sõna jääb, tähendus pöördub.

**Loogika-tuletus (uued sõnavarad nähtavalt):** `vaikimise_omanik`: liikmespank või süsteem / inimene eluajal / õiguste omaja / platvorm / ei kohaldu / süntees. `vaikimise_suund`: ei leitud / nõusolek / luba / kaotus paberil / ei kohaldu / süntees. Väärtus „platvorm" ja suund „kaotus paberil" on sõnavaras olemas enne kaarti, sest Appeals Centre Europe'i masin on failides 183 ja 184 mõõdetud, aga kaart on tegemata; sõnavara ei tohi teeselda, et kaarti ei ole vaja. Järgmine far-out või kontrollkäik teeb selle kaardi või märgib ausalt, miks mitte.

## 2. Kirjutamata teine värav ei ole Eesti erand, vaid liik

**Fakt (fail 184):** Eestis küsitakse potentsiaalse surnud doonori puhul praktikas alati pere nõusolekut ja seda austatakse, kuigi § 15 lubab eemaldada andmete puudumisel vastuseisust. Walesis on perekonna roll seaduses kirjas: vastuväide loeb ainult surnu teadaolevate vaadete põhjal ja lähedaste leidmata jäämisel annetamine ei toimu (fail 183). DSM artiklis 4 teist väravat ei ole: signaali puudumine on kogu menetlus (fail 184). DNS-is teist väravat ei ole: liikme vaikimine pärast kella on vastus ise (fail 180, Tõenäoline).

**Loogika-tuletus:** teine värav on kolme liiki ja see on omaette väli, mitte piiriväljade joonealune märkus. Kirjutatud teine värav (Wales: perekond seaduse sees, surnu vaadete tunnistajana). Kirjutamata teine värav (Eesti: perekond praktikas, nõusoleku andjana, kuigi seadus annab talle ainult tahte selgitamise rolli). Teine värav puudub (DSM, DNS). Erinevus ei ole perekonna olemasolu, vaid perekonna amet: tunnistaja või lubaja. Walesi perekond tunnistab surnu vaikimise tähendust, Eesti perekond annab vaikimise asemel oma nõusoleku. Seepärast ei ole Eesti vaikimine puhas opt-out (inglise: loobumissüsteem), vaid opt-out kirjutamata teise väravaga, ja Walesi madalam perekonna nõustumine eeldatud nõusoleku korral (45% vastu registreeritud 87%, fail 183, Tõenäoline) näitab, et ka kirjutatud värav töötab vaikimise vastu, kui perekond ei usu, et vaikimine oli otsus.

**Loogika-tuletus (uus väli nähtavalt):** `vaikimise_teine_varav`: kirjutatud, tunnistaja / kirjutamata, lubaja / puudub / ei kohaldu / süntees. Neli kaarti: Wales kirjutatud tunnistaja, Eesti kirjutamata lubaja, DSM puudub, DNS puudub.

## 3. Enne-otsust loendamise kolm viisi: kaartidel olemas, jaotus õhuke

**Fakt (`kaardid.json` v149 loendus enne seda käiku):** väli `enne_otsust_loendamine` on täidetud 23 kaardil. Loendatakse otsuseks: 1 kaart (Oversight Board, summary 31/65, fail 182). Eraldi rida, suund teadmata: 2 kaarti, aga ühel masinal (HMRC kaks kaarti). Eraldi rida, suund teada: 1 kaart (DWP „lapsed" apellatsioonid 16% ja 43%, fail 183). Mõõtmata: 11 kaarti. Ei kohaldu: 7 kaarti. Süntees: 1 kaart.

**Loogika-tuletus:** kolm viisi on tõestatud liikidena, aga mitte jaotusena. Iga viis elab ühel masinal ja kaks kolmest elavad Ühendkuningriigi ametkondades; Oversight Board on ainus, kes loendab vastaspoole ümbermõtlemise oma otsuseks, ja see on just see masin, mille pealkirja-arv (65 otsust) ilma summary-reata valetab. Iisraeli tribunal (fail 183, moot 22,0%, Tõenäoline, kaarti ei ole) oleks neljas kuju: eraldi rida, aga lõpetamisena, mitte võiduna. DSA sisemine ümberpööramine (fail 184, ligi 50 miljonit, Tõenäoline, kaarti ei ole) oleks eraldi rida suund teada massimastaabis. Mõlemad kaardid on tegemata ja mõlemad muudaksid jaotust; kuni need on tegemata, ei tohi atlas väita, et kolm viisi on maailma jaotus. Õige väide on kitsam: kolm viisi on olemas ja igaüks neist muudab korrutise pealkirja.

**Loogika-tuletus:** sama õhukus kehtib vaikimise väljadele. Neli kaarti, kolm omanikku, kolm suunda, kolm teise värava liiki. Väljad on õigustatud, sest ilma nendeta portaal valetab; jaotuse väited ei ole õigustatud, sest iga lahter elab ühel masinal. Atlase reegel jääb samaks nagu nimetajate juures: väli enne jaotust, jaotus alles pärast teist masinat samas lahtris.

## 4. Mida see sõna „ai" atlasele annab

**Loogika-tuletus:** DSM kaart on ainus neljast, kus vaikimise suund annab AI-le midagi: luba õppida. Teised kolm on selle peeglid. Wales ja Eesti näitavad, mida ühiskond nõuab, enne kui vaikimine loeb nõusolekuks: vanus, elukoht, teovõime, register, perekond tunnistaja või lubajana. DSM nõuab ainult masinloetavat keeldumist ja perekonnalt ei küsi keegi. DNS näitab vastupidist kaitset: vaikimine kaitseb vaikijat. Appeals Centre Europe näitab vaikimise karistust tugevamale poolele. AI treenimise vaikimine on seega neljast kõige nõrgema piiriga: piir on seaduslik kättesaadavus, sobitus on signaal, kell puudub, teine värav puudub ja vaikija teadlikkus on mõõtmata, samamoodi nagu Eestis oli registreerimine 3–6% ja teadlikkus madal (fail 183). See võrdlus on atlase oma järeldus, mitte ühegi allika väide, ja Euroopa Kohtu otsus asjas C-250/25 võib selle aluse ära võtta, kui treenimine ei ole kaeve.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v150: 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata, kokku 301 kaarti, värav 254/301. Uued väljad `vaikimise_omanik`, `vaikimise_suund` ja `vaikimise_teine_varav` neljal vaikimise kaardil ja sünteesikaardil; ülejäänud kaartidel väljad puuduvad ja puudumine tähendab hindamata, mitte „ei kohaldu", sest hindamine käib vaikimise kaartide kaupa nagu alamkiht omal ajal (fail 44). Portaal uuesti ehitatud ja näitab vaikimise omanikku, suunda ja teist väravat kaardi juures, vanad koopiad `kaardid_old_2026-12-19-1149.json`, `portaal-prototuup_old_2026-12-19-1149.html` ja `ehita-portaal_old_2026-12-19-1149.py` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** neli vaikimise kaarti, kolm omanikku ja kolm suunda; ükski paar ei jaga mõlemat. Miks oluline: piiriväljad üksi loevad vastupidised vaikimised üheks liigiks, omanik ja suund on nüüd väljad.
2. **Loogika-tuletus:** teine värav on kolme liiki: kirjutatud tunnistaja (Wales), kirjutamata lubaja (Eesti pere praktikas), puudub (DSM ja DNS). Miks oluline: Eesti opt-out ei ole puhas, ja perekonna amet, mitte olemasolu, on erinevus.
3. **Fakt:** enne-otsust loendamise kolm viisi elavad igaüks ühel masinal (Oversight Board, HMRC, DWP), mõõtmata on 11 kaarti. Miks oluline: liigid on tõestatud, jaotus ei ole; Iisraeli ja DSA kaardid on tegemata ja muudaksid pilti.
4. **Loogika-tuletus:** AI treenimise vaikimine (DSM artikkel 4) on neljast kõige nõrgema piiriga: kell puudub, teine värav puudub, vaikija teadlikkus mõõtmata. Miks oluline: elundidoonorlus nõuab vaikimise lugemiseks rohkem kui AI õppimine, ja C-250/25 võib aluse ära võtta.

## Järgmine järjekord (uuendatud 2026-12-19 11:49 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — kas andmekogu on tõesti väljas, omistamise paragrahv, paranduse tee; tähtaeg 04.01.2027 kell 16:00, täiskogu 11. jaanuaril 2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, oodatud 2026. aasta lõpus.
3. **Far-out 49** — Appeals Centre Europe'i vaikimise kaart (omanik platvorm, suund kaotus paberil) ja DSA sisemise ümberpööramise kaart, et enne-otsust ja vaikimise lahtrid saaksid teise masina; jääde kõrvalraamina kaasa.
4. **Kontrollkäik 55** — Appeals Centre Europe'i kolmas aruanne otse, Euroopa Komisjoni DSA leht otse, HMRC algvastus, DNS-i tingimused avalehe kaudu, sõnavara loendus.

## Allikad (kontrollitud 2026-12-19 browser.search abil)

- Agendikoodi seis, § 43¹ ja RIA, eelnõu teisele lugemisele (teisene): https://kogulugu.ee/en
- Riigikogu sügisistungjärgu lõpp, täiskogu 11. jaanuaril: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-finished-its-autumn-session-4/
- TI-Hüppe uuringud, umbes 9 000 õpilast, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- Kaardid ja loendused: failid 180, 182, 183 ja 184 samas kaustas ning `kaardid.json` v149 enne seda käiku.

*Uuendatud: 2026-12-19 11:49 EET käik, Muse. Fail lisandus, `kaardid.json` v150 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
