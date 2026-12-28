# Süntees 29: vaikimise kolm mehhanismi, kella alguse nähtavus, kohustuse auk nimetaja servas, põhjenduse kolm tingimust

**Lühidalt (short first):** Faili 122 järjekorra 3. punkt, 2026-12-17 14:21 EET käik. **Punkt 1 ei liikunud:** agendikood 1092 SE I lugemine läbis 16.12.2026 (Fakt, Riigikogu pressiteade, tagasilükkamine 12 vs 28), teisele lugemisele saatmine Tõenäoline teise allika järgi, stenogramm ja muudatusettepanekute tähtaeg ikka leidmata. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu (üle 9 000 õpilase, umbes 100 kooli) tulemused ikka avaldamata, oodatud 2026 lõpuks (Fakt, TI-Hüppe uurimisleht ja Eurydice). **Süntees:** vaikimine nimetaja tekkimisena ei ole üks asi, vaid kolm mehhanismi, mis erinevad selle poolest, kelle kasuks vaikimine loeb ja kas kella algus on vaidlustajale nähtav; uus väli `kella_algus_nahtavus` kolmel vaikimiskaardil. Kohustuse auk ei ole ainult tühi lahter, vaid nimetaja serv: kes nimetajast välja jäi, on oma küsimus (DSA: umbes 28 protsenti teatatud kaebustest). Põhjenduse õigsus vajab kolme tingimust korraga — tase, kihid, konteksti säilimine — ja praegune üks väli `pohjenduse_oigsus` neid ei erista; ausalt kirjas, et kolmest tingimusest on kaardil täidetud üks.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Vaikimise kolm mehhanismi

**Loogika-tuletus failidest 118–122, kolm kaarti nimetaja tekkimisega „vaikimisest":**

| Mehhanism | Näide | Kelle kasuks vaikimine loeb | Kella algus |
|---|---|---|---|
| Vaikimine otsuse asemel, menetluslik võit | Appeals Centre: umbes 10 000 menetluslikku otsust, sest platvorm ei esitanud sisu 30 päeva jooksul (fail 119) | vaidlustaja kasuks | nähtav: tähtaeg algab vaidluse esitamisest |
| Vaikimine nõusolekuna | Brasiilia ülemkohus kinnitas 02.12.2026 häältega 6–3 vaikimise nõusolekuna ettevõtlusloale; Portugal tühistas 11.09.2026 vaikiva heakskiidu elamisloa pikendamisel (fail 119) | taotleja kasuks, aga seadusandja võib selle tagasi võtta | nähtav: seaduse tähtaeg taotluse esitamisest |
| Vaikimine keeldumisena, toimik elus | Hispaania kodakondsus: üks aasta peadirektoraati jõudmisest ilma otsuseta loetakse keeldumiseks, ametkond peab ikka otsustama (fail 122) | ametkonna kasuks: keeldumine ilma põhjenduseta | nähtamatu: jõudmise kuupäeva taotleja ei näe |

**Fakt:** kolmest mehhanismist kaks loevad vaikimise taotleja kasuks ja üks ametkonna kasuks; ainult keeldumis-mehhanismis on kella algus nähtamatu. **Teooria:** see ei ole juhus — kus vaikimine loeb nõusolekuks, peab taotleja saama tähtaja möödumist ise kontrollida, muidu nõusolek ei toimi; kus vaikimine loeb keeldumiseks, nähtamatu algus lükkab kaebeõiguse avanemist edasi ilma ühtegi otsust tegemata. Kontroll far-out 30 käigus: leida vaikimine keeldumisena nähtava kella algusega või vaikimine nõusolekuna nähtamatu algusega — üks vastunäide murrab teooria.

**Loogika-tuletus:** uus väli `kella_algus_nahtavus` väärtustega „nähtav / nähtamatu / süntees" kolmel vaikimiskaardil (Appeals Centre nähtav, Brasiilia/Portugal nähtav, Hispaania nähtamatu). Ülejäänud kaartidel väli puudub ausalt: vaikimine ei kohaldu, hindamata ei ole sama mis ei kohaldu (süntees 27 tühi lahter kolme liiki).

## 2. Kohustuse auk on nimetaja servas

**Fakt failist 122:** DSA 39,1 protsenti tühistamisi on arvutatud ainult tulemuse avaldanud platvormide 45,3 miljoni otsustatud kaebuse pealt; Google Searchi 17,8 miljonit kaebust ilma tulemuse jaotuseta on nimetajast väljas, umbes 28 protsenti kõigist teatatutest ei jõua vea osa arvutusse. Esitatud kohtuväliseid vaidlusi 14 989, otsustatud 7 770 — ka välise nimetaja serv (esitatud vs otsustatud) muudab suhet kaks korda.

**Loogika-tuletus:** sünteesi 28 järeldus (mõlemad nimetajad koos on kohustuse jälg, mitte hea tahe) saab täpsustuse: kohustus annab nimetaja, aga nimetaja serv võib olla nähtamatu. Iga kohustusliku aruande juures on nüüd kolm küsimust, mitte kaks: (1) kas mõlemad nimetajad on koos, (2) kes jäi nimetajast välja ja kui suur osa see on, (3) kas arvud on enesearuandlus ilma auditita. DSA puhul on vastused: jah osaliselt, 28 protsenti väljas, jah enesearuandlus. Medicare Advantage (fail 118: 7,7 protsenti keeldutakse, 11,5 protsenti kaebab, 80,7 protsenti võidab) serva ei ole me mõõtnud — ausalt kirjas, kontrollkäigu 31 ülesanne.

**Teooria:** nimetaja serv on vaikimise sugulane: Google Searchi tulemuse avaldamata jätmine on vaikimine aruande sees, nagu platvormi vaikimine Appeals Centre'is on vaikimine menetluse sees. Erinevus: menetluses loeb vaikimine vaidlustaja kasuks, aruandes loeb vaikimine vaikija kasuks, sest tema kaebused kaovad nimetajast. Sama tegu, vastupidine kasu — kasu määrab reegel, mitte tegu.

## 3. Põhjenduse kolm tingimust

**Loogika-tuletus failidest 121–122:** väide „põhjendus on õige" vajab kolme tingimust korraga ja igaüks võib eraldi kukkuda:

1. **Tase:** kui õige põhjendus peab olema, et inimene seda usuks — 85 vs 100 protsenti õigsust on inimesele sama, 70 protsendi juures usaldus kukub (fail 121, N=200).
2. **Kihid:** kas põhjendus ühtib mõtlemiskäiguga — mõtlemisteksti tunnistamine 87,5 vs vastuseteksti 28,6 protsenti (fail 121).
3. **Konteksti säilimine:** kas põhjendus seisab ilma küsimuseta — mudel lükkab eraldi küsides tagasi 10,8 protsenti oma väidetest, algse küsimuse näitamine taastab 63–86 protsenti, 71 protsenti tagasi lükatutest on hindajate järgi tõesed (fail 122, arXiv 2612.22117).

**Fakt kaardibaasist:** väli `pohjenduse_oigsus` on täidetud neljal kaardil (WAIST poolik, DSA kontrollimata, mõtlemiskäigu truudus poolik, oma põhjenduse tagasilükkamine poolik) ja ükski kaart ei erista kolme tingimust eraldi väljadena. Üks väli kolme tingimuse kohta tähendab, et „poolik" ei ütle, milline tingimus kukkus. **Loogika-tuletus:** välja ei jagata veel kolmeks — neli kaarti on liiga vähe skeemi murdmiseks (süntees 24 reegel: skeem stabiilne, kuni vastunäide või piisav hulk). Tingimused kirjutatakse kaardi teksti, kuni vähemalt kaheksa kaarti kannab põhjenduse õigsust; siis jagamine. See on teadlik ootamine, mitte unustamine: järjekorras far-out 30 otsib põhjenduse kaarte juurde.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v88: 194 kaarti, värav 166/194 (algallikaga kaartide osa; sünteesikaart algallikat ei lisa, värav langeb nimetaja kasvu tõttu — aus arv, mitte halvenemine). Uus väli `kella_algus_nahtavus` kolmel vaikimiskaardil, sõnavarasse kolm väärtust, üks uus sünteesikaart sildiga Loogika-tuletus. Vanad koopiad `kaardid_old_2026-12-17-1426.json` ja `portaal-prototuup_old_2026-12-17-1426.html` alles, portaal uuesti ehitatud. Vastuolu korral kehtib fail 123.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** vaikimine on kolm mehhanismi — menetluslik võit, nõusolek, keeldumine — ja ainult keeldumisel on kella algus nähtamatu. Miks oluline: vaikimise kasu määrab reegel ja kella nähtavus, mitte vaikimine ise.
2. **Teooria:** nimetaja serv on vaikimine aruande sees; menetluses loeb vaikimine vaidlustaja kasuks, aruandes vaikija kasuks. Miks oluline: sama tegu, vastupidine kasu — kontrollida tuleb reeglit.
3. **Fakt:** põhjenduse õigsuse väli on täidetud neljal kaardil 194-st ja ükski ei erista taset, kihte ja konteksti. Miks oluline: „poolik" ei ütle, milline tingimus kukkus.
4. **Tõenäoline:** agendikood teisele lugemisele, stenogramm ja tähtaeg ikka leidmata; TI-Hüppe tulemused ikka avaldamata. Miks oluline: Eesti kaks ootel punkti ei liikunud ka selles käigus.

## Järgmine järjekord (uuendatud 2026-12-17 14:21 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — teisele lugemisele saatmine Tõenäoline, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole: tingimus koos levimusega, vea osa, nimetaja tekkimine, nähtavus kuupäevaga, omaniku olek, tõendi liik ja ilma-AI-ta mõõt kohe.
3. **Far-out 30** — uued nurgad sünteesi 29 väljadega kohe: vaikimine keeldumisena nähtava kellaga või nõusolekuna nähtamatu kellaga (teooria vastunäide), põhjenduse kaarte juurde kaheksa läveni, nimetaja serv uutes valdkondades.
4. **Kontrollkäik 31** — Medicare Advantage nimetaja serv, DSA serva teine allikas, Hispaania ametlik register.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Riigikogu pressiteade, agendikoodi esimene lugemine 12 vs 28: https://www.riigikogu.ee/pressiteated/riigikogu-vottis-vastu-uheksa-seadust/
- Agendikood teisele lugemisele saatmine teise allika kokkuvõttes: https://kogulugu.ee/en
- TI-Hüpe, tulemused 2026 lõpuks, avaldamata: https://tihupe.ee/en/research-and-reviews/
- Eurydice, TI-Hüppe uuring üle 9 000 õpilase, esimesed tulemused 2026 lõpuks: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Sisemised alused: failid 118–122 samas kaustas (DSA, Appeals Centre, Brasiilia/Portugal, Hispaania, põhjenduse tase/kihid/kontekst).

*Uuendatud: 2026-12-17 14:21 EET käik, Muse. Fail lisandus, `kaardid.json` v88 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 123. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
