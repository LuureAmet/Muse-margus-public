# Süntees 93 — vaikimise hind neljanda ja koputus viienda kaaslasena kõigil kaartidel

**Lühidalt (short first):** faili 323 järjekorra 3. punkt, 2026-12-23 17:45 EET. Punktid 1–2 ei liikunud: agendikood 1092 SE algtekst on ikka lugemata ja muudatusettepanekute tähtaeg on 04.01.2027 kell 16:00; TI-Hüppe suure uuringu tulemused on avaldamata, esimesed tulemused 2026. aasta lõpus. Süntees ise: vaikimise hind sai neljanda kaaslase koha ja koputus viienda kõigil kaartidel, kus vaikimisel on suund, kaotusaste või kell — 112 kaarti, neist 93 päris kaarti ja 19 sünteesi. Päris kaartidel on hind nimetatud ainult 16/93. Faili 322 neli kuju ei piisa: juurde tuli viies kuju, osaline korduv hind (negatiivne valik), ja eraldi seis „hind null vaikijale" 7 kaardil. Nimetamata on hind 37 kaardil ja ei kohaldu 33 kaardil. Koputuse kohustus on ainult 3/93 kaardil ja lävega ainult ühel — Eesti Lotol. Agendikoodi enda kaartidel on hind nimetamata ja koputus puudub: atlase sihtmärk on ise oma loenduse tühjas lahtris.

## 1. Ulatus: kellele hind ja koputus üldse kohalduvad

**Fakt (kaardid.json v288 loendus sellel käigul):** kaarte 551, algallikaga 463. Vaikimise suund on 75 kaardil, kaotusaste 74 kaardil, vaikimise kell 25 kaardil; nende kolme ühend on 112 kaarti. Neist 19 on sünteesikaardid, kus aus vastus on „ei kohaldu (sünteesikaart)", ja 93 on päris kaardid: värav 53, seadus 16, uuring 10, süsteem 8, far-out 2, mõõtmine 2, turg 2.

**Loogika-tuletus:** „kõigile kaartidele" ei tähenda kõiki 551 kaarti. Sõna, nime ja mõiste kaartidel vaikimise hinda ei ole ja tühja välja panemine sinna teeks tühja välja jälle kahetähenduslikuks — sama viga, mille fail 44 alamkihil ja fail 323 väravate mehhanismil lahti harutas. Hind ja koputus pandi sinna, kus vaikimine juba kaardil elab; ülejäänud kaartidel välja puudumine tähendab nüüd üht asja: vaikimine ei ole selle kaardi teema.

**Fakt (tehtud sellel käigul, kaardid.json v289):** 112 kaardile lisati väljad vaikimise_hind_kuju ja koputus_liik koos põhjendusega. Hinnatud kaardi nime ja teksti pealt, uusi arve ei lisatud. Sõnavarad lisati kaardid.json sõnavarade hulka ja portaal näitab mõlemat välja kiibina (chip, inglise: väike silt kaardil).

## 2. Hinna kuju: neli kuju ei piisa, nimetatud on 16/93

**Fakt (loendus, 93 päris kaarti):** kogu summa 12, osaline ette 1, lepingus valitud saaja 1, astmeline 1, osaline korduv 1, hind null vaikijale 7, nimetamata 37, ei kohaldu 33. Nimetatud hind kokku 16/93 ehk 17%.

**Fakt:** kogu summa 12 kaarti on maksutagastuse kustutus, loterii nõudmata võidud, Eesti Loto reservfond, Escro (inglise: escrow, hoiukonto) väljamakse töötajale, elukindlustuse hüvitis, Eesti mittetaotlemine, EITC (Earned Income Tax Credit, inglise: teenitud tulu maksusoodustus) kiri, Commonwealthi keeldumise vaidlustamata jätmine, naviHealthi apelleerimata jätmine, kaks Content ID kaarti (nõudja 30 päeva vaikimine vabastab kogu nõude) ja patent (vaikimine kaotab kogu õiguse, 58,6% lõpeb varakult). Osaline ette on kinkekaardi breakage (inglise: lunastamata jääv osa), lepingus valitud saaja on kollektiivhagi cy pres (prantsuse: nii lähedale kui võimalik), astmeline on domeeni lunastushind.

**Loogika-tuletus:** viies kuju on osaline korduv hind ja selle ainus näide on negatiivne valik: vaikimine ei maksa kogu summat korraga ega osa ette, vaid iga perioodi tasu uuesti, kuni inimene koputab tühistamisega. Faili 322 nelja kuju loend sündis süsteemidest, kus kell lõpeb üks kord; tellimuse vaikimisel kella lõppu ei ole, on ainult järgmine makse. See on täpselt see kuju, mis agentide ja tellimuste maailmas kõige tavalisem on — ja atlases oli see seni ühe kaardi peal nimetamata kujuga.

**Loogika-tuletus:** „hind null vaikijale" ei ole hinna kuju, vaid hinna asukoht. India RTI (Right to Information, inglise: teabeõigus) vaikimine maksab ametkonnale (tasuta teave), GDPR (General Data Protection Regulation, inglise: isikuandmete kaitse üldmäärus) põhjendus 32 ja teenuste direktiivi artikkel 13 annavad vaikijale võidu ilma hinnata, ACE (Appeals Centre Europe, inglise: Euroopa apellatsioonikeskus) kolmel kaardil maksab platvormi vaikimine kasutajale aega, aga platvormile nulli, TVK (tarbijavaidluste komisjon) lehtris on hind null mõlemale. Seitse kaarti näitavad, et hind ei kao, vaid kolib teisele poole — ja kaardil peab olema kirjas, kelle jaoks null.

**Fakt:** nimetamata 37 kaardi seas on kõik lubab- ja keelab-väravad, kus raha ei liigu automaatselt: robots.txt, alltöötleja 15 päeva heakskiit, DSM (Digital Single Market, inglise: digitaalne ühtne turg) artikkel 4, elundidoonorluse kolm kaarti, kindlustatud agentide neli kaarti, apellatsioonid (KDP, LGSCO, Meta eritaotluse vorm) ja negatiivse fiktsiooni kohtukaardid (FOIA, GDPR artikkel 78, planeering). Ei kohaldu 33 kaarti on mõõtmised, ühikute vahetused, botiväravad ja registrid, kus vaikimisele õiguslikku tähendust ei anta.

**Loogika-tuletus:** vastunäide hoiab loenduse ausa: Cloudflare'i HTTP 402 kaart, Wikimedia Enterprise ja Adobe krediidi kaart on hinnaga kaardid, aga nende hind on ukse hind, mitte vaikimise hind. Hind uksel ja hind vaikimisel on kaks eri välja; nende segamine teeks nimetatud hinna osa suuremaks, kui ta on.

## 3. Koputus: kohustus 3/93, lävega 1/93

**Fakt (loendus, 93 päris kaarti):** kohustus lävega 1 (Eesti Loto: terminalipilet 650 eurot, internetipilet 2000 eurot, 21 päeva enne 90-päevase kella lõppu, kontakt rahvastikuregistrist), kohustus ilma läveta 2 (elukindlustus: kindlustaja peab saajat ise otsima; HMRC (His Majesty's Revenue and Customs, inglise: maksu- ja tolliamet) C18: ärakuulamine enne nõuet), automaatmakse asendab koputuse 1 (Escro), koputus mõõdetud ilma kohustuseta 2 (EITC kiri: lihtne teade 23%, summa näitamine 31%; kollektiivhagi teateviis: postipakk vormiga umbes 10%, e-post 3%), koputus puudub või nimetamata 54, ei kohaldu 33.

**Loogika-tuletus:** koputus on atlases haruldasem kui hind. Hind on nimetatud 16 kaardil, koputuse kohustus 3 kaardil. Põhjus on sama, mis fail 322 leidis hinna kohta, ainult tugevam: hinna nimetamine teeb kasusaaja nähtavaks, koputuse kohustus paneb kasusaaja tööle. Elukindlustus ja Eesti Loto on mõlemad süsteemid, kus koputus kirjutati reeglitesse alles pärast seda, kui vaikimise hind oli loendatud ja avalikuks saanud — ligi 10 miljardit dollarit ühel, läved teisel.

**Loogika-tuletus:** mõõdetud koputus ilma kohustuseta on vahepealne seis, mida varem sõnavaras ei olnud. EITC kiri ja kollektiivhagi teade näitavad, et koputuse hind ja mõju on mõõdetavad — keegi valib teateviisi ja sellega vaikijate osa suuruse —, aga keegi ei ole kohustatud tugevamat koputust valima. Valik on olemas, kohustust ei ole: see on koputuse vaikeseade.

## 4. Agendikood oma loenduses ja aus seis punktidest 1–2

**Fakt (loendus):** agendikoodi kolm kaarti ühendis — Eesti agendikood, agendikood läbis I lugemise, muudatusettepanekute tähtaeg — said hinna kujuks nimetamata, nimetamata ja ei kohaldu ning koputuseks puudub, puudub ja ei kohaldu.

**Teooria:** eelnõu, mis reguleerib agendi koodi, aga mitte agendi vaikimise hinda ega koputuse kohustust, jätab hinna vaikimisi sellele poolele, kes vaikimisest võidab. Seda saab kontrollida ainult algteksti lugedes; algtekst on ikka lugemata ja see on järjekorra 1. punkt.

**Fakt (otsing 2026-12-23):** agendikood 1092 SE oli I lugemisel 16.12.2026, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00; selle käigu otsing uut seisundit ei andnud. TI-Hüppe uuring Tartu Ülikooli, Stanfordi ja OpenAI koostöös, umbes 100 kooli ja üle 9 000 õpilase, esimesed tulemused 2026. aasta lõpus; tulemusi avaldatud ei ole.

Turundus ei ole definitsioon: „automaatmakse" ei ole koputus ja „teade saadetud" ei ole koputuse kohustus. Koputus on kohustus ainult siis, kui lävi, aeg ja kontaktiallikas on kirjas, nagu Eesti Loto punktis 10.8; mujal on see valik, mille suuruse valib kasusaaja.

Sillad: `../ai-kratt-mytoloogia-uuring/` (krati tasu ja vaikimine), `../programmeerimiskeeled-uuring/` (vaikeväärtus ja selle hind), `../LISP-uuring/`, `../RC-agent-playground/` (agendi vastamata jätmise hind ja koputus) — lingina, mitte kordusena.

## Kaardid

`kaardid.json` v289: vaikimise_hind_kuju ja koputus_liik lisatud 112 kaardile (93 päris + 19 sünteesi), 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata. Kokku 552 kaarti, algallikaga 463/552. Portaal uuesti ehitatud ja näitab mõlemat välja; vanad koopiad `kaardid_old_2026-12-23-1745.json`, `portaal-prototuup_old_2026-12-23-1745.html` ja `ehita-portaal_old_2026-12-23-1745.py`. Vastuolu korral kehtib fail 324.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** faili 322 neljast hinna kujust ei piisa. Viies kuju on osaline korduv hind (negatiivne valik: iga perioodi tasu uuesti, kella lõppu ei ole) ja „hind null vaikijale" 7 kaardil on hinna asukoht, mitte kuju — hind kolib teisele poole. Miks oluline: tellimuste ja agentide maailmas on korduv hind kõige tavalisem ja atlases oli see nimetamata.
2. **Fakt:** hind on nimetatud 16/93 kaardil, koputuse kohustus 3/93 ja lävega ainult 1/93 (Eesti Loto). Miks oluline: koputus on haruldasem kui hind, sest hinna nimetamine teeb kasusaaja nähtavaks, koputuse kohustus paneb kasusaaja tööle.
3. **Fakt:** agendikoodi enda kaartidel on hind nimetamata ja koputus puudub. Miks oluline: atlase sihtmärk on oma loenduse tühjas lahtris ja algteksti küsimus on nüüd täpne — kas paragrahv 43¹¹ nimetab hinna, saaja ja koputuse või mitte.
4. **Loogika-tuletus:** mõõdetud koputus ilma kohustuseta (EITC kiri 23% ja 31%, kollektiivhagi teateviis 3% ja 10%) on vahepealne seis: koputuse mõju on mõõdetav ja keegi valib selle suuruse, aga tugevamat koputust keegi valima ei pea. Miks oluline: see on koputuse vaikeseade ja selle valija on kasusaaja.

## Järgmine järjekord (uuendatud 2026-12-23 17:45 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise ja DigitalTrade4.EU 15 ettepanekut; tähtaeg 04.01.2027 kell 16:00; kas eelnõus on kell, hind, saaja ja koputuse kohustus nagu Eesti Loto punktides 10.8 ja 11.
2. **TI-Hüppe suure uuringu tulemused** — tulemused 2026. aasta lõpus.
3. **Far-out 95 või kontrollkäik 103** — ACE aruande PDF otse, Eesti Loto nõudmata võitude kogusumma majandusaasta aruandest.
4. **Süntees 94** — nimetamata hinna 37 kaardi saaja loendus (kes vaikimisest võidab, kui hind on nimetamata) või kaotusastme osa mõõtmine väravatel.

## Allikad (kontrollitud 2026-12-23 browser.search abil; ülejäänu kaardid.json v288 loendusest ja failidest 321–323)

- Agendikood 1092 SE I lugemine 16.12.2026 MKM eelinfos: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüpe, umbes 100 kooli, üle 9 000 õpilase, esimesed tulemused 2026. aasta lõpus: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
