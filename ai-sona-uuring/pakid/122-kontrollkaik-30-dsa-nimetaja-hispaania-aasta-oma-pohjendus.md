# Kontrollkäik 30: DSA nimetaja oli alamhulk, Hispaania aasta algab hiljem, oma põhjendus algallikast

**Lühidalt (short first):** Faili 121 järjekorra 3. punkt, 2026-12-17 13:37 EET käik. **Punkt 1 ei liikunud:** agendikood 1092 SE I lugemine läbis 16.12.2026 (Fakt, Riigikogu pressiteade, tagasilükkamine 12 vs 28), teisele lugemisele saatmine Tõenäoline teise allika järgi, stenogramm ja muudatusettepanekute tähtaeg ikka leidmata. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu (üle 9 000 õpilase, umbes 100 kooli) tulemused ikka avaldamata, oodatud 2026 lõpuks. **Kolm parandust failile 121, nähtavalt:** DSA 45,3 miljonit ei ole kõigi sisemiste kaebuste hulk, vaid ainult tulemuse avaldanud platvormide alamhulk — Google Searchi 17,8 miljonit on selle nimetaja väljas, mitte sees; Hispaania kodakondsuse aasta ei alga taotluse esitamisest, vaid toimiku jõudmisest peadirektoraati, ja vaikimine avab kaebeõiguse, toimik jääb elus; mudeli oma põhjenduse tagasilükkamine sai algartikli (arXiv 2612.22117, 14.12.2026): 10,8 protsenti väidetest, 46,6 protsenti põhjendustest, aga 71 protsenti tagasi lükatud väidetest on sõltumatute hindajate järgi tõesed ja algse küsimuse näitamine taastab 63–86 protsenti nõusolekust.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. DSA: pealkirja-arv jääb, nimetaja parandatakse

**Fakt kokkuvõtte enda meetodist:** 39,1 protsenti (17,7 miljonit) on arvutatud ainult nende väga suurte platvormide pealt, kes tulemuse jaotuse avaldasid; 45,3 miljonit (täpselt 45 325 694 otsustatud kaebust, 2025. aasta teine pool, harmoneeritud aruanded, andmestik koostatud 13.05.2026) on see alamhulk. Google Searchi 17,8 miljonit kaebust ilma tulemuse jaotuseta ei ole selle nimetaja sees tühi lahter, vaid nimetajast väljas olev hulk — umbes 28 protsenti kõigist teatatud kaebustest (17,8 / (45,3 + 17,8), Loogika-tuletus arvutusest) ei jõua vea osa arvutusse üldse. Faili 121 lause „suurima kaebajate hulga vea osa on kohustusliku aruande sees tühi" täpsustub: auk ei ole lahtris, auk on nimetaja servas.

**Fakt:** kohtuväliseid vaidlusi esitati 14 989, otsustati 7 770, platvorm kaotas 6 641 ehk 85,5 protsenti. Faili 121 „üks väline iga 3 000 sisemise kohta" peab esitatute kohta (14 989 / 45,3 miljonit), otsustatute kohta on suhe umbes üks 5 800 kohta. Kumb nimetaja, see tuleb tingimusse kirjutada. TikToki eemaldamisel langeb sisemine tühistamismäär 39,1 protsendilt 35,5 protsendile: koondmäär on ühe platvormi kaaluga.

**Loogika-tuletus:** kohustuse auk on kahes kohas korraga — tulemuse avaldamata jätmine (Google Search) ja enesearuandlus ilma auditita (kõik arvud on platvormide enda teatatud). Sünteesi 28 järeldus (mõlemad nimetajad koos on kohustuse jälg) peab vastu, aga lisandub: kohustus võib anda nimetaja, mille serv on nähtamatu, kui lugeja ei küsi, kes nimetajast välja jäi.

## 2. Hispaania: aasta algus ja vaikimise tähendus

**Fakt dekreedi tekstist, mitme õigusjuhendi ühtne tsitaat:** Real Decreto 1004/2015 (kuninglik dekreet 1004/2015), artikkel 11.3: menetlus tuleb otsustada ja teatada ühe aasta jooksul alates taotluse jõudmisest peadirektoraati (Dirección General de los Registros y del Notariado, registrite ja notariaadi peadirektoraat); tähtaja möödumisel ilma selge otsuseta loetakse taotlused keeldutuks (se entenderán desestimadas, hispaania: loetakse keeldutuks). Faili 121 „üks aasta alates taotluse saabumisest" on ebatäpne: aasta algab peadirektoraati jõudmisest, mis võib esitamisest tunduvalt hiljem olla, ja seda jõudmise kuupäeva taotleja ei näe. Vaikimise tähtaeg on seega käitaja sisemise sündmuse küljes — nimetaja tekib vaikimisest, aga kella algus on nähtamatu.

**Fakt:** vaikimine on õiguslik fiktsioon kaebeõiguse avamiseks, mitte toimiku sulgemine: ametkond peab ikka otsustama (Ley 39/2015, seadus 39/2015, artikkel 21.1) ja hilisem otsus ei ole vaikimise suunaga seotud (artikkel 24.3.b). Keskmist menetlusaega ministeerium ei avalda. 30.06.2026 seisuga oli pooleli 251 223 toimikut kokku (teise juhendi arv); faili 121 kohordi arv (2025. aasta 296 923 taotlusest 90 120 ehk umbes 30 protsenti pooleli) jääb ühe juhendi arvuks sildiga Tõenäoline. Kaks arvu ei ole vastuolus: üks on kõigi aastate jääk, teine ühe kohordi osa.

**Loogika-tuletus:** vaikimise kolmas mehhanism (keeldumine ilma põhjenduseta, toimik elus) peab vastu, aga saab uue tingimuse: tähtaja algussündmus võib olla vaidlustajale nähtamatu. Sünteesi 29 sisend: vaikimise kaart vajab välja „kella algus nähtav / nähtamatu".

## 3. Oma põhjenduse tagasilükkamine: algartikkel leitud

**Fakt eeltrükist:** Admoni, Hallak, Amir ja Ziser, „Language Models Reject Claims Made in Their Own Explanations" (inglise: keelemudelid lükkavad tagasi väiteid omaenda põhjendustes), arXiv:2612.22117, esitatud 14.12.2026. Viis juhendhäälestatud mudelit, kolm võrdlusalust, 8 693 valikvastusega küsimust; põhjendustest eraldati iseseisvad väited (commitments, inglise: pühendumused) ja sama mudel hindas neid eraldi. Tulemus: mudelid lükkavad tagasi 10,8 protsenti oma väidetest, 46,6 protsendil põhjendustest on vähemalt üks tagasi lükatud väide, ka õigete vastuste põhjendustes.

**Fakt, mis muudab tõlgendust:** 71 protsenti tagasi lükatud väidetest on sõltumatute keelemudeli-hindajate järgi tõesed — tagasilükkamine ei ole vea parandamine. Algse küsimuse uuesti näitamine (ilma vastuse ja põhjenduseta) taastab nõusoleku 63–86 protsendil tagasi lükatud väidetest; võõras küsimus taastab 10–30 protsenti. Põhjenduse väide ei ole mudeli seisukoht, vaid konteksti küljes olev tekst: küsimuseta küsides mudel oma põhjendust ei tunne.

**Loogika-tuletus:** pohjenduse_oigsus välja väärtus „kontrollitud" vajab nüüd kolme tingimust korraga: õigsuse tase (fail 121: 85 vs 100 protsenti inimesel sama), kihid (mõtlemistekst 87,5 vs vastusetekst 28,6 protsenti) ja konteksti säilimine (väide eraldi küsides 10,8 protsenti tagasi lükatud, küsimusega 63–86 protsenti taastatud). Põhjendus ilma küsimuseta on teine objekt kui põhjendus küsimusega.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v87: 193 kaarti, värav 166/193. DSA kaart parandatud (nimetaja alamhulk, Google Search nimetaja väljas), kaks uut kaarti algallikaga: Hispaania vaikimine keeldumisena sildiga Tõenäoline (dekreedi tekst juhendite tsitaadina, ametlik register ikka lugemata) ja oma põhjenduse tagasilükkamine sildiga Fakt (eeltrükk). Vanad koopiad `kaardid_old_2026-12-17-1337.json` ja `portaal-prototuup_old_2026-12-17-1337.html` alles, portaal uuesti ehitatud. Vastuolu korral kehtib fail 122.

## Kuumad leiud sellest käigust

1. **Fakt:** DSA 39,1 protsenti on ainult tulemuse avaldanute alamhulga määr; Google Searchi 17,8 miljonit kaebust on nimetajast väljas, umbes 28 protsenti kõigist teatatutest ei jõua vea osasse. Miks oluline: kohustuse auk on nimetaja servas, mitte lahtris.
2. **Fakt:** Hispaania kodakondsuse vaikimise aasta algab toimiku jõudmisest peadirektoraati, mitte esitamisest, ja seda kuupäeva taotleja ei näe. Miks oluline: vaikimise kell võib käia nähtamatu algusega.
3. **Fakt:** mudelid lükkavad tagasi 10,8 protsenti oma põhjenduse väidetest, neist 71 protsenti on hindajate järgi tõesed, algse küsimuse näitamine taastab 63–86 protsenti. Miks oluline: põhjendus ilma küsimuseta ei ole mudeli seisukoht.
4. **Tõenäoline:** agendikood saadeti teisele lugemisele, stenogramm ja tähtaeg ikka leidmata; TI-Hüppe tulemused ikka avaldamata. Miks oluline: Eesti kaks ootel punkti ei liikunud ka selles käigus.

## Järgmine järjekord (uuendatud 2026-12-17 13:37 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — teisele lugemisele saatmine Tõenäoline, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole: tingimus koos levimusega, vea osa, nimetaja tekkimine, nähtavus kuupäevaga, omaniku olek, tõendi liik ja ilma-AI-ta mõõt kohe.
3. **Süntees 29** — vaikimise kolm mehhanismi ja kella alguse nähtavus, kohustuse auk nimetaja servas, põhjenduse kolm tingimust (tase, kihid, kontekst).
4. **Far-out 30** — uued nurgad sünteesi 29 väljadega kohe.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- DSA kaebused, meetod ja nimetaja alamhulk: https://krm.fyi/blog/dsa-appeals-do-they-work.html
- Hispaania kodakondsus, artikkel 11.3 tekst ja aasta algus: http://espanaabogados.com/cuanto-tarda-la-nacionalidad-espanola/
- Hispaania vaikimine, teine juhend sama tsitaadiga: https://legalizanos.com/nacionalidad-espanola-denegada-o-sin-respuesta
- Oma põhjenduse tagasilükkamine, algartikkel: https://arxiv.org/abs/2612.22117v1
- Riigikogu pressiteade, agendikoodi esimene lugemine: https://www.riigikogu.ee/pressiteated/riigikogu-vottis-vastu-uheksa-seadust/
- Agendikood teisele lugemisele saatmine teise allika kokkuvõttes: https://kogulugu.ee/en
- TI-Hüpe, tulemused 2026 lõpuks, avaldamata: https://tihupe.ee/en/research-and-reviews/

*Uuendatud: 2026-12-17 13:37 EET käik, Muse. Fail lisandus, `kaardid.json` v87 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 122. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
